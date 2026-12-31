using Newtonsoft.Json;
using UnityEngine;
using UnityEngine.Rendering.Universal;

[Saveable]
[JsonObject(MemberSerialization.OptIn)]
public class FlareScript : MonoBehaviour
{
	[JsonProperty]
	public bool activated;

	private Light2D light;

	private LightItem lightItem;

	private Item item;

	public Sprite openSprite;

	private Transform lens;

	private SpriteRenderer lensSpr;

	private void Start()
	{
		light = GetComponent<Light2D>();
		lightItem = GetComponent<LightItem>();
		item = GetComponent<Item>();
		lens = base.transform.GetChild(0);
		lensSpr = lens.GetComponent<SpriteRenderer>();
		if (activated)
		{
			Activate();
		}
	}

	private void Update()
	{
		item.decayMultiplier = (activated ? 1f : 0f);
		lightItem.shouldEnable = activated && item.condition > 0f;
		light.intensity = 1.5f + Mathf.PerlinNoise1D(Time.time * 5f);
		light.pointLightOuterRadius = 28f + Mathf.PerlinNoise1D(Time.time * 5f) * 10f;
		float num = Mathf.PerlinNoise1D(Time.time * 2f) * 0.5f;
		light.color = new Color(0.75f + Mathf.PerlinNoise1D(Time.time * 1.5f) * 0.25f, num, num);
		lensSpr.enabled = light.enabled;
		lensSpr.color = Color.white.WithAlpha(0.3f + Mathf.PerlinNoise1D(Time.time * 12f) * 0.5f);
	}

	private void LateUpdate()
	{
		lens.transform.rotation = Quaternion.identity;
	}

	public void Activate()
	{
		activated = true;
		GetComponent<SpriteRenderer>().sprite = openSprite;
	}
}
