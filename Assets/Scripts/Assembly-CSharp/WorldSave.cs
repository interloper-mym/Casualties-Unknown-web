using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.IO.Compression;
using System.Linq;
using System.Reflection;
using System.Text.RegularExpressions;
using Newtonsoft.Json.Linq;
using TMPro;
using UnityEngine;
using UnityEngine.Rendering.Universal;
using UnityEngine.SceneManagement;
using UnityEngine.Tilemaps;

/// Web port addition: snapshots the current layer so a run can be saved anywhere and resumed in place.
public static class WorldSave
{
	public static JObject pending;

	/// True while saved objects are being recreated: spawn-time dice rolls were already made.
	public static bool restoring;

	private static readonly BindingFlags Fields = BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic | BindingFlags.DeclaredOnly;

	private static readonly Assembly Game = typeof(WorldSave).Assembly;

	private static readonly Dictionary<Type, FieldInfo[]> fieldCache = new Dictionary<Type, FieldInfo[]>();

	private static Dictionary<string, string> prefabPaths;

	// These rebuild themselves in Start or every frame.
	private static readonly HashSet<Type> SkipTypes = new HashSet<Type>
	{
		typeof(SaveOrigin), typeof(LiquidAffect), typeof(IKHandle), typeof(ScarfPhysics), typeof(Climbable), typeof(Talker), typeof(FreshItemDrop), typeof(DestroyWithChance), typeof(UITooltip), typeof(UILocalizer)
	};

	private static readonly HashSet<Type> PlainData = new HashSet<Type> { typeof(LiquidStack), typeof(TraderItem), typeof(RangeF) };

	// Stored as "seconds ago": Time.time restarts with the page.
	private static readonly HashSet<string> TimeStamps = new HashSet<string>
	{
		"lastHit", "timeChecked", "lastTime", "activateTime", "rumbleTime", "grabbedTime", "wetTime", "timeActive", "lastOilTime", "sitTime", "lastAttackTime", "bounceTime"
	};

	private static readonly HashSet<string> Decor = new HashSet<string>
	{
		"special/crystalbackground", "special/marblebackground", "lifepodlight", "special/mushroomrope", "special/mushroomropeend", "special/sandvinehook", "special/sandvinerope", "special/veinbottom", "special/veinloop", "special/veintop"
	};

	// ---------- prefab lookup ----------

	public static string PathOf(string objectName)
	{
		if (prefabPaths == null)
		{
			prefabPaths = new Dictionary<string, string>();
			foreach (string line in Resources.Load<TextAsset>("prefabindex").text.Split('\n'))
			{
				prefabPaths[line.Substring(line.LastIndexOf('/') + 1).ToLowerInvariant()] = line;
			}
		}
		string name = Regex.Replace(objectName, @"(\s*\(\d+\)|\(Clone\))+$", "").ToLowerInvariant();
		return prefabPaths.TryGetValue(name, out var path) ? path : null;
	}

	public static void Tag(GameObject copy, string path, string child)
	{
		SaveOrigin origin = copy.AddComponent<SaveOrigin>();
		origin.path = path;
		origin.child = child;
	}

	private static GameObject Prefab(string path, string child)
	{
		GameObject prefab = Resources.Load<GameObject>(path);
		if (prefab && !string.IsNullOrEmpty(child))
		{
			Transform t = prefab.transform;
			foreach (string i in child.Split('/'))
			{
				t = t.GetChild(int.Parse(i));
			}
			return t.gameObject;
		}
		return prefab;
	}

	// ---------- values ----------

	private static bool Supported(Type t)
	{
		if (t.IsPrimitive || t.IsEnum || t == typeof(string) || t == typeof(Vector2) || t == typeof(Vector3) || t == typeof(Vector2Int) || t == typeof(Color) || t == typeof(Quaternion) || t == typeof(object[]) || PlainData.Contains(t))
		{
			return t != typeof(IntPtr) && t != typeof(UIntPtr);
		}
		if (t.IsArray)
		{
			return t.GetArrayRank() == 1 && t.GetElementType() != typeof(string) && Supported(t.GetElementType());
		}
		return t.IsGenericType && t.GetGenericTypeDefinition() == typeof(List<>) && Supported(t.GetGenericArguments()[0]);
	}

