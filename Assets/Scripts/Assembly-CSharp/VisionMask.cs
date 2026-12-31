using System.Collections.Generic;
using UnityEngine;

[RequireComponent(typeof(MeshFilter), typeof(MeshRenderer))]
public class VisionMask : MonoBehaviour
{
	private Mesh mesh;

	public float farDistance = 50f;

	private void Awake()
	{
		mesh = new Mesh
		{
			name = "VisionMask"
		};
		GetComponent<MeshFilter>().mesh = mesh;
	}

	public void ClearMask()
	{
		mesh.Clear();
	}

	public void UpdateMask(Vector2 playerPos, List<Vector2> hitPoints)
	{
		if (hitPoints != null && hitPoints.Count >= 3)
		{
			mesh.Clear();
			List<Vector3> list = new List<Vector3>();
			List<Vector2> list2 = new List<Vector2>();
			int count = hitPoints.Count;
			for (int i = 0; i < count; i++)
			{
				Vector2 normalized = (hitPoints[i] - playerPos).normalized;
				list.Add(hitPoints[i] + normalized * farDistance);
				list2.Add(new Vector2((float)i / (float)count, 1f));
			}
			for (int j = 0; j < count; j++)
			{
				list.Add(hitPoints[j]);
				list2.Add(new Vector2((float)j / (float)count, 0f));
			}
			List<int> list3 = new List<int>();
			for (int k = 0; k < count; k++)
			{
				int num = (k + 1) % count;
				list3.Add(k);
				list3.Add(num);
				list3.Add(num + count);
				list3.Add(k);
				list3.Add(num + count);
				list3.Add(k + count);
			}
			mesh.SetVertices(list);
			mesh.SetUVs(0, list2);
			mesh.SetTriangles(list3, 0);
			mesh.RecalculateNormals();
		}
	}
}
