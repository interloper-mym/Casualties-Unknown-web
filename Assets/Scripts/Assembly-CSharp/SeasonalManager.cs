using System;
using UnityEngine;

public class SeasonalManager : MonoBehaviour
{
	public enum SeasonalEventType
	{
		None = 0,
		Halloween = 1,
		Holidays = 2
	}

	/// Web port: season picked on the title screen. 0 follows the date, otherwise the event + 1.
	public static int Choice
	{
		get => Mathf.Clamp(PlayerPrefs.GetInt("webportseason"), 0, 3);
		set
		{
			PlayerPrefs.SetInt("webportseason", value);
			WebPort.Sync();
		}
	}

	public static SeasonalEventType GetSeasonalEvent()
	{
		return Choice == 0 ? EventByDate() : (SeasonalEventType)(Choice - 1);
	}

	private static SeasonalEventType EventByDate()
	{
		DateTime now = DateTime.Now;
		if ((now.Month == 10 && now.Day >= 10) || (now.Month == 11 && now.Day <= 1))
		{
			return SeasonalEventType.Halloween;
		}
		if ((now.Month == 12 && now.Day >= 10) || (now.Month == 1 && now.Day <= 4))
		{
			return SeasonalEventType.Holidays;
		}
		return SeasonalEventType.None;
	}
}
