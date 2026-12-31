using System;
using System.Collections;
using System.IO;
using System.Runtime.InteropServices;
using System.Security.Cryptography;
using Newtonsoft.Json.Linq;
using TMPro;
using UnityEngine;
using UnityEngine.Events;
using UnityEngine.SceneManagement;
using UnityEngine.UI;

/// Save anywhere, save to a file and load from a file.
public class WebPortFiles : MonoBehaviour
{
	private static WebPortFiles instance;

	private bool loading;

#if UNITY_WEBGL && !UNITY_EDITOR
	[DllImport("__Internal")] private static extern void WebPortDownload(string name, byte[] data, int length);
	[DllImport("__Internal")] private static extern void WebPortPickFile(string path);
	[DllImport("__Internal")] private static extern void WebPortCopy(string text);
	[DllImport("__Internal")] private static extern void WebPortPaste();
#else
	private static void WebPortDownload(string name, byte[] data, int length) { }
	private static void WebPortPickFile(string path) { }
	private static void WebPortCopy(string text) { }
	private static void WebPortPaste() { }
#endif

	private static WebPortFiles Instance
	{
		get
		{
			if (!instance)
			{
				instance = new GameObject("WebPortFiles").AddComponent<WebPortFiles>();
				DontDestroyOnLoad(instance.gameObject);
			}
			return instance;
		}
	}

	private static string PickedPath => Application.persistentDataPath + "/picked.tmp";

	private static void Say(string text, bool ok)
	{
		if ((bool)PauseHandler.main)
		{
			PauseHandler.main.pauseText.text = text;
			PlayerCamera.main.PlayUISound(ok ? PlayerCamera.UISoundType.MiniClick : PlayerCamera.UISoundType.Deny);
		}
		else
		{
			PreRunScript.instance.ShowSaveMessage(text);
		}
	}

	private static bool CanSave()
	{
		if (WorldGeneration.world.CanSaveHere)
		{
			return true;
		}
		Say("You cannot save right now.", ok: false);
		return false;
	}

	public static void SaveHere()
	{
		if (!CanSave())
		{
			return;
		}
		try
		{
			SaveSystem.SaveHere();
			Say("Run saved.\nContinue it from here at any time.", ok: true);
		}
		catch (Exception ex)
		{
			Debug.LogError("Save failed: " + ex);
			Say("The save failed:\n" + ex.Message, ok: false);
		}
	}

	public static void SaveToFile()
	{
		if (!CanSave())
		{
			return;
		}
		try
		{
			byte[] data = SaveSystem.BuildSave(anywhere: true);
			Download(data, WorldGeneration.world.biomeDepth + 1, WoundView.view.cInfo[2]);
			Say("Save file downloaded.", ok: true);
		}
		catch (Exception ex)
		{
			Debug.LogError("Save failed: " + ex);
			Say("The save failed:\n" + ex.Message, ok: false);
		}
	}

	public static void Download(byte[] data, int layer, int id)
	{
		WebPortDownload("CasualtiesUnknown-" + id + "-layer" + layer + "-" + DateTime.Now.ToString("yyyyMMdd-HHmmss") + ".sv", data, data.Length);
	}

	public static void LoadFromFile()
	{
		_ = Instance;
		WebPortPickFile(PickedPath);
	}

	public static void Copy(string text)
	{
		GUIUtility.systemCopyBuffer = text;
		WebPortCopy(text);
	}

	/// Asks the browser for the clipboard; the answer arrives in Pasted.
	public static void Paste()
	{
		_ = Instance;
		WebPortPaste();
	}

	public void Pasted(string text)
	{
		if (!string.IsNullOrWhiteSpace(text) && (bool)PreRunScript.instance)
		{
			PreRunScript.instance.PasteSettings(text.Trim());
		}
	}