	private static FieldInfo[] FieldsOf(Type type)
	{
		if (!fieldCache.TryGetValue(type, out var result))
		{
			List<FieldInfo> list = new List<FieldInfo>();
			for (Type t = type; t != null && t != typeof(MonoBehaviour) && t != typeof(object) && t != typeof(ValueType); t = t.BaseType)
			{
				list.AddRange(t.GetFields(Fields).Where((FieldInfo f) => !f.IsInitOnly && !f.IsLiteral && Supported(f.FieldType)));
			}
			fieldCache[type] = result = list.ToArray();
		}
		return result;
	}

	private static JArray Arr(params float[] v)
	{
		return new JArray(v.Select((float x) => new JValue((float.IsNaN(x) || float.IsInfinity(x)) ? 0f : x)));
	}

	private static JToken Enc(object v)
	{
		switch (v)
		{
		case null:
			return JValue.CreateNull();
		case float f:
			return new JValue(float.IsNaN(f) ? 0f : Mathf.Clamp(f, -1e30f, 1e30f));
		case Vector2 a:
			return Arr(a.x, a.y);
		case Vector3 a:
			return Arr(a.x, a.y, a.z);
		case Quaternion a:
			return Arr(a.x, a.y, a.z, a.w);
		case Color a:
			return Arr(a.r, a.g, a.b, a.a);
		case Vector2Int a:
			return new JArray(a.x, a.y);
		case Enum e:
			return new JValue(Convert.ToInt64(e));
		case char c:
			return new JValue((int)c);
		case string s:
			return new JValue(s);
		case IList list:
			return new JArray(list.Cast<object>().Select(Enc));
		}
		if (PlainData.Contains(v.GetType()))
		{
			JObject o = new JObject();
			foreach (FieldInfo f in FieldsOf(v.GetType()))
			{
				o[f.Name] = Enc(f.GetValue(v));
			}
			return o;
		}
		return new JValue(v);
	}

	private static object Dec(JToken j, Type t)
	{
		if (j == null || j.Type == JTokenType.Null)
		{
			return t.IsValueType ? Activator.CreateInstance(t) : null;
		}
		if (t == typeof(Vector2)) return new Vector2((float)j[0], (float)j[1]);
		if (t == typeof(Vector3)) return new Vector3((float)j[0], (float)j[1], (float)j[2]);
		if (t == typeof(Quaternion)) return new Quaternion((float)j[0], (float)j[1], (float)j[2], (float)j[3]);
		if (t == typeof(Color)) return new Color((float)j[0], (float)j[1], (float)j[2], (float)j[3]);
		if (t == typeof(Vector2Int)) return new Vector2Int((int)j[0], (int)j[1]);
		if (t == typeof(string)) return (string)j;
		if (t == typeof(float)) return (float)j;
		if (t == typeof(int)) return (int)j;
		if (t == typeof(bool)) return (bool)j;
		if (t == typeof(char)) return (char)(int)j;
		if (t.IsEnum) return Enum.ToObject(t, (long)j);
		if (t == typeof(object[]))
		{
			// Items only ever keep floats and bools in here.
			return j.Select((JToken x) => x.Type == JTokenType.Boolean ? (object)(bool)x : x.Type == JTokenType.Integer ? (object)(int)x : x.Type == JTokenType.String ? (object)(string)x : (object)(float)x).ToArray();
		}
		if (t.IsArray)
		{
			Array a = Array.CreateInstance(t.GetElementType(), ((JArray)j).Count);
			for (int i = 0; i < a.Length; i++)
			{
				a.SetValue(Dec(j[i], t.GetElementType()), i);
			}
			return a;
		}
		if (t.IsGenericType)
		{
			IList list = (IList)Activator.CreateInstance(t);
			foreach (JToken x in j)
			{
				list.Add(Dec(x, t.GetGenericArguments()[0]));
			}
			return list;
		}
		if (PlainData.Contains(t))
		{
			object o = t == typeof(LiquidStack) ? new LiquidStack("", 0f) : Activator.CreateInstance(t);
			foreach (FieldInfo f in FieldsOf(t))
			{
				f.SetValue(o, Dec(j[f.Name], f.FieldType));
			}
			return o;
		}
		return Convert.ChangeType(((JValue)j).Value, t, System.Globalization.CultureInfo.InvariantCulture);
	}

	public static JObject EncFields(object target, IEnumerable<FieldInfo> fields)
	{
		JObject o = new JObject();
		foreach (FieldInfo f in fields)
		{
			object v = f.GetValue(target);
			o[f.Name] = (v is float s && TimeStamps.Contains(f.Name)) ? new JValue(s - Time.time) : Enc(v);
		}
		return o;
	}

