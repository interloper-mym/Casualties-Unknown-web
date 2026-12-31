using UnityEngine;

/// Remembers which prefab child a world object was copied from, so a save can recreate it.
public class SaveOrigin : MonoBehaviour
{
	public string path;

	public string child;
}
