using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using TMPro;
using UnityEngine;

public class MP3Menu : MonoBehaviour
{
	public TMP_Dropdown dropdown;

	[SerializeField]
	public static List<AudioClip> clips;

	public static List<TMP_Dropdown.OptionData> dropdownList;

	private static bool loadingMusic;

	public void UpdateList()
	{
		if (dropdownList == null)
		{
			dropdownList = new List<TMP_Dropdown.OptionData>();
			clips = Resources.LoadAll<AudioClip>("Sounds/music").ToList();
			for (int i = 0; i < clips.Count; i++)
			{
				string postfix = GetPostfix(i % 8);
				dropdownList.Add(new TMP_Dropdown.OptionData(clips[i].name + postfix));
			}
		}
	}

	private void Start()
	{
		dropdown.ClearOptions();
		UpdateList();
		dropdown.AddOptions(dropdownList);
	}

	public void Play()
	{
		if (!loadingMusic)
		{
			MusicManager.main.PlaySong(clips[dropdown.value]);
			Exit();
		}
	}

	public void Exit()
	{
		if (!loadingMusic)
		{
			PlayerCamera.main.PlayUISound(PlayerCamera.UISoundType.Close);
			Object.Destroy(base.gameObject);
		}
	}

	public string GetPostfix(int index)
	{
		return index switch
		{
			0 => ".mp3", 
			1 => ".ogg", 
			2 => ".wav", 
			3 => ".flac", 
			4 => ".aac", 
			5 => ".webm", 
			6 => ".3gp", 
			7 => ".m4a", 
			_ => "", 
		};
	}
}