	public static void DecFields(object target, IEnumerable<FieldInfo> fields, JToken data)
	{
		foreach (FieldInfo f in fields)
		{
			JToken j = data?[f.Name];
			if (j != null)
			{
				object v = Dec(j, f.FieldType);
				f.SetValue(target, (v is float s && TimeStamps.Contains(f.Name)) ? s + Time.time : v);
			}
		}
	}

	// ---------- object trees ----------

	private static bool IsSeparate(Transform t)
	{
		return t.GetComponent<Item>() && PathOf(t.name) != null;
	}

	/// Every node of an object by a path that survives a reload. Items stored inside go to "inner" instead.
	private static Dictionary<string, Transform> Nodes(Transform root, List<(string, Transform)> inner)
	{
		Dictionary<string, Transform> nodes = new Dictionary<string, Transform>();
		void Walk(Transform t, string key)
		{
			nodes[key] = t;
			Dictionary<string, int> seen = new Dictionary<string, int>();
			for (int i = 0; i < t.childCount; i++)
			{
				Transform c = t.GetChild(i);
				if (IsSeparate(c))
				{
					inner?.Add((key, c));
					continue;
				}
				seen.TryGetValue(c.name, out var n);
				seen[c.name] = n + 1;
				Walk(c, key + "/" + c.name + "#" + n);
			}
		}
		Walk(root, "");
		return nodes;
	}

	private static IEnumerable<(string, Component)> Keyed(IEnumerable<Component> comps)
	{
		Dictionary<string, int> seen = new Dictionary<string, int>();
		foreach (Component c in comps)
		{
			string name = c.GetType().Name;
			seen.TryGetValue(name, out var n);
			seen[name] = n + 1;
			yield return (n == 0 ? name : name + "#" + n, c);
		}
	}

	private static IEnumerable<(string, Component)> Scripts(Transform t)
	{
		return Keyed(t.GetComponents<MonoBehaviour>().Where((MonoBehaviour x) => x && x.GetType().Assembly == Game && !SkipTypes.Contains(x.GetType())));
	}

	private static IEnumerable<(string, Component)> Parts(Transform t)
	{
		return Keyed(t.GetComponents<Component>().Where((Component x) => x && ((x is Behaviour && x.GetType().Assembly != Game) || x is Renderer)));
	}

	private static JObject SaveNode(Transform t, bool worldSpace)
	{
		JObject o = new JObject();
		Vector3 p = worldSpace ? t.position : t.localPosition;
		Quaternion q = worldSpace ? t.rotation : t.localRotation;
		o["t"] = Arr(p.x, p.y, p.z, q.x, q.y, q.z, q.w, t.localScale.x, t.localScale.y, t.localScale.z);
		if (!t.gameObject.activeSelf)
		{
			o["off"] = true;
		}
		JObject scripts = new JObject();
		foreach (var (key, c) in Scripts(t))
		{
			scripts[key] = new JArray(((MonoBehaviour)c).enabled, EncFields(c, FieldsOf(c.GetType())));
		}
		if (scripts.HasValues)
		{
			o["m"] = scripts;
		}
		JObject parts = new JObject();
		foreach (var (key, c) in Parts(t))
		{
			JArray a = new JArray(c is Renderer r ? r.enabled : ((Behaviour)c).enabled);
			if (c is SpriteRenderer sr)
			{
				a.Add(sr.sprite ? sr.sprite.name : null);
				a.Add(Enc(sr.color));
				a.Add(sr.flipX);
				a.Add(sr.flipY);
				a.Add(sr.sortingOrder);
				a.Add((int)sr.drawMode);
				a.Add(Enc(sr.size));
			}
			else if (c is Light2D l)
			{
				a.Add(l.intensity);
				a.Add(Enc(l.color));
			}
			parts[key] = a;
		}
		if (parts.HasValues)
		{
			o["e"] = parts;
		}
		if (t.TryGetComponent<CrystalBehaviour>(out var crystal) && crystal.Effects != null)
		{
			o["x"] = new JArray(crystal.Effects.Select((CrystalEffect e) => new JArray(e.GetType().Name, EncFields(e, FieldsOf(e.GetType())))));
		}
		if (t.TryGetComponent<Rigidbody2D>(out var rb))
		{
			o["r"] = new JArray(Enc(rb.velocity), rb.angularVelocity, (int)rb.bodyType, rb.gravityScale, (int)rb.constraints, rb.simulated, rb.mass);
		}
		return o;
	}