	/// Called by the page once the chosen file is at PickedPath.
	public void FilePicked(string error)
	{
		try
		{
			if (!string.IsNullOrEmpty(error))
			{
				throw new IOException(error);
			}
			byte[] data = File.ReadAllBytes(PickedPath);
			File.Delete(PickedPath);
			JObject save;
			try
			{
				save = JObject.Parse(SaveSystem.Unzip(data));
			}
			catch (Exception)
			{
				throw new InvalidDataException("This is not a Casualties: Unknown save file.");
			}
			if (save["body"] == null || save["limbs"] == null || save["items"] == null || save["biome"] == null || save["character"] == null)
			{
				throw new InvalidDataException("This is not a Casualties: Unknown save file.");
			}
			using MD5 md5 = MD5.Create();
			string path = SaveSystem.KeptPath(new Guid(md5.ComputeHash(data)).ToString());
			File.WriteAllBytes(path, data);
			WebPort.Sync();
			if ((bool)PreRunScript.instance)
			{
				// Someone bringing a save has played before: no "take the course first" prompt.
				PlayerPrefs.SetInt("didbasiccourse", 1);
				PreRunScript.instance.RefreshSaves();
				PreRunScript.instance.LoadRun(path, (int)save["character"]);
			}
			else if (!loading)
			{
				StartCoroutine(SwitchRun(path, (int)save["character"]));
			}
		}
		catch (Exception ex)
		{
			Debug.LogWarning("Load from file: " + ex);
			Say(ex.Message, ok: false);
		}
	}

	private IEnumerator SwitchRun(string path, int character)
	{
		loading = true;
		GlobalDark.main.Darken();
		float giveUp = Time.realtimeSinceStartup + 3f;
		yield return new WaitUntil(() => !GlobalDark.main.IsDarkening() || Time.realtimeSinceStartup > giveUp);
		PreRunScript.characterSelected = character;
		SaveSystem.runToLoad = path;
		SaveSystem.loadedRun = true;
		Time.timeScale = 1f;
		loading = false;
		SceneManager.LoadScene("SampleScene");
	}

	// ---------- buttons ----------

	private static readonly string[] SaveIcon =
	{
		"XXXXXXXXXXXXX..",
		"XX..XXXXX..XXX.",
		"XX..XXXXX..XXXX",
		"XX..XXXXX..XXXX",
		"XX..XXXXX..XXXX",
		"XX.........XXXX",
		"XXXXXXXXXXXXXXX",
		"XXXXXXXXXXXXXXX",
		"XX...........XX",
		"XX.XXXXXXXXX.XX",
		"XX...........XX",
		"XX.XXXXXXXXX.XX",
		"XX...........XX",
		"XX...........XX",
		"XXXXXXXXXXXXXXX"
	};

	private static readonly string[] DownIcon =
	{
		".....XXXXX.....",
		".....XXXXX.....",
		".....XXXXX.....",
		".....XXXXX.....",
		".....XXXXX.....",
		".XXXXXXXXXXXXX.",
		"..XXXXXXXXXXX..",
		"...XXXXXXXXX...",
		"....XXXXXXX....",
		".....XXXXX.....",
		"......XXX......",
		"XX.....X.....XX",
		"XX...........XX",
		"XXXXXXXXXXXXXXX",
		"XXXXXXXXXXXXXXX"
	};

	private static readonly string[] UpIcon =
	{
		".......X.......",
		"......XXX......",
		".....XXXXX.....",
		"....XXXXXXX....",
		"...XXXXXXXXX...",
		"..XXXXXXXXXXX..",
		".XXXXXXXXXXXXX.",
		".....XXXXX.....",
		".....XXXXX.....",
		".....XXXXX.....",
		".....XXXXX.....",
		"XX...XXXXX...XX",
		"XX...........XX",
		"XXXXXXXXXXXXXXX",
		"XXXXXXXXXXXXXXX"
	};

	/// Icon in the same ringed, 1-bit style as the game's own pause buttons.
	private static Sprite Icon(string[] rows, bool ring)
	{
		int size = ring ? 40 : 19;
		Texture2D tex = new Texture2D(size, size, TextureFormat.RGBA32, mipChain: false) { filterMode = FilterMode.Point };
		Color32[] px = new Color32[size * size];
		float mid = (size - 1) * 0.5f;
		for (int y = 0; y < size; y++)
		{
			for (int x = 0; x < size; x++)
			{
				float r = Mathf.Sqrt((x - mid) * (x - mid) + (y - mid) * (y - mid));
				int ix = x - (size - 15) / 2;
				int iy = 14 - (y - (size - 15) / 2);
				bool on = (ring && Mathf.Abs(r - mid) < 0.5f) || (ix >= 0 && ix < 15 && iy >= 0 && iy < 15 && rows[iy][ix] == 'X');
				px[y * size + x] = on ? new Color32(255, 255, 255, 255) : (ring && r < mid) ? new Color32(0, 0, 0, 255) : new Color32(0, 0, 0, 0);
			}
		}
		tex.SetPixels32(px);
		tex.Apply();
		return Sprite.Create(tex, new Rect(0f, 0f, size, size), Vector2.one * 0.5f, 40f);
	}

