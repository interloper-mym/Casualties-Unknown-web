using UnityEditor;
using UnityEditor.Build;
using UnityEditor.Build.Reporting;
using UnityEngine;

public static class WebBuild
{
	public static void Setup()
	{
		PlayerSettings.companyName = "Orsoniks";
		PlayerSettings.productName = "CasualtiesUnknown";
		PlayerSettings.bundleVersion = "1.1.0";
		PlayerSettings.colorSpace = ColorSpace.Linear;
		PlayerSettings.runInBackground = true;
		PlayerSettings.SplashScreen.show = false;
		PlayerSettings.SetUseDefaultGraphicsAPIs(BuildTarget.WebGL, false);
		PlayerSettings.SetGraphicsAPIs(BuildTarget.WebGL, new[] { UnityEngine.Rendering.GraphicsDeviceType.OpenGLES3 });
		PlayerSettings.WebGL.compressionFormat = WebGLCompressionFormat.Disabled;
		PlayerSettings.WebGL.exceptionSupport = System.Environment.GetEnvironmentVariable("WEBPORT_DEBUG") == "1" ? WebGLExceptionSupport.FullWithStacktrace : WebGLExceptionSupport.FullWithoutStacktrace;
		PlayerSettings.WebGL.dataCaching = false;
		PlayerSettings.WebGL.nameFilesAsHashes = false;
		PlayerSettings.WebGL.initialMemorySize = 512;
		PlayerSettings.WebGL.maximumMemorySize = 4096;
		PlayerSettings.SetManagedStrippingLevel(NamedBuildTarget.WebGL, ManagedStrippingLevel.Minimal);
		PlayerSettings.SetApiCompatibilityLevel(NamedBuildTarget.WebGL, ApiCompatibilityLevel.NET_Unity_4_8);
		EditorBuildSettings.scenes = new[]
		{
			new EditorBuildSettingsScene("Assets/Scenes/PreGen.unity", true),
			new EditorBuildSettingsScene("Assets/Scenes/SampleScene.unity", true)
		};
		LinkRendererFeatures();
		AssetDatabase.SaveAssets();
		Debug.Log("WEBBUILD setup done");
	}

	// The four full-screen effects are sub-assets of Renderer2D; Unity can null the links on a cold import.
	static void LinkRendererFeatures()
	{
		const string path = "Assets/MonoBehaviour/Renderer2D.asset";
		string[] order = { "BonusScreenPass", "DamagePass", "EffectsPass", "AberPass" };
		var data = AssetDatabase.LoadMainAssetAtPath(path);
		var subs = AssetDatabase.LoadAllAssetsAtPath(path);
		var so = new SerializedObject(data);
		var list = so.FindProperty("m_RendererFeatures");
		list.arraySize = order.Length;
		int ok = 0;
		for (int i = 0; i < order.Length; i++)
		{
			var f = System.Array.Find(subs, s => s != null && s.name == order[i]);
			list.GetArrayElementAtIndex(i).objectReferenceValue = f;
			if (f != null && new SerializedObject(f).FindProperty("passMaterial").objectReferenceValue != null) ok++;
		}
		so.ApplyModifiedPropertiesWithoutUndo();
		EditorUtility.SetDirty(data);
		Debug.Log("WEBBUILD renderer features linked " + ok + "/" + order.Length);
		if (ok != order.Length) throw new BuildFailedException("Renderer2D features missing");
	}

	public static void Build()
	{
		Setup();
		BuildReport r = BuildPipeline.BuildPlayer(EditorBuildSettings.scenes, "Build/web", BuildTarget.WebGL, BuildOptions.None);
		Debug.Log("WEBBUILD " + r.summary.result + " errors=" + r.summary.totalErrors + " size=" + r.summary.totalSize);
		if (Application.isBatchMode)
		{
			EditorApplication.Exit(r.summary.result == BuildResult.Succeeded ? 0 : 1);
		}
	}
}