	private static void LoadNode(Transform t, JToken o, bool worldSpace, Dictionary<string, Sprite> sprites, bool started)
	{
		float[] v = o["t"].Select((JToken x) => (float)x).ToArray();
		Vector3 p = new Vector3(v[0], v[1], v[2]);
		Quaternion q = new Quaternion(v[3], v[4], v[5], v[6]);
		if (worldSpace)
		{
			t.SetPositionAndRotation(p, q);
		}
		else
		{
			t.localPosition = p;
			t.localRotation = q;
		}
		t.localScale = new Vector3(v[7], v[8], v[9]);
		if (t.gameObject.activeSelf == (o["off"] != null))
		{
			t.gameObject.SetActive(o["off"] == null);
		}
		JObject scripts = o["m"] as JObject ?? new JObject();
		Dictionary<string, Component> have = Scripts(t).ToDictionary(((string, Component) x) => x.Item1, ((string, Component) x) => x.Item2);
		foreach (JProperty s in scripts.Properties())
		{
			if (!have.TryGetValue(s.Name, out var c))
			{
				Type type = Game.GetType(s.Name);
				if (type == null || (type != typeof(ItemLock) && Attribute.GetCustomAttribute(type, typeof(Saveable)) == null))
				{
					continue;
				}
				c = t.gameObject.AddComponent(type);
			}
			DecFields(c, FieldsOf(c.GetType()), s.Value[1]);
			((MonoBehaviour)c).enabled = (bool)s.Value[0];
		}
		if (started)
		{
			foreach (KeyValuePair<string, Component> c in have)
			{
				if (scripts[c.Key] == null)
				{
					UnityEngine.Object.Destroy(c.Value);
				}
			}
		}
		foreach (var (key, c) in Parts(t))
		{
			if (!(o["e"]?[key] is JArray a))
			{
				continue;
			}
			if (c is Renderer r)
			{
				r.enabled = (bool)a[0];
			}
			else
			{
				((Behaviour)c).enabled = (bool)a[0];
			}
			if (c is SpriteRenderer sr)
			{
				string sprite = (string)a[1];
				if (sprite == null)
				{
					sr.sprite = null;
				}
				else if ((!sr.sprite || sr.sprite.name != sprite) && sprites.TryGetValue(sprite, out var found))
				{
					sr.sprite = found;
				}
				sr.color = (Color)Dec(a[2], typeof(Color));
				sr.flipX = (bool)a[3];
				sr.flipY = (bool)a[4];
				sr.sortingOrder = (int)a[5];
				sr.drawMode = (SpriteDrawMode)(int)a[6];
				if (sr.drawMode != SpriteDrawMode.Simple)
				{
					sr.size = (Vector2)Dec(a[7], typeof(Vector2));
				}
			}
			else if (c is Light2D l)
			{
				l.intensity = (float)a[1];
				l.color = (Color)Dec(a[2], typeof(Color));
			}
		}
		if (o["r"] is JArray b && t.TryGetComponent<Rigidbody2D>(out var rb))
		{
			rb.bodyType = (RigidbodyType2D)(int)b[2];
			rb.gravityScale = (float)b[3];
			rb.constraints = (RigidbodyConstraints2D)(int)b[4];
			rb.simulated = (bool)b[5];
			rb.mass = (float)b[6];
			if (rb.bodyType != RigidbodyType2D.Static)
			{
				rb.velocity = (Vector2)Dec(b[0], typeof(Vector2));
				rb.angularVelocity = (float)b[1];
			}
		}
	}

	/// All sprites an object can show, by name.
	private static Dictionary<string, Sprite> SpritesOf(Transform root)
	{
		Dictionary<string, Sprite> found = new Dictionary<string, Sprite>();
		void Add(Sprite s)
		{
			if (s)
			{
				found[s.name] = s;
			}
		}
		foreach (SpriteRenderer sr in root.GetComponentsInChildren<SpriteRenderer>(includeInactive: true))
		{
			Add(sr.sprite);
		}
		foreach (MonoBehaviour m in root.GetComponentsInChildren<MonoBehaviour>(includeInactive: true))
		{
			if (!m || m.GetType().Assembly != Game)
			{
				continue;
			}
			foreach (FieldInfo f in m.GetType().GetFields(BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic))
			{
				if (f.FieldType == typeof(Sprite))
				{
					Add(f.GetValue(m) as Sprite);
				}
				else if (typeof(IEnumerable<Sprite>).IsAssignableFrom(f.FieldType) && f.GetValue(m) is IEnumerable<Sprite> many)
				{
					foreach (Sprite s in many)
					{
						Add(s);
					}
				}
			}
		}
		return found;
	}

