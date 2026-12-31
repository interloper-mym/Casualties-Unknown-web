using UnityEngine;

/// Stand-ins for the Unity.VisualScripting extension methods the game used.
public static class ObjectExtensions
{
	private static GameObject Go(Object o)
	{
		return o is GameObject g ? g : ((Component)o).gameObject;
	}

	public static T AddComponent<T>(this Object o) where T : Component
	{
		return Go(o).AddComponent<T>();
	}

	public static T GetComponent<T>(this Object o)
	{
		return Go(o).GetComponent<T>();
	}

	public static T GetOrAddComponent<T>(this Object o) where T : Component
	{
		return Go(o).TryGetComponent<T>(out var c) ? c : Go(o).AddComponent<T>();
	}
}
