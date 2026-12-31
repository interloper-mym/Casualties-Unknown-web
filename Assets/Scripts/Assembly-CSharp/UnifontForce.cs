using TMPro;
using UnityEngine;

public class UnifontForce : MonoBehaviour
{
	private static TMP_FontAsset fontAsset;

	private void Start()
	{
		if (fontAsset == null)
		{
			fontAsset = Resources.Load<GameObject>("Special/VolumeWarning").GetComponent<TextMeshProUGUI>().font;
		}
		if (Locale.currentLang.forceUnifont)
		{
			if (base.gameObject.TryGetComponent<TextMeshProUGUI>(out var component))
			{
				component.font = fontAsset;
			}
			if (base.gameObject.TryGetComponent<TextMeshPro>(out var component2))
			{
				component2.font = fontAsset;
			}
		}
	}
}