	// ---------- layer objects ----------

	private static bool BelongsToLayer(GameObject go, string path)
	{
		return go.GetComponent<Item>() || go.GetComponent<BuildingEntity>() || go.GetComponent<SaveOrigin>() || go.GetComponent<Climbable>() || go.GetComponent<CaveTickSpawner>() || go.GetComponent<GuardSpawner>() || go.GetComponent<CosmeticDoor>() || Decor.Contains(path.ToLowerInvariant());
	}

	public static JArray SaveObjects(HashSet<GameObject> sceneObjects, Transform grid, Tilemap[,] chunks)
	{
		JArray records = new JArray();
		HashSet<string> unknown = new HashSet<string>();
		void Add(Transform t, int parent, string node, JToken place)
		{
			SaveOrigin origin = t.GetComponent<SaveOrigin>();
			string path = origin ? origin.path : PathOf(t.name);
			if (path == null)
			{
				unknown.Add(t.name);
				return;
			}
			if (parent < 0 && place == null && !BelongsToLayer(t.gameObject, path))
			{
				return;
			}
			JObject rec = new JObject { ["p"] = path };
			if (origin)
			{
				rec["c"] = origin.child;
			}
			if (parent >= 0)
			{
				rec["in"] = parent;
				rec["at"] = node;
			}
			if (place != null)
			{
				rec["g"] = place;
			}
			int id = records.Count;
			records.Add(rec);
			List<(string, Transform)> inner = new List<(string, Transform)>();
			JObject nodes = new JObject();
			foreach (KeyValuePair<string, Transform> n in Nodes(t, inner))
			{
				nodes[n.Key] = SaveNode(n.Value, n.Key == "" && parent < 0);
			}
			rec["n"] = nodes;
			foreach (var (key, item) in inner)
			{
				Add(item, id, key, null);
			}
		}
		foreach (GameObject go in SceneManager.GetActiveScene().GetRootGameObjects())
		{
			if (!sceneObjects.Contains(go) && !go.GetComponentInChildren<Body>(includeInactive: true))
			{
				if (go.GetComponent<Item>() || go.GetComponent<BuildingEntity>() || go.GetComponent<SaveOrigin>() || PathOf(go.name) != null)
				{
					Add(go.transform, -1, null, null);
				}
			}
		}
		foreach (Transform t in grid)
		{
			if (!t.GetComponent<ChunkScript>())
			{
				Add(t, -1, null, new JArray());
			}
		}
		for (int x = 0; x < chunks.GetLength(0); x++)
		{
			for (int y = 0; y < chunks.GetLength(1); y++)
			{
				foreach (Transform t in chunks[x, y].transform)
				{
					if (t.name != "ChunkBack")
					{
						Add(t, -1, null, new JArray(x, y));
					}
				}
			}
		}
		if (unknown.Count > 0)
		{
			Debug.LogWarning("Save: no prefab for " + string.Join(", ", unknown));
		}
		return records;
	}

