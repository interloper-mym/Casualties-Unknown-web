using UnityEngine;

public class PlayedSound : MonoBehaviour
{
	[System.NonSerialized]
	public AudioClip pending;

	private AudioSource source;

	private void Awake()
	{
		source = GetComponent<AudioSource>();
	}

	private void Update()
	{
		if ((bool)pending && pending.loadState != AudioDataLoadState.Failed)
		{
			if (pending.loadState == AudioDataLoadState.Loaded)
			{
				source.PlayOneShot(pending);
				pending = null;
			}
			return;
		}
		if (!source.isPlaying)
		{
			Object.Destroy(base.gameObject);
		}
	}
}
