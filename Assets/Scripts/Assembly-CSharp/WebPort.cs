using System.Runtime.InteropServices;
using UnityEngine;

/// Browser replacements for the desktop-only calls the game makes.
public static class WebPort
{
	public static readonly string[] Languages = { "EN", "zh-CN" };

#if UNITY_WEBGL && !UNITY_EDITOR
	[DllImport("__Internal")] private static extern void WebPortSync();
	[DllImport("__Internal")] private static extern void WebPortReload();
	[DllImport("__Internal")] private static extern void WebPortWatermark(int on);
#else
	private static void WebPortSync() { }
	private static void WebPortReload() { }
	private static void WebPortWatermark(int on) { }
#endif

	private static bool watermark = true;

	/// The page shows the watermark while it loads, then only on the bare title screen.
	public static void ShowWatermark(bool on)
	{
		if (on != watermark)
		{
			watermark = on;
			WebPortWatermark(on ? 1 : 0);
		}
	}

	/// Flush saves and settings to IndexedDB.
	public static void Sync()
	{
		PlayerPrefs.Save();
		WebPortSync();
	}

	public static void Reload()
	{
		Sync();
		WebPortReload();
	}

	public static string ReadLanguage(string name)
	{
		TextAsset asset = Resources.Load<TextAsset>("Lang/" + name);
		return asset ? asset.text : null;
	}

	public static Resolution MaxResolution
	{
		get
		{
			Resolution[] all = Screen.resolutions;
			if (all != null && all.Length > 0)
			{
				return all[all.Length - 1];
			}
			return new Resolution { width = Screen.width, height = Screen.height };
		}
	}

	/// The page sizes the canvas, so only fullscreen is honoured.
	public static void SetResolution(int width, int height, FullScreenMode fullscreenMode)
	{
		bool full = fullscreenMode != FullScreenMode.Windowed;
		if (Screen.fullScreen != full && Time.realtimeSinceStartup > 5f)
		{
			Screen.fullScreen = full;
		}
	}
}
