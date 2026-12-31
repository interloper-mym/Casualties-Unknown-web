using UnityEngine;

public class NanoTechScanner : MonoBehaviour
{
	private bool didChipLine;

	private bool didInitialLine;

	private Talker talker;

	private void Start()
	{
		talker = GetComponent<Talker>();
	}

	private void Update()
	{
		InventorySlot component;
		bool flag = (bool)base.transform.parent && base.transform.parent.TryGetComponent<InventorySlot>(out component);
		if (PlayerCamera.main.chipHeight.HasValue && !didInitialLine && !WorldGeneration.world.generatingWorld && flag)
		{
			didInitialLine = true;
			string other = Locale.GetOther("nanotechdepthinitial" + ((PlayerCamera.main.chipHeight.Value.x > 0f) ? "right" : "left"));
			float distance = (float)WorldGeneration.world.totalTraveled + (0f - (PlayerCamera.main.chipHeight.Value.y - (float)WorldGeneration.world.halfHeight)) * 0.3f;
			talker.Talk(other.Replace("<>", Mathf.RoundToInt(Units.ConvertDistance(distance)) + Units.DistanceUnit()));
		}
		if (PlayerCamera.main.chipHeight.HasValue && !didChipLine && !WorldGeneration.world.generatingWorld && base.transform.position.y < PlayerCamera.main.chipHeight.Value.y + 3f && flag)
		{
			didChipLine = true;
			talker.Talk(Locale.GetOther("nanotechdepth"));
		}
		PlayerCamera.main.techScannerHeld = flag;
		if (WorldGeneration.world.generatingWorld)
		{
			didInitialLine = false;
			didChipLine = false;
		}
	}

	private void OnDestroy()
	{
		PlayerCamera.main.techScannerHeld = false;
	}
}