	public static GameObject[] CreateObjects(JArray records, Transform grid, Tilemap[,] chunks)
	{
		restoring = true;
		GameObject[] made = new GameObject[records.Count];
		for (int i = 0; i < made.Length; i++)
		{
			JToken rec = records[i];
			try
			{
				string child = (string)rec["c"];
				GameObject prefab = Prefab((string)rec["p"], child);
				float[] v = rec["n"][""]["t"].Select((JToken x) => (float)x).ToArray();
				GameObject go;
				if (rec["in"] != null)
				{
					GameObject owner = made[(int)rec["in"]];
					if (!owner || !Nodes(owner.transform, null).TryGetValue((string)rec["at"], out var parent))
					{
						continue;
					}
					go = UnityEngine.Object.Instantiate(prefab, parent);
				}
				else
				{
					go = UnityEngine.Object.Instantiate(prefab, new Vector3(v[0], v[1], v[2]), new Quaternion(v[3], v[4], v[5], v[6]));
					if (rec["g"] is JArray g)
					{
						go.transform.SetParent(g.Count == 0 ? grid : chunks[(int)g[0], (int)g[1]].transform, worldPositionStays: true);
					}
				}
				made[i] = go;
				if (child != null)
				{
					Tag(go, (string)rec["p"], child);
				}
				foreach (DestroyWithChance d in go.GetComponentsInChildren<DestroyWithChance>(includeInactive: true))
				{
					UnityEngine.Object.DestroyImmediate(d);
				}
				List<(string, Transform)> builtIn = new List<(string, Transform)>();
				Nodes(go.transform, builtIn);
				foreach (var (_, item) in builtIn)
				{
					UnityEngine.Object.DestroyImmediate(item.gameObject);
				}
				if (rec["n"][""]["x"] is JArray effects && go.TryGetComponent<CrystalBehaviour>(out var crystal))
				{
					crystal.RestoreEffects(effects.Select((JToken x) => (CrystalEffect)Activator.CreateInstance(Game.GetType((string)x[0]), nonPublic: true)).ToList());
					for (int n = 0; n < effects.Count; n++)
					{
						DecFields(crystal.Effects[n], FieldsOf(crystal.Effects[n].GetType()), effects[n][1]);
					}
				}
				Apply(go, rec, started: false);
			}
			catch (Exception ex)
			{
				Debug.LogError("Load: could not create " + rec["p"] + ": " + ex);
			}
		}
		restoring = false;
		return made;
	}

	private static void Apply(GameObject go, JToken rec, bool started)
	{
		JObject saved = (JObject)rec["n"];
		Dictionary<string, Transform> nodes = Nodes(go.transform, null);
		Dictionary<string, Sprite> sprites = SpritesOf(go.transform);
		foreach (KeyValuePair<string, Transform> n in nodes)
		{
			if (!n.Value)
			{
				continue;
			}
			JToken data = saved[n.Key];
			if (data != null)
			{
				LoadNode(n.Value, data, n.Key == "" && rec["in"] == null, sprites, started);
			}
			else if (started)
			{
				UnityEngine.Object.Destroy(n.Value.gameObject);
			}
		}
	}

	/// Run after every Start: put back what Start randomised and drop anything it spawned.
	public static void FinishObjects(JArray records, GameObject[] made, HashSet<GameObject> sceneObjects)
	{
		HashSet<GameObject> mine = new HashSet<GameObject>(made.Where((GameObject x) => x));
		foreach (Item item in UnityEngine.Object.FindObjectsOfType<Item>(includeInactive: true))
		{
			if (!mine.Contains(item.gameObject) && !item.GetComponentInParent<Body>(includeInactive: true) && !sceneObjects.Contains(item.transform.root.gameObject) && (!item.transform.parent || IsSeparate(item.transform)))
			{
				UnityEngine.Object.DestroyImmediate(item.gameObject);
			}
		}
		foreach (BuildingEntity b in UnityEngine.Object.FindObjectsOfType<BuildingEntity>(includeInactive: true))
		{
			if (b && !b.transform.parent && !mine.Contains(b.gameObject) && !sceneObjects.Contains(b.gameObject) && !b.GetComponentInChildren<Body>(includeInactive: true))
			{
				UnityEngine.Object.Destroy(b.gameObject);
			}
		}
		for (int i = 0; i < made.Length; i++)
		{
			if (!made[i])
			{
				continue;
			}
			try
			{
				Apply(made[i], records[i], started: true);
			}
			catch (Exception ex)
			{
				Debug.LogError("Load: could not restore " + records[i]["p"] + ": " + ex);
			}
		}
	}

	// ---------- player extras the original save leaves out ----------

	private static readonly string[] BodyExtras = { "hasCargo", "horrifiedLevel", "focusedLevel", "barotrauma", "staminaGainMultiplier", "infectionChanceMultiplier", "layerModifierHappiness" };

	private static IEnumerable<FieldInfo> ExtraFields => BodyExtras.Select((string n) => typeof(Body).GetField(n));

	public static JObject Capture(string runId)
	{
		Body body = PlayerCamera.main.body;
		JObject o = new JObject
		{
			["v"] = 1,
			["run"] = runId,
			["body"] = EncFields(body, ExtraFields),
			["slept"] = body.goodSleepTime - Time.time
		};
		// The lab finale is one long scripted scene: it restarts from its entrance instead.
		if (WorldGeneration.world.biomeDepth != 11)
		{
			o["world"] = WorldGeneration.world.CaptureLayer();
		}
		return o;
	}