	private static void Setup(GameObject go, string name, string desc, UnityAction action)
	{
		go.name = name;
		go.SetActive(value: true);
		Button button = go.GetComponent<Button>();
		button.onClick = new Button.ButtonClickedEvent();
		button.onClick.AddListener(action);
		UITooltip tip = go.GetComponent<UITooltip>() ? go.GetComponent<UITooltip>() : go.AddComponent<UITooltip>();
		tip.skipLocale = true;
		tip.tipName = name;
		tip.tipDesc = desc;
	}

	public static void AddPauseButtons(PauseHandler pause)
	{
		RectTransform template = pause.buttons[0];
		void Add(string name, string desc, string[] icon, Vector2 pos, UnityAction action)
		{
			GameObject go = Instantiate(template.gameObject, template.parent);
			go.GetComponent<RectTransform>().anchoredPosition = pos;
			go.GetComponent<Image>().sprite = Icon(icon, ring: true);
			Setup(go, name, desc, action);
			pause.buttons.Add(go.GetComponent<RectTransform>());
		}
		Add("Save", "Save the run right here and keep playing. The save stays on the main menu, under Continue.", SaveIcon, new Vector2(-240f, 349f), SaveHere);
		Add("Save to file", "Download the run as a file.", DownIcon, new Vector2(0f, 421.2f), SaveToFile);
		Add("Load from file", "Open a downloaded save. The current run is left behind, so save it first.", UpIcon, new Vector2(240f, 349f), LoadFromFile);
	}

	public static void AddMenuButton(Button load)
	{
		RectTransform original = (RectTransform)load.transform;
		GameObject go = Instantiate(load.gameObject, original.parent);
		go.transform.SetSiblingIndex(original.GetSiblingIndex() + 1);
		RectTransform rect = (RectTransform)go.transform;
		rect.anchorMin = new Vector2(original.anchorMax.x + 0.004f, original.anchorMin.y);
		rect.anchorMax = new Vector2(Mathf.Min(0.996f, original.anchorMax.x + 0.2f), original.anchorMax.y);
		foreach (UILocalizer l in go.GetComponentsInChildren<UILocalizer>(includeInactive: true))
		{
			Destroy(l);
		}
		go.GetComponentInChildren<TextMeshProUGUI>().text = "Load from file";
		Setup(go, "Load from file", "Open a save you downloaded earlier.", LoadFromFile);
	}

	public static GameObject AddSeasonButton(Button template, Transform canvas)
	{
		GameObject go = Instantiate(template.gameObject, canvas);
		RectTransform rect = (RectTransform)go.transform;
		rect.anchorMin = rect.anchorMax = rect.pivot = Vector2.one;
		rect.anchoredPosition = new Vector2(-24f, -24f);
		rect.sizeDelta = new Vector2(480f, 60f);
		foreach (UILocalizer l in go.GetComponentsInChildren<UILocalizer>(includeInactive: true))
		{
			Destroy(l);
		}
		Setup(go, "Season", "Click to switch: Auto (by date), Normal, Halloween, Holidays. New runs start with it.", delegate
		{
			PreRunScript.instance.NextSeason();
		});
		go.GetComponent<Button>().interactable = true;
		go.SetActive(value: false);
		return go;
	}

	public static void AddDownloadButton(GameObject row, string path, int layer, int id)
	{
		GameObject go = new GameObject("Download", typeof(RectTransform), typeof(Image), typeof(Button));
		RectTransform rect = (RectTransform)go.transform;
		rect.SetParent(row.transform, worldPositionStays: false);
		rect.anchorMin = rect.anchorMax = new Vector2(1f, 0f);
		rect.anchoredPosition = new Vector2(-122f, 34f);
		rect.sizeDelta = new Vector2(46f, 46f);
		go.GetComponent<Image>().sprite = Icon(DownIcon, ring: false);
		Setup(go, "Save to file", "Download this save.", delegate
		{
			Download(File.ReadAllBytes(path), layer, id);
		});
	}
}
