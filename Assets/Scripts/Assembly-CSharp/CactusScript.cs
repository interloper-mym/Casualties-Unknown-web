using UnityEngine;

public class CactusScript : MonoBehaviour
{
	private float lastHit;

	private void OnCollisionStay2D(Collision2D collision)
	{
		if (!(Time.time - lastHit < 0.5f) && Utils.GetBody(collision.gameObject, out var body))
		{
			lastHit = Time.time;
			body.SetVelocity(Vector2.Lerp(body.rb.velocity, (body.transform.position - base.transform.position).normalized * 15f, 0.6f));
			Limb limb = body.limbs.PickRandom();
			limb.pain += 30f;
			limb.skinHealth -= 10f;
			limb.bleedAmount += 2f;
			if (limb.shrapnel == 0)
			{
				limb.shrapnel = 1;
			}
			body.DoGoreSound();
			GetComponent<BuildingEntity>().health -= 10f;
		}
	}
}