	public static void ApplyBody(JObject web)
	{
		Body body = PlayerCamera.main.body;
		DecFields(body, ExtraFields, web["body"]);
		body.goodSleepTime = Time.time + (float)web["slept"];
		body.cargo.SetActive(body.hasCargo);
	}

	public static byte[] Pack(Array data, int bytes)
	{
		byte[] raw = new byte[bytes];
		Buffer.BlockCopy(data, 0, raw, 0, bytes);
		using MemoryStream m = new MemoryStream();
		using (GZipStream z = new GZipStream(m, System.IO.Compression.CompressionLevel.Fastest))
		{
			z.Write(raw, 0, raw.Length);
		}
		return m.ToArray();
	}

	public static void Unpack(string base64, Array into, int bytes)
	{
		using GZipStream z = new GZipStream(new MemoryStream(Convert.FromBase64String(base64)), CompressionMode.Decompress);
		using MemoryStream m = new MemoryStream();
		z.CopyTo(m);
		if (m.Length != bytes)
		{
			throw new InvalidDataException("Saved layer has the wrong size");
		}
		Buffer.BlockCopy(m.ToArray(), 0, into, 0, bytes);
	}
}

public partial class WorldGeneration
{
	private readonly HashSet<GameObject> sceneObjects = new HashSet<GameObject>();

	private float layerClock;

	private static readonly string[] LayerFields = { "layerTimeSpent", "temperatureOffset", "currentTempCurve", "earthquakeDelay", "earthquakeTime", "earthquakeIntensity", "forceRain", "specialLightEnable", "allowEarthquakes", "hasRagdolled", "canStartMercRun", "spawnedMercBall", "skyColor", "lineOfSight" };

	private static IEnumerable<FieldInfo> LayerFieldInfos => LayerFields.Select((string n) => typeof(WorldGeneration).GetField(n, BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic));

	public bool CanSaveHere => biomeOverride == OverrideSceneType.None && worldExists && !generatingWorld && !doingRegen && !cutsceneActive && cutsceneCoroutine == null && body.alive;

	public JObject CaptureLayer()
	{
		int cells = (int)(width * height);
		return new JObject
		{
			["chunks"] = new JArray(chunkWidth, chunkHeight),
			["blocks"] = Convert.ToBase64String(WorldSave.Pack(worldBlocks, cells * 2)),
			["fluid"] = Convert.ToBase64String(WorldSave.Pack(FluidManager.main.fluid, cells)),
			["damage"] = new JArray(blockDamages.Select((BlockDamage d) => new JArray(d.pos.x, d.pos.y, d.damage))),
			["fields"] = WorldSave.EncFields(this, LayerFieldInfos),
			["clock"] = Time.timeSinceLevelLoad + layerClock,
			["fog"] = fogAmount,
			["gravity"] = Physics2D.gravity.y,
			["unchipped"] = unchippedMode,
			["modifiers"] = new JArray(Enumerable.Range(0, LayerModifier.availableModifiers.Length).Where((int i) => LayerModifier.availableModifiers[i].active)),
			["rain"] = skyMaterial.GetFloat("_RainIntensity"),
			["radiation"] = RadiationLine.line.active ? RadiationLine.line.timeGone : -1f,
			["chip"] = (bool)chip ? new JArray(chip.position.x, chip.position.y) : null,
			["player"] = new JArray(body.transform.position.x, body.transform.position.y),
			["objects"] = WorldSave.SaveObjects(sceneObjects, worldGrid.transform, chunks)
		};
	}

	private IEnumerator RestoreWorld(JObject web)
	{
		JToken saved = web["world"];
		JArray records = (JArray)saved["objects"];
		int cells = (int)(width * height);
		loadingObject.SetActive(value: true);
		generatingWorld = true;
		Physics2D.simulationMode = SimulationMode2D.Script;
		yield return WorldPreprocess();
		yield return WorldCreateBackground();
		foreach (Tilemap chunk in chunks)
		{
			foreach (Transform t in chunk.transform)
			{
				if (t.name != "ChunkBack")
				{
					Destroy(t.gameObject);
				}
			}
		}
		SetLoadingText("gencreatingcolliders");
		yield return null;
		WorldSave.Unpack((string)saved["blocks"], worldBlocks, cells * 2);
		UpdateWorld();
		yield return null;
		yield return null;
		GameObject[] made = WorldSave.CreateObjects(records, worldGrid.transform, chunks);
		yield return null;
		yield return null;
		// Some objects carve terrain or pour liquid when they start; the saved layer already contains that.
		WorldSave.Unpack((string)saved["blocks"], worldBlocks, cells * 2);
		UpdateWorld();
		WorldSave.Unpack((string)saved["fluid"], FluidManager.main.fluid, cells);
		WorldSave.FinishObjects(records, made, sceneObjects);
		ClearBlockDamages();
		foreach (JToken d in saved["damage"])
		{
			BlockDamage damage = new BlockDamage { pos = new Vector2Int((int)d[0], (int)d[1]), damage = (float)d[2] };
			blockDamages.Add(damage);
			damage.UpdateSprite();
		}
		WorldSave.DecFields(this, LayerFieldInfos, saved["fields"]);
		layerClock = (float)saved["clock"] - Time.timeSinceLevelLoad;
		foreach (JToken i in saved["modifiers"])
		{
			LayerModifier modifier = LayerModifier.availableModifiers[(int)i];
			modifier.active = true;
			if (modifier is UnchippedModifier unchip)
			{
				unchip.initiallyChipped = GetRunSettingBool("unchipped");
			}
		}
		if ((bool)saved["unchipped"] != unchippedMode)
		{
			SetUnchipped((bool)saved["unchipped"]);
		}
		Physics2D.gravity = new Vector2(0f, (float)saved["gravity"]);
		SetFog((float)saved["fog"]);
		WorldSave.ApplyBody(web);
		skyMaterial.SetColor("_TopColor", skyColor);
		skyMaterial.SetFloat("_RainIntensity", (float)saved["rain"]);
		if ((float)saved["radiation"] >= 0f)
		{
			RadiationLine.line.Activate();
		}
		foreach (GameObject go in made)
		{
			if (go && go.name.StartsWith("crystalbackground", StringComparison.OrdinalIgnoreCase))
			{
				tilemapback = go.transform.GetChild(0).GetChild(0).GetComponent<Tilemap>();
			}
		}
		if (saved["chip"] is JArray c)
		{
			Vector2 at = new Vector2((float)c[0], (float)c[1]);
			chip = made.Where((GameObject x) => x && x.GetComponent<ItemLock>()).OrderBy((GameObject x) => Vector2.Distance(x.transform.position, at)).FirstOrDefault()?.transform;
			if (isMercRun && (bool)chip)
			{
				PlayerCamera.main.SetChipIndicatorPos(at);
			}
		}
		Vector2 player = new Vector2((float)saved["player"][0], (float)saved["player"][1]);
		body.transform.position = player;
		body.rb.position = player;
		body.rb.velocity = Vector2.zero;
		mainCam.transform.position = new Vector3(player.x, player.y, mainCam.transform.position.z);
		GlobalDark.main.Darken();
		yield return new WaitUntil(() => !GlobalDark.main.IsDarkening());
		Physics2D.simulationMode = SimulationMode2D.FixedUpdate;
		generatingWorld = false;
		if ((float)saved["radiation"] >= 0f)
		{
			RadiationLine.line.Activate();
			RadiationLine.line.timeGone = (float)saved["radiation"];
		}
		caveAudio.Stop();
		caveAudio.clip = backgroundDrones[biomeDepth];
		caveAudio.Play();
		DisableAllChunks();
		UpdateChunkVisibility();
		timeSinceFinishedGeneration = 0f;
		loadingObject.SetActive(value: false);
		PlayerCamera.main.DoAlert(Locale.GetOther("layer") + " " + (biomeDepth + 1) + "\n" + biomeTitles[biomeDepth], important: true);
		if (biomeDepth == 8)
		{
			StartCoroutine(GeothermalLavaCool());
		}
		if (biomeDepth == 9)
		{
			MusicManager.main.PlayLayerSong();
		}
		if (biomeDepth == 10)
		{
			MusicManager.main.StartCoroutine(MusicManager.main.AscentMusic());
		}
		crimsonParticle.SetActive(biomeDepth == 10);
		MusicManager.main.cutsceneVolMult = 1f;
		WWMRLight.inst.light.enabled = biomeDepth == 9 || specialLightEnable;
	}

	private void RememberSceneObjects()
	{
		Physics2D.simulationMode = SimulationMode2D.FixedUpdate;
		foreach (GameObject go in SceneManager.GetActiveScene().GetRootGameObjects())
		{
			sceneObjects.Add(go);
		}
	}
}
