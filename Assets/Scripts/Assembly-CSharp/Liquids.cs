using System.Collections.Generic;
using UnityEngine;

public static class Liquids
{
	public static List<string> DangerList = new List<string>
	{
		"mindwipe", "bleach", "braingrow", "fentanyl", "mercury", "sleepingpills", "mold", "morphine", "painkillers", "antidepressants",
		"oxyline", "heroin"
	};

	public static Dictionary<string, LiquidType> Registry = new Dictionary<string, LiquidType>
	{
		["water"] = new LiquidType
		{
			localeName = "cleanwater",
			color = new Color32(117, 209, byte.MaxValue, byte.MaxValue),
			valuePerLiter = 14f,
			onDrink = delegate(float ml, Body body)
			{
				float num104 = ml * 0.001f;
				body.Drink(num104 * 90f);
				body.temperature -= num104 * 2.5f;
			},
			injectionSickness = 0f,
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("water", 1f)
			}
		},
		["carbonatedwater"] = new LiquidType
		{
			localeName = "carbonatedwater",
			color = new Color32(102, 166, byte.MaxValue, byte.MaxValue),
			valuePerLiter = 17f,
			onDrink = delegate(float ml, Body body)
			{
				float num103 = ml * 0.001f;
				body.Drink(num103 * 90f);
				body.Burp();
				body.happiness += num103 * 8f;
				body.temperature -= num103 * 2.5f;
			},
			injectionSickness = 0f,
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("water", 1f)
			}
		},
		["lrdserum"] = new LiquidType
		{
			localeName = "lrdserum",
			color = new Color32(212, 203, 135, byte.MaxValue),
			valuePerLiter = 120f,
			injectionSickness = 0f,
			onDrink = delegate(float ml, Body body)
			{
				body.sicknessAmount += ml / 1000f * 50f;
				body.talker.EatBad();
			}
		},
		["morphine"] = new LiquidType
		{
			localeName = "morphine",
			color = new Color(0.588f, 0.482f, 0.373f),
			valuePerLiter = 110f,
			onDrink = delegate(float ml, Body body)
			{
				float num102 = ml * 0.01f;
				body.GetOrAddComponent<Painkillers>().opiateAmount += num102 * 40f;
			},
			injectionSickness = 0f,
			injectable = true,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num101 = ml * 0.01f;
				limb.body.GetOrAddComponent<Painkillers>().opiateAmount += num101 * 90f;
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("opiate", 1f)
			}
		},
		["biochem"] = new LiquidType
		{
			localeName = "biochem",
			color = new Color(0.702f, 1f, 0.145f),
			valuePerLiter = 45f,
			onDrink = delegate(float ml, Body body)
			{
				float hundredML = ml * 0.01f;
				body.sicknessAmount += hundredML * 40f;
				body.happiness -= hundredML * 10f;
				body.talker.EatBad();
				CoUtils.instance.DoTimedOp("biochem", delegate
				{
					body.limbs[0].pain += hundredML * 5f;
					body.limbs[1].pain += hundredML * 5f;
					body.limbs[0].muscleHealth -= hundredML * 2.5f;
					body.limbs[1].muscleHealth -= hundredML * 3f;
				}, 10f);
				body.limbs[0].SetDisinfect(Mathf.Clamp01(hundredML) * 200f);
			},
			injectable = true,
			injectionSickness = 2f,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num100 = ml * 0.01f;
				limb.SetDisinfect(num100 * 30f);
				limb.body.sicknessAmount += num100 * 100f;
				Limb[] limbs4 = limb.body.limbs;
				foreach (Limb obj in limbs4)
				{
					obj.muscleHealth -= num100 * 10f;
					obj.pain += num100 * 40f;
				}
			}
		},
		["opium"] = new LiquidType
		{
			localeName = "opium",
			color = new Color(1f, 0.922f, 0.318f),
			valuePerLiter = 100f,
			onDrink = delegate(float ml, Body body)
			{
				float num99 = ml * 0.01f;
				body.GetOrAddComponent<Painkillers>().opiateAmount += num99 * 20f;
			},
			injectionSickness = 0f,
			injectable = true,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num98 = ml * 0.01f;
				limb.body.GetOrAddComponent<Painkillers>().opiateAmount += num98 * 40f;
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("opiate", 0.4f)
			}
		},
		["painkillers"] = new LiquidType
		{
			localeName = "painkillers",
			color = new Color(1f, 1f, 1f),
			valuePerLiter = 125f,
			onDrink = delegate(float ml, Body body)
			{
				float num97 = ml * 0.01f;
				body.GetOrAddComponent<Painkillers>().opiateAmount += num97 * 140f;
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("opiate", 1f)
			}
		},
		["heroin"] = new LiquidType
		{
			localeName = "heroin",
			color = new Color(0.92f, 0.92f, 0.92f),
			valuePerLiter = 140f,
			onDrink = delegate(float ml, Body body)
			{
				float num96 = ml * 0.01f;
				body.GetOrAddComponent<Painkillers>().opiateAmount += num96 * 60f;
				body.sicknessAmount += num96 * 25f;
			},
			injectable = true,
			injectionSickness = 0f,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num95 = ml * 0.01f;
				limb.body.GetOrAddComponent<Painkillers>().opiateAmount += num95 * 130f;
				limb.body.sicknessAmount += num95 * 50f;
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("opiate", 1.5f)
			}
		},
		["naloxone"] = new LiquidType
		{
			localeName = "naloxone",
			color = new Color(0.91f, 0.847f, 0.745f),
			valuePerLiter = 80f,
			onDrink = delegate
			{
			},
			injectionSickness = 0f,
			injectable = true,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num94 = ml * 0.01f;
				if (limb.body.TryGetComponent<Painkillers>(out var component2))
				{
					component2.antagonistAmount += num94 * 50f;
				}
			}
		},
		["naltrexone"] = new LiquidType
		{
			localeName = "naltrexone",
			color = new Color(1f, 1f, 1f),
			valuePerLiter = 100f,
			onDrink = delegate(float ml, Body body)
			{
				float num93 = ml * 0.05f;
				CoUtils.instance.DoTimedOp("naltrexone", delegate
				{
					body.sicknessAmount -= 1f;
				}, 25f * num93);
				if (Random.Range(0f, 1f) < 0.15f * num93)
				{
					body.vomiter.Vomit();
				}
				body.happiness -= 2f * num93;
				if (body.TryGetComponent<Painkillers>(out var component))
				{
					component.antagonistAmount += 15f * num93;
					component.opiateTolerance -= 15f * num93;
				}
			}
		},
		["ceftriaxone"] = new LiquidType
		{
			localeName = "ceftriaxone",
			color = new Color(0.275f, 0.812f, 0.188f),
			valuePerLiter = 170f,
			onDrink = delegate
			{
			},
			injectable = true,
			injectionSickness = 0f,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num92 = ml * 0.01f;
				limb.body.antibioticImmunityTime += 1125f * num92;
				limb.pain += num92 * 80f;
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("disinfectant", 1f)
			}
		},
		["fentanyl"] = new LiquidType
		{
			localeName = "fentanyl",
			color = new Color(0.341f, 0.949f, 1f),
			valuePerLiter = 2000f,
			onDrink = delegate(float ml, Body body)
			{
				float num91 = ml * 0.1f;
				body.GetOrAddComponent<Painkillers>().opiateAmount += num91 * 400f;
			},
			injectable = true,
			injectionSickness = 0f,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num90 = ml * 0.1f;
				limb.body.GetOrAddComponent<Painkillers>().opiateAmount += num90 * 420f;
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("opiate", 40f)
			}
		},
		["ketchup"] = new LiquidType
		{
			localeName = "ketchup",
			color = new Color32(byte.MaxValue, 43, 43, byte.MaxValue),
			valuePerLiter = 18f,
			onDrink = delegate(float ml, Body body)
			{
				float num89 = ml * 0.001f;
				body.Drink(num89 * 60f);
				body.Eat(80f * num89, 10f * num89, 0);
				body.sicknessAmount += 50f * num89;
				body.happiness -= 25f * num89;
				body.talker.EatMediocre();
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("condiment", 1f)
			}
		},
		["milk"] = new LiquidType
		{
			localeName = "milk",
			color = new Color32(byte.MaxValue, byte.MaxValue, byte.MaxValue, byte.MaxValue),
			valuePerLiter = 13f,
			injectionSickness = 0.4f,
			onDrink = delegate(float ml, Body body)
			{
				float num88 = ml * 0.001f;
				body.Drink(num88 * 90f);
				body.Eat(30f * num88, 4f * num88, 0);
				body.temperature -= num88 * 2.5f;
				body.happiness += 5f * num88;
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("water", 0.5f)
			}
		},
		["chloroform"] = new LiquidType
		{
			localeName = "chloroform",
			color = new Color32(186, 209, 167, byte.MaxValue),
			valuePerLiter = 12f,
			onDrink = delegate(float ml, Body body)
			{
				float num87 = ml * 0.01f;
				CoUtils.instance.DoTimedOp("chloroform", delegate
				{
					body.consciousness = Mathf.MoveTowards(body.consciousness, 0f, 8f);
				}, 180f * num87);
			},
			injectable = true,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num86 = ml * 0.01f;
				CoUtils.instance.DoTimedOp("chloroform", delegate
				{
					limb.body.consciousness = Mathf.MoveTowards(limb.body.consciousness, 0f, 8f);
				}, 180f * num86);
			},
			injectionSickness = 0f
		},
		["highgradestimulant"] = new LiquidType
		{
			localeName = "highgradestimulant",
			color = new Color32(byte.MaxValue, byte.MaxValue, byte.MaxValue, byte.MaxValue),
			valuePerLiter = 32f,
			onDrink = delegate(float ml, Body body)
			{
				float num85 = ml / 100f;
				CoUtils.instance.DoTimedOp("highgradestimulant", delegate
				{
					HighGradeStimulantStep(body.limbs[0]);
				}, num85 * 200f);
			},
			injectable = true,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num84 = ml / 100f;
				CoUtils.instance.DoTimedOp("highgradestimulant", delegate
				{
					HighGradeStimulantStep(limb);
				}, num84 * 240f);
			},
			injectionSickness = 0f
		},
		["midgradestimulant"] = new LiquidType
		{
			localeName = "midgradestimulant",
			color = new Color32(209, 209, 209, byte.MaxValue),
			valuePerLiter = 24f,
			onDrink = delegate(float ml, Body body)
			{
				float num83 = ml / 100f;
				body.happiness -= 2f * num83;
				body.sicknessAmount += 10f * num83;
				body.talker.EatBad();
			},
			injectable = true,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num81 = ml / 50f;
				CoUtils.instance.DoTimedOp("midgradestimulant", delegate
				{
					float num82 = CoUtils.instance.DurationOf("midgradestimulant");
					limb.body.stamina += 2f;
					limb.body.consciousness += 2f;
					limb.body.energy += 0.1f;
					limb.body.sicknessAmount += 0.1f;
					limb.body.internalBleeding += 0.06f;
					limb.body.adrenaline += 7f;
					if (Random.value < 0.1f)
					{
						limb.body.miscShakeIntensity += 1.5f;
					}
					if (limb.body.stimulantMultiplier < 0.25f)
					{
						limb.body.stimulantMultiplier += 0.035f;
					}
					if (num82 > 220f)
					{
						if (Random.value < 0.18f)
						{
							limb.body.miscShakeIntensity += 1.5f;
						}
						if (Random.value < 0.1f)
						{
							limb.body.stamina -= 35f;
						}
						if (Random.value < 0.06f)
						{
							limb.body.Ragdoll();
						}
						limb.body.internalBleeding += 0.15f;
						limb.body.brainHealth -= 0.05f;
						if (limb.body.limbs[1].pain < 60f)
						{
							limb.body.limbs[1].pain += 4f;
						}
						limb.body.overdoseIndex = 3;
					}
					if (CoUtils.instance.HighestDurationOf("midgradestimulant") > 59f)
					{
						if (num82 < 30f && Random.value < 0.1f)
						{
							limb.body.stamina -= 25f;
						}
						if (num82 <= 1f)
						{
							limb.body.energy -= 30f;
							limb.body.vomiter.Vomit();
						}
					}
				}, num81 * 180f);
			},
			injectionSickness = 0f
		},
		["lowgradestimulant"] = new LiquidType
		{
			localeName = "lowgradestimulant",
			color = new Color32(144, 144, 144, byte.MaxValue),
			valuePerLiter = 20f,
			onDrink = delegate(float ml, Body body)
			{
				float num80 = ml / 40f;
				CoUtils.instance.DoTimedOp("lowgradestimulant", delegate
				{
					LowGradeStimulantStep(body.limbs[1]);
				}, num80 * 100f);
				body.happiness -= 0.6f * num80;
				body.talker.EatMediocre();
			},
			injectable = true,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num79 = ml / 40f;
				CoUtils.instance.DoTimedOp("lowgradestimulant", delegate
				{
					LowGradeStimulantStep(limb);
				}, num79 * 130f);
			},
			injectionSickness = 0f
		},
		["applejuice"] = new LiquidType
		{
			localeName = "applejuice",
			color = new Color32(197, byte.MaxValue, 97, byte.MaxValue),
			valuePerLiter = 14f,
			injectionSickness = 0.4f,
			onDrink = delegate(float ml, Body body)
			{
				float num78 = ml * 0.001f;
				body.Drink(num78 * 90f);
				body.weightOffset += num78;
				body.temperature -= num78 * 3f;
				body.happiness += 10f * num78;
				body.talker.EatGood();
			}
		},
		["orangejuice"] = new LiquidType
		{
			localeName = "orangejuice",
			color = new Color32(byte.MaxValue, 137, 41, byte.MaxValue),
			valuePerLiter = 14f,
			injectionSickness = 0.4f,
			onDrink = delegate(float ml, Body body)
			{
				float num77 = ml / 100f;
				body.Drink(num77 * 9f);
				body.weightOffset += num77 * 0.07f;
				body.temperature -= num77 * 0.1f;
				body.happiness -= num77 * 1.5f;
				body.sicknessAmount -= 2.5f * num77;
				body.talker.EatBad();
			}
		},
		["lemonade"] = new LiquidType
		{
			localeName = "lemonade",
			color = new Color32(byte.MaxValue, 247, 97, byte.MaxValue),
			valuePerLiter = 14f,
			injectionSickness = 0.4f,
			onDrink = delegate(float ml, Body body)
			{
				float num76 = ml * 0.001f;
				body.Drink(num76 * 90f);
				body.weightOffset += num76 * 2f;
				body.temperature -= num76 * 3f;
				body.happiness += 12f * num76;
				body.talker.EatGood();
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("water", 0.5f)
			}
		},
		["urine"] = new LiquidType
		{
			localeName = "urine",
			color = new Color32(byte.MaxValue, 218, 84, byte.MaxValue),
			valuePerLiter = 2f,
			injectionSickness = 2f,
			onDrink = delegate(float ml, Body body)
			{
				float num75 = ml * 0.001f;
				body.Drink(num75 * 70f);
				body.temperature -= num75 * 3f;
				body.happiness -= 25f * num75;
				body.sicknessAmount += 75f * num75;
				body.talker.EatBad();
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("water", 0.1f)
			}
		},
		["icetea"] = new LiquidType
		{
			localeName = "icedtea",
			color = new Color32(250, 135, 52, byte.MaxValue),
			valuePerLiter = 12f,
			injectionSickness = 0.4f,
			onDrink = delegate(float ml, Body body)
			{
				float num74 = ml * 0.001f;
				body.Drink(num74 * 90f);
				body.weightOffset += num74 * 4f;
				body.temperature -= num74 * 3f;
				body.happiness += 14f * num74;
				body.sicknessAmount += 35f * num74;
				body.talker.EatGood();
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("water", 0.5f)
			}
		},
		["soup"] = new LiquidType
		{
			localeName = "soup",
			color = new Color32(125, 81, 0, byte.MaxValue),
			valuePerLiter = 20f,
			injectionSickness = 0.6f,
			onDrink = delegate(float ml, Body body)
			{
				float num73 = ml * 0.001f;
				body.Drink(num73 * 90f);
				body.Eat(100f * num73, 5f * num73, 1);
				body.happiness += 10f * num73;
			}
		},
		["chocolatemilk"] = new LiquidType
		{
			localeName = "chocolatemilk",
			color = new Color32(143, 92, 55, byte.MaxValue),
			valuePerLiter = 10f,
			injectionSickness = 1f,
			onDrink = delegate(float ml, Body body)
			{
				float num72 = ml * 0.001f;
				body.Drink(90f * num72);
				body.Eat(25f * num72, 3f * num72, 0);
				body.happiness += 10f * num72;
				body.talker.EatGood();
				body.temperature -= 2.5f * num72;
				body.sicknessAmount += 120f * num72;
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("water", 0.5f)
			}
		},
		["cereal"] = new LiquidType
		{
			localeName = "cereal",
			color = new Color32(byte.MaxValue, 219, 156, byte.MaxValue),
			valuePerLiter = 20f,
			injectionSickness = 0.9f,
			onDrink = delegate(float ml, Body body)
			{
				float num71 = ml * 0.001f;
				body.Drink(num71 * 75f);
				body.Eat(60f * num71, 4f * num71, 0);
				body.temperature -= num71 * 2.5f;
				body.happiness += 15f * num71;
				body.talker.EatGood();
			}
		},
		["coffee"] = new LiquidType
		{
			localeName = "coffee",
			color = new Color32(80, 50, 30, byte.MaxValue),
			valuePerLiter = 14f,
			injectionSickness = 0.7f,
			onDrink = delegate(float ml, Body body)
			{
				float num70 = ml * 0.001f;
				body.Drink(120f * num70);
				body.stamina += 250f * num70;
				body.energy += 150f * num70;
				body.sicknessAmount += 150f * num70;
				body.happiness += 25f * num70;
				body.weightOffset += num70;
				body.talker.EatGood();
				body.caffeinated += 3500f * num70;
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("water", 0.3f)
			}
		},
		["energydrink"] = new LiquidType
		{
			localeName = "energydrink",
			color = new Color32(187, 0, byte.MaxValue, byte.MaxValue),
			valuePerLiter = 20f,
			injectionSickness = 0.7f,
			onDrink = delegate(float ml, Body body)
			{
				float num69 = ml * 0.001f;
				body.Drink(90f * num69);
				body.stamina += 250f * num69;
				body.energy += 200f * num69;
				body.sicknessAmount += 200f * num69;
				body.happiness += 25f * num69;
				body.weightOffset += 4f * num69;
				body.talker.EatGood();
				body.caffeinated += 4000f * num69;
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("water", 0.3f)
			}
		},
		["sportsdrink"] = new LiquidType
		{
			localeName = "sportsdrink",
			color = new Color32(10, 59, byte.MaxValue, byte.MaxValue),
			valuePerLiter = 20f,
			injectionSickness = 0.4f,
			onDrink = delegate(float ml, Body body)
			{
				float num68 = ml / 100f;
				body.Drink(13f * num68);
				body.stamina += 25f * num68;
				body.energy += 10f * num68;
				body.sicknessAmount += 2f * num68;
				body.happiness += 0.5f * num68;
				body.weightOffset += 1f * num68;
				body.talker.EatGood();
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("water", 0.8f)
			}
		},
		["oliveoil"] = new LiquidType
		{
			localeName = "oliveoil",
			color = new Color32(129, 135, 7, 200),
			valuePerLiter = 14f,
			injectionSickness = 1f,
			onDrink = delegate(float ml, Body body)
			{
				float num67 = ml / 100f;
				body.Drink(3f * num67);
				body.Eat(8f * num67, 2f * num67, 0);
				body.dirtyness += 5f * num67;
				body.sicknessAmount += 12f * num67;
				body.happiness -= 1f * num67;
				body.talker.EatMediocre();
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("fat", 0.25f)
			}
		},
		["hotsauce"] = new LiquidType
		{
			localeName = "hotsauce",
			color = new Color32(byte.MaxValue, 0, 0, 200),
			valuePerLiter = 14f,
			injectionSickness = 1f,
			onDrink = delegate(float ml, Body body)
			{
				float num66 = ml / 100f;
				body.Drink(4f * num66);
				body.Eat(5f * num66, 2f * num66, 0);
				body.sicknessAmount += 3f * num66;
				body.limbs[0].pain += 12f * num66;
				CoUtils.instance.DoTimedOp("hotsauce", delegate
				{
					if (body.temperature < 41f)
					{
						body.temperature += 0.2f;
					}
				}, num66 * 25f);
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("condiment", 1f)
			}
		},
		["icecream"] = new LiquidType
		{
			localeName = "icecream",
			color = new Color32(237, byte.MaxValue, 189, byte.MaxValue),
			valuePerLiter = 26f,
			injectionSickness = 1f,
			onDrink = delegate(float ml, Body body)
			{
				float num65 = ml / 100f;
				body.Drink(6f * num65);
				body.Eat(6f * num65, 1.2f * num65, 0);
				body.sicknessAmount += 1.5f * num65;
				body.happiness += 1.5f * num65;
				CoUtils.instance.DoTimedOp("icecream", delegate
				{
					if (body.temperature > 28.5f)
					{
						body.temperature -= 0.2f;
					}
				}, num65 * 15f);
				body.talker.EatGood();
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("water", 0.5f)
			}
		},
		["yogurt"] = new LiquidType
		{
			localeName = "yogurt",
			color = new Color32(213, 235, 240, byte.MaxValue),
			valuePerLiter = 26f,
			injectionSickness = 1f,
			onDrink = delegate(float ml, Body body)
			{
				float num64 = ml / 100f;
				body.Drink(4f * num64);
				body.Eat(9f * num64, 0.4f * num64, 0);
				body.sicknessAmount += 1f * num64;
				body.happiness += 0.2f * num64;
				body.temperature -= 0.15f * num64;
			}
		},
		["mold"] = new LiquidType
		{
			localeName = "mold",
			color = new Color32(63, 79, 50, byte.MaxValue),
			valuePerLiter = 0f,
			injectionSickness = 3f,
			onDrink = delegate(float ml, Body body)
			{
				float num63 = ml / 100f;
				body.Eat(3f * num63, 0.4f * num63, 0);
				body.sicknessAmount += 30f * num63;
				body.happiness -= 4f * num63;
				if (ml > 25f)
				{
					body.vomiter.Vomit();
				}
			}
		},
		["powderedmilk"] = new LiquidType
		{
			localeName = "powderedmilk",
			color = new Color32(242, 242, 242, byte.MaxValue),
			valuePerLiter = 26f,
			injectionSickness = 1f,
			onDrink = delegate(float ml, Body body)
			{
				float num62 = ml / 30f;
				body.thirst -= 8f * num62;
				body.Eat(8f * num62, 0.4f * num62, 0);
				body.sicknessAmount += 4f * num62;
				body.happiness -= 0.5f * num62;
				body.talker.EatMediocre();
			}
		},
		["radwater"] = new LiquidType
		{
			localeName = "radwater",
			color = new Color32(121, 224, 221, byte.MaxValue),
			valuePerLiter = 10f,
			onDrink = delegate(float ml, Body body)
			{
				float num61 = ml / 100f;
				body.Drink(9f * num61);
				body.temperature -= 0.2f * num61;
				CoUtils.instance.DoTimedOp("radwater", delegate
				{
					body.radiationSickness += 0.35f;
				}, 45f * num61);
			},
			injectionSickness = 0f,
			injectable = true,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num60 = ml * 0.01f;
				CoUtils.instance.DoTimedOp("radwater", delegate
				{
					limb.body.radiationSickness += 0.35f;
				}, 65f * num60);
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("water", 0.8f)
			}
		},
		["mercury"] = new LiquidType
		{
			localeName = "mercury",
			color = new Color32(77, 77, 77, byte.MaxValue),
			valuePerLiter = 8f,
			injectionSickness = 10f,
			onDrink = delegate(float ml, Body body)
			{
				float num59 = ml / 100f;
				body.sicknessAmount += num59 * 25f;
				body.bloodViscosity -= num59 * 20f;
				body.happiness -= num59 * 4f;
				CoUtils.instance.DoTimedOp("mercury", delegate
				{
					body.brainHealth -= 0.05f;
				}, 200f * num59);
				body.talker.EatBad();
			}
		},
		["soda"] = new LiquidType
		{
			localeName = "soda",
			color = new Color32(112, 94, 73, byte.MaxValue),
			valuePerLiter = 16f,
			injectionSickness = 0.6f,
			onDrink = delegate(float ml, Body body)
			{
				float num58 = ml * 0.001f;
				body.Drink(90f * num58);
				body.temperature -= num58 * 3f;
				body.stamina += 40f * num58;
				body.energy += 40f * num58;
				body.sicknessAmount += 50f * num58;
				body.happiness += 15f * num58;
				body.weightOffset += 4f * num58;
				body.talker.EatGood();
				body.caffeinated += 800f * num58;
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("water", 0.5f)
			}
		},
		["alcohol"] = new LiquidType
		{
			localeName = "alcohol",
			color = new Color32(118, 230, 103, byte.MaxValue),
			valuePerLiter = 12f,
			injectionSickness = 0.75f,
			onDrink = delegate(float ml, Body body)
			{
				float num57 = ml * 0.001f;
				body.Drink(num57 * 75f);
				body.temperature -= num57 * 2.5f;
				body.sicknessAmount += 70f * num57;
			},
			healthUsable = true,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num56 = ml * 0.01f;
				limb.pain += 10f * num56;
				limb.SetDisinfect(350f * Mathf.Clamp01(num56));
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("disinfectant", 0.4f),
				new CraftingQuality("water", 0.7f)
			}
		},
		["bleach"] = new LiquidType
		{
			localeName = "bleach",
			color = new Color32(byte.MaxValue, byte.MaxValue, byte.MaxValue, byte.MaxValue),
			valuePerLiter = 6f,
			injectionSickness = 5f,
			onDrink = delegate(float ml, Body body)
			{
				float num55 = ml * 0.01f;
				body.Drink(num55 * 7f);
				body.talker.EatBad();
				body.happiness -= num55 * 5f;
				CoUtils.instance.DoTimedOp("bleach", delegate
				{
					body.thirst -= 0.2f;
					body.limbs[0].skinHealth -= 0.1f;
					body.limbs[1].muscleHealth -= 0.225f;
					if (body.limbs[1].pain < 50f)
					{
						body.limbs[1].pain += 1.5f;
					}
					body.sicknessAmount += 0.3f;
				}, 300f * num55);
			},
			healthUsable = true,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num54 = ml * 0.01f;
				limb.pain += 25f * num54;
				limb.muscleHealth -= 15f * num54;
				limb.skinHealAmount -= 20f * num54;
				limb.infectionAmount -= 5f * num54;
				limb.SetDisinfect(400f * Mathf.Clamp01(num54));
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("disinfectant", 0.8f)
			}
		},
		["reliefcream"] = new LiquidType
		{
			localeName = "reliefcream",
			color = new Color32(189, 91, 201, byte.MaxValue),
			valuePerLiter = 120f,
			injectionSickness = 0.75f,
			onDrink = delegate(float ml, Body body)
			{
				float num53 = ml * 0.001f;
				body.sicknessAmount += num53 * 100f;
				if (Random.value < ml / 80f)
				{
					body.vomiter.Vomit();
				}
			},
			healthUsable = true,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num52 = ml * 0.1f;
				limb.skinHealAmount += num52 * 3f;
				CoUtils.instance.DoTimedOp("reliefcream" + limb.name, delegate
				{
					limb.pain = Mathf.Lerp(limb.pain, limb.pain * 0.1f, 0.15f);
				}, 15f * num52);
				limb.SetDisinfect(300f * Mathf.Clamp01(num52));
				Sound.Play("cream", limb.body.transform.position);
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("disinfectant", 1f)
			}
		},
		["localanesthetic"] = new LiquidType
		{
			localeName = "localanesthetic",
			color = new Color32(206, 186, byte.MaxValue, 170),
			valuePerLiter = 120f,
			injectionSickness = 0f,
			injectable = true,
			onDrink = delegate(float ml, Body body)
			{
				float num51 = ml * 0.001f;
				body.sicknessAmount += num51 * 100f;
				if (Random.value < ml / 80f)
				{
					body.vomiter.Vomit();
				}
			},
			healthUsable = true,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num50 = ml * 0.1f;
				CoUtils.instance.DoTimedOp("localanesthetic" + limb.name, delegate
				{
					limb.pain = 0f;
					limb.forceMult = ((CoUtils.instance.DurationOf("localanesthetic" + limb.name) > 2f) ? 0f : 1f);
				}, 60f * num50);
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("disinfectant", 1f)
			}
		},
		["woundglue"] = new LiquidType
		{
			localeName = "woundglue",
			color = new Color32(201, 201, 201, byte.MaxValue),
			valuePerLiter = 150f,
			injectionSickness = 0.75f,
			onDrink = delegate(float ml, Body body)
			{
				float num49 = ml * 0.001f;
				body.sicknessAmount += num49 * 100f;
				if (Random.value < ml / 80f)
				{
					body.vomiter.Vomit();
				}
				body.talker.EatBad();
			},
			healthUsable = true,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num48 = ml / 20f;
				Sound.Play("cream", limb.body.transform.position);
				limb.skinHealAmount += num48 * 10f;
				limb.muscleHealth += num48 * 5f;
				limb.bandageSlowAmount += num48 * 30f;
				limb.infectionAmount -= num48 * 5f;
				limb.SetDisinfect(300f * Mathf.Clamp01(num48));
				limb.pain *= 0.9f * Mathf.Clamp01(num48);
				limb.body.bloodViscosity += 15f * Mathf.Clamp01(num48);
				limb.body.sicknessAmount += 2.5f * num48;
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("disinfectant", 0.8f)
			}
		},
		["braingrow"] = new LiquidType
		{
			localeName = "braingrow",
			color = new Color32(192, 83, 94, byte.MaxValue),
			valuePerLiter = 500f,
			onDrink = delegate(float ml, Body body)
			{
				float twentyML = ml * 0.05f;
				CoUtils.instance.DoTimedOp("braingrow", delegate
				{
					if (body.alive)
					{
						body.brainHealth += 0.1f * twentyML;
						body.strokeAmount -= 1.5f;
					}
				}, 100f);
				body.sicknessAmount += twentyML * 20f;
				body.talker.EatBad();
				Sound.Play("pills", body.transform.position);
				if (body.brainGrowSickness > 0f || ml > 40f)
				{
					body.shock = twentyML * 10f;
					body.Ragdoll();
					if (!body.GetComponent<MindwipeScript>())
					{
						body.gameObject.AddComponent<MindwipeScript>();
					}
				}
				body.brainGrowSickness = twentyML * 60f * 20f;
				if (Random.Range(0f, 1f) < twentyML * 0.5f)
				{
					body.vomiter.Vomit();
				}
			}
		},
		["mindwipe"] = new LiquidType
		{
			localeName = "mindwipe",
			color = new Color32(33, 72, 94, byte.MaxValue),
			valuePerLiter = 1333f,
			onDrink = delegate(float ml, Body body)
			{
				_ = ml / 30f;
				if (!body.GetComponent<MindwipeScript>())
				{
					body.AddComponent<MindwipeScript>();
				}
			}
		},
		["antidepressants"] = new LiquidType
		{
			localeName = "antidepressants",
			color = new Color32(100, 161, 133, 146),
			valuePerLiter = 120f,
			onDrink = delegate(float ml, Body body)
			{
				float num47 = ml * 0.05f;
				body.GetOrAddComponent<Antidepressants>().TakeDose(num47 * 100f);
				body.happiness += 1f * num47;
				Sound.Play("pills", body.transform.position);
			}
		},
		["antibiotics"] = new LiquidType
		{
			localeName = "antibiotics",
			color = new Color32(158, 93, 236, byte.MaxValue),
			valuePerLiter = 180f,
			injectionSickness = 0.5f,
			onDrink = delegate(float ml, Body body)
			{
				float num46 = ml * 0.1f;
				body.happiness -= 0.5f * num46;
				body.septicShock -= 2.5f * num46;
				body.antibioticImmunityTime += 250f * num46;
				Sound.Play("pills", body.transform.position);
			}
		},
		["antivenom"] = new LiquidType
		{
			localeName = "antivenom",
			color = new Color32(77, byte.MaxValue, 112, byte.MaxValue),
			valuePerLiter = 130f,
			injectable = true,
			injectionSickness = 0f,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num45 = ml * 0.02f;
				limb.body.venomTotal -= num45 * 60f;
			},
			onDrink = delegate(float ml, Body body)
			{
				float num44 = ml * 0.02f;
				body.sicknessAmount += 12f * num44;
			}
		},
		["antiserum"] = new LiquidType
		{
			localeName = "antiserum",
			color = new Color32(117, 62, 93, 201),
			valuePerLiter = 160f,
			injectable = true,
			injectionSickness = 0f,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num43 = ml * 0.02f;
				limb.body.septicShock -= 10f * num43;
				limb.body.bloodVolume += 3f * num43;
				limb.body.antibioticImmunityTime += 300f * num43;
				limb.SetDisinfect(180f * Mathf.Clamp01(num43));
				Limb[] connectedLimbs = limb.connectedLimbs;
				for (int l = 0; l < connectedLimbs.Length; l++)
				{
					connectedLimbs[l].SetDisinfect(150f * Mathf.Clamp01(num43));
				}
			},
			onDrink = delegate(float ml, Body body)
			{
				float num42 = ml * 0.02f;
				body.antibioticImmunityTime += 50f * num42;
				body.sicknessAmount += 15f * num42;
			}
		},
		["keratinbooster"] = new LiquidType
		{
			localeName = "keratinbooster",
			color = new Color32(byte.MaxValue, 209, 84, 201),
			valuePerLiter = 150f,
			injectable = true,
			injectionSickness = 0f,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num41 = ml * 0.02f;
				if (limb.body.clawRegrowTime > 3600f)
				{
					limb.body.sicknessAmount += num41 * 10f;
					limb.body.clawRegrowTime += 1400f * num41 * 0.1f;
				}
				else
				{
					limb.body.clawRegrowTime += 1400f * num41;
				}
			},
			onDrink = delegate(float ml, Body body)
			{
				float num40 = ml * 0.02f;
				if (body.clawRegrowTime > 3600f)
				{
					body.sicknessAmount += num40 * 10f;
					body.clawRegrowTime += 1200f * num40 * 0.1f;
				}
				else
				{
					body.clawRegrowTime += 1200f * num40;
				}
			}
		},
		["antirad"] = new LiquidType
		{
			localeName = "antirad",
			color = new Color32(251, 193, 6, byte.MaxValue),
			valuePerLiter = 120f,
			onDrink = delegate(float ml, Body body)
			{
				float num39 = ml / 20f;
				CoUtils.instance.DoTimedOp("antirad", delegate
				{
					body.radiationSickness -= 0.2f;
					if (CoUtils.instance.DurationOf("antirad") > 180f)
					{
						body.sicknessAmount += 0.6f;
						body.limbs[1].pain += 1.5f;
						body.overdoseIndex = 3;
					}
				}, 90f * num39);
				Sound.Play("pills", body.transform.position);
			}
		},
		["sleepingpills"] = new LiquidType
		{
			localeName = "sleepingpills",
			color = new Color32(140, 168, 147, byte.MaxValue),
			valuePerLiter = 320f,
			onDrink = delegate(float ml, Body body)
			{
				float num38 = ml * 0.2f;
				body.GetOrAddComponent<SleepingPills>().amount += 300f * num38;
				Sound.Play("pills", body.transform.position);
			}
		},
		["procoagulant"] = new LiquidType
		{
			localeName = "procoagulant",
			color = new Color32(189, 86, 96, byte.MaxValue),
			valuePerLiter = 250f,
			injectable = true,
			injectionSickness = 0f,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num37 = ml / 33.34f;
				CoUtils.instance.DoTimedOp("procoagulant", delegate
				{
					limb.body.internalBleeding *= 0.95f;
					limb.body.bloodViscosity += 1.75f;
					limb.body.strokeAmount -= 10f;
					Limb[] limbs3 = limb.body.limbs;
					for (int k = 0; k < limbs3.Length; k++)
					{
						limbs3[k].bleedAmount *= 0.96f;
					}
				}, 20f * num37);
			},
			onDrink = delegate(float ml, Body body)
			{
				float num36 = ml / 33.34f;
				CoUtils.instance.DoTimedOp("procoagulant", delegate
				{
					body.internalBleeding *= 0.95f;
					body.bloodViscosity += 1.75f;
					body.strokeAmount -= 10f;
					Limb[] limbs2 = body.limbs;
					for (int j = 0; j < limbs2.Length; j++)
					{
						limbs2[j].bleedAmount *= 0.96f;
					}
				}, 12f * num36);
				body.happiness -= 2f * num36;
			}
		},
		["epinephrine"] = new LiquidType
		{
			localeName = "epinephrine",
			color = new Color32(161, byte.MaxValue, 233, byte.MaxValue),
			valuePerLiter = 80f,
			injectable = true,
			injectionSickness = 0f,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num35 = ml / 20f;
				CoUtils.instance.DoTimedOp("epinephrine", delegate
				{
					limb.body.adrenaline = 100f;
					if (limb.body.alive && limb.body.inCardiacArrest && Random.value < 0.05f)
					{
						limb.body.heartRate = 200f;
						limb.body.fibrillationProgress = 50f;
						SteamManager.TryUnlockAchievement("DEADMANWALKING");
					}
					if (CoUtils.instance.DurationOf("epinephrine") > 240f)
					{
						limb.body.TryStartFibrillation(forced: true);
					}
				}, 120f * num35);
			},
			onDrink = delegate(float ml, Body body)
			{
				float num34 = ml / 20f;
				CoUtils.instance.DoTimedOp("epinephrine", delegate
				{
					body.adrenaline = 100f;
					if (body.alive && body.inCardiacArrest && Random.value < 0.05f)
					{
						body.heartRate = 200f;
						body.fibrillationProgress = 50f;
						SteamManager.TryUnlockAchievement("DEADMANWALKING");
					}
					if (CoUtils.instance.DurationOf("epinephrine") > 240f)
					{
						body.TryStartFibrillation(forced: true);
					}
				}, 20f * num34);
			}
		},
		["oxyline"] = new LiquidType
		{
			localeName = "oxyline",
			color = new Color32(77, byte.MaxValue, 222, byte.MaxValue),
			valuePerLiter = 80f,
			injectable = true,
			injectionSickness = 0f,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num33 = ml / 30f;
				CoUtils.instance.DoTimedOp("oxyline", delegate
				{
					limb.body.respiratoryRate += 2.5f;
					limb.body.bloodOxygen += 1.666f;
					limb.body.stamina += 2.5f;
					limb.body.fibrillationProgress -= 1.2f;
					limb.body.bloodVolume += 0.1f;
				}, 60f * num33);
			},
			onDrink = delegate(float ml, Body body)
			{
				float num32 = ml / 30f;
				CoUtils.instance.DoTimedOp("oxylinedrink", delegate
				{
					body.limbs[1].pain += 8f;
					body.limbs[1].muscleHealth -= 2.5f;
					body.shock += 28f;
					if (!body.standing)
					{
						Limb[] limbs = body.limbs;
						for (int i = 0; i < limbs.Length; i++)
						{
							limbs[i].rb.velocity += Random.insideUnitCircle * 3.5f;
						}
					}
				}, 10f * num32);
			}
		},
		["sodiumnitroprusside"] = new LiquidType
		{
			localeName = "sodiumnitroprusside",
			color = new Color32(207, 88, 41, byte.MaxValue),
			valuePerLiter = 150f,
			injectable = true,
			injectionSickness = 0f,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num31 = ml / 20f;
				limb.body.bloodPressureChangeFromMedicine += num31 * 120f;
			},
			onDrink = delegate(float ml, Body body)
			{
				body.sicknessAmount += ml * 0.05f;
			}
		},
		["vasopressin"] = new LiquidType
		{
			localeName = "vasopressin",
			color = new Color32(byte.MaxValue, byte.MaxValue, byte.MaxValue, 160),
			valuePerLiter = 150f,
			injectable = true,
			injectionSickness = 0f,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num30 = ml / 20f;
				limb.body.bloodPressureChangeFromMedicine -= num30 * 120f;
			},
			onDrink = delegate(float ml, Body body)
			{
				float num29 = ml / 20f;
				body.bloodPressureChangeFromMedicine -= num29 * 10f;
			}
		},
		["amiodarone"] = new LiquidType
		{
			localeName = "amiodarone",
			color = new Color32(byte.MaxValue, 220, 212, 160),
			valuePerLiter = 185f,
			injectable = true,
			injectionSickness = 0f,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num28 = ml / 20f;
				CoUtils.instance.DoTimedOp("amiodarone", delegate
				{
					if (limb.body.fibrillationProgress > 0f)
					{
						limb.body.fibrillationProgress = Mathf.MoveTowards(limb.body.fibrillationProgress, 0f, 2f);
					}
					limb.body.limbs[0].muscleHealth -= 0.25f;
					limb.body.limbs[1].muscleHealth -= 0.25f;
					limb.body.limbs[2].muscleHealth -= 0.25f;
				}, 60f * num28);
			},
			onDrink = delegate(float ml, Body body)
			{
				float num27 = ml / 20f;
				body.sicknessAmount += num27 * 2f;
			}
		},
		["streptokinase"] = new LiquidType
		{
			localeName = "streptokinase",
			color = new Color32(66, 126, 130, byte.MaxValue),
			valuePerLiter = 150f,
			injectable = true,
			injectionSickness = 0f,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num26 = ml / 33.334f;
				limb.body.bloodViscosity -= 50f * num26;
				limb.body.sicknessAmount += 5f * num26;
				Sound.Play("syringe", limb.body.transform.position);
			},
			onDrink = delegate(float ml, Body body)
			{
				float num25 = ml / 33.334f;
				body.bloodViscosity -= 25f * num25;
				body.sicknessAmount += 10f * num25;
				Sound.Play("drink", body.transform.position);
			}
		},
		["saline"] = new LiquidType
		{
			localeName = "saline",
			color = new Color32(196, 196, 196, byte.MaxValue),
			valuePerLiter = 20f,
			injectable = true,
			injectionSickness = 0f,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num24 = ml / 750f;
				limb.body.bloodVolume += 40f * num24;
				limb.body.bloodViscosity -= 50f * num24;
				limb.body.thirst += 70f * num24;
			},
			onDrink = delegate(float ml, Body body)
			{
				float num23 = ml / 750f;
				body.Drink(70f * num23);
				body.sicknessAmount += 32f * num23;
				body.happiness -= 4f * num23;
				body.talker.EatMediocre();
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("water", 1f)
			}
		},
		["ringersolution"] = new LiquidType
		{
			localeName = "ringersolution",
			color = new Color(0.929f, 0.929f, 0.929f),
			valuePerLiter = 24f,
			injectable = true,
			injectionSickness = 0f,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num22 = ml / 700f;
				limb.body.bloodVolume += 35f * num22;
				limb.body.bloodViscosity -= 40f * num22;
				limb.body.thirst += 60f * num22;
			},
			onDrink = delegate(float ml, Body body)
			{
				float num21 = ml / 700f;
				body.Drink(60f * num21);
				body.sicknessAmount += 24f * num21;
				body.happiness -= 4f * num21;
				body.talker.EatMediocre();
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("water", 0.8f)
			}
		},
		["blood"] = new LiquidType
		{
			localeName = "blood",
			color = new Color32(byte.MaxValue, 201, 0, byte.MaxValue),
			valuePerLiter = 20f,
			injectable = true,
			injectionSickness = 0f,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num20 = ml / 750f;
				limb.body.bloodVolume += 30f * num20;
			},
			onDrink = delegate(float ml, Body body)
			{
				float num19 = ml / 750f;
				body.Drink(20f * num19);
				body.sicknessAmount += 60f * num19;
				body.happiness -= 7f * num19;
				body.talker.EatBad();
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("blood", 1f)
			}
		},
		["redblood"] = new LiquidType
		{
			localeName = "redblood",
			color = new Color32(199, 10, 10, byte.MaxValue),
			valuePerLiter = 18f,
			injectable = true,
			injectionSickness = 0f,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num18 = ml / 750f;
				limb.body.bloodVolume += 30f * num18;
				limb.body.sicknessAmount += 50f * num18;
				limb.body.septicShock += 40f * num18;
				limb.muscleHealth -= 30f * num18;
			},
			onDrink = delegate(float ml, Body body)
			{
				float num17 = ml / 750f;
				body.Drink(20f * num17);
				body.sicknessAmount += 70f * num17;
				body.happiness -= 7f * num17;
				body.talker.EatBad();
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("blood", 1.2f)
			}
		},
		["alienblood"] = new LiquidType
		{
			localeName = "alienblood",
			color = new Color32(byte.MaxValue, 235, 18, byte.MaxValue),
			valuePerLiter = 20f,
			injectable = true,
			injectionSickness = 0f,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num16 = ml / 750f;
				limb.body.bloodVolume += 26f * num16;
				limb.body.septicShock += 10f * num16;
				limb.body.sicknessAmount += 20f * num16;
			},
			onDrink = delegate(float ml, Body body)
			{
				float num15 = ml / 750f;
				body.Drink(20f * num15);
				body.sicknessAmount += 60f * num15;
				body.happiness -= 7f * num15;
				body.talker.EatBad();
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("blood", 0.8f)
			}
		},
		["disinfectant"] = new LiquidType
		{
			localeName = "disinfectant",
			color = new Color32(200, byte.MaxValue, byte.MaxValue, byte.MaxValue),
			valuePerLiter = 55f,
			healthUsable = true,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num14 = ml / 10f;
				limb.pain += 10f * Mathf.Clamp01(num14);
				limb.SetDisinfect(Mathf.Min(240f * num14, 240f));
			},
			onDrink = delegate(float ml, Body body)
			{
				float num13 = ml / 100f;
				body.Drink(4f * num13);
				body.sicknessAmount += 15f * num13;
				body.limbs[0].SetDisinfect(Mathf.Clamp01(num13) * 240f);
				body.talker.EatBad();
			},
			injectionSickness = 1.25f,
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("disinfectant", 1.5f)
			}
		},
		["groundwater"] = new LiquidType
		{
			localeName = "groundwater",
			color = new Color32(89, 138, 212, byte.MaxValue),
			valuePerLiter = 4f,
			onDrink = delegate(float ml, Body body)
			{
				bool flag3 = body.HoldingItem(body.handSlot) && body.GetItem(body.handSlot).id == "filterstraw";
				float num12 = ml * 0.001f;
				body.Drink(num12 * 80f);
				body.temperature -= num12 * 2.5f;
				if (Random.value > 0.5f && !flag3)
				{
					body.sicknessAmount += Random.Range(7f, 15f);
				}
				if (!flag3)
				{
					body.talker.EatMediocre();
					body.happiness -= 2.5f * num12;
				}
			},
			injectionSickness = 0.15f,
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("water", 0.4f)
			}
		},
		["lumalgae"] = new LiquidType
		{
			localeName = "lumalgae",
			color = new Color32(33, 153, 0, byte.MaxValue),
			valuePerLiter = 2f,
			injectionSickness = 1.6f,
			onDrink = delegate(float ml, Body body)
			{
				bool flag2 = body.HoldingItem(body.handSlot) && body.GetItem(body.handSlot).id == "filterstraw";
				float num11 = ml * 0.001f;
				body.Drink(num11 * 65f);
				body.Eat(num11 * 20f, num11, 2);
				body.temperature -= num11 * 2.5f;
				body.talker.EatBad();
				body.happiness -= 10f * num11;
				if (Random.value > 0.35f)
				{
					body.sicknessAmount += Random.Range(num11 * 60f, num11 * 85f) * (flag2 ? 0.3f : 1f);
				}
				if (Random.value < 0.1f && !flag2)
				{
					body.vomiter.Vomit();
				}
			}
		},
		["redsludge"] = new LiquidType
		{
			localeName = "redsludge",
			color = new Color32(201, 46, 28, byte.MaxValue),
			valuePerLiter = 0f,
			injectionSickness = 3f,
			onDrink = delegate(float ml, Body body)
			{
				bool flag = body.HoldingItem(body.handSlot) && body.GetItem(body.handSlot).id == "filterstraw";
				float num10 = ml * 0.001f;
				body.Drink(num10 * 30f);
				body.Eat(num10 * 30f, num10 * 10f, 1);
				body.talker.EatBad();
				body.happiness -= 50f * num10;
				body.sicknessAmount += num10 * 100f;
				if (Random.value < 0.5f && !flag)
				{
					body.vomiter.Vomit();
				}
			}
		},
		["oil"] = new LiquidType
		{
			localeName = "oil",
			color = new Color32(71, 50, 21, byte.MaxValue),
			valuePerLiter = 1f,
			injectionSickness = 5f,
			onDrink = delegate(float ml, Body body)
			{
				float num9 = ml * 0.001f;
				body.Drink(num9 * 10f);
				body.Eat(num9 * 20f, 30f * num9, 0);
				body.talker.EatBad();
				body.happiness -= 3f;
				body.sicknessAmount += num9 * 300f;
			}
		},
		["sap"] = new LiquidType
		{
			localeName = "sap",
			color = new Color32(247, 189, 52, byte.MaxValue),
			valuePerLiter = 15f,
			injectionSickness = 2f,
			onDrink = delegate(float ml, Body body)
			{
				float num8 = ml * 0.001f;
				body.Drink(40f * num8);
				body.Eat(45f * num8, 5f * num8, 0);
				body.talker.EatGood();
				body.happiness += 5f * num8;
				body.sicknessAmount += Random.Range(8f, 9f) * num8;
			}
		},
		["dirtywater"] = new LiquidType
		{
			localeName = "dirtywater",
			color = new Color32(153, 126, 67, byte.MaxValue),
			valuePerLiter = 0f,
			injectionSickness = 2f,
			onDrink = delegate(float ml, Body body)
			{
				float num6 = ml * 0.001f;
				bool num7 = body.HoldingItem(body.handSlot) && body.GetItem(body.handSlot).id == "filterstraw";
				body.Drink(60f * num6);
				body.temperature -= num6 * 2.5f;
				if (!num7)
				{
					body.sicknessAmount += Random.Range(60f, 80f) * num6;
					body.talker.EatMediocre();
					body.happiness -= 1f;
				}
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("water", 0.2f)
			}
		},
		["fat"] = new LiquidType
		{
			localeName = "fat",
			color = new Color32(209, 190, 63, byte.MaxValue),
			valuePerLiter = 14f,
			injectionSickness = 2f,
			onDrink = delegate(float ml, Body body)
			{
				float num5 = ml / 100f;
				body.Drink(num5 * 4f);
				body.Eat(num5 * 5f, num5 * 0.8f, 0);
				body.happiness -= num5 * 0.5f;
				body.sicknessAmount += num5 * 4f;
				body.talker.EatMediocre();
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("fat", 1f)
			}
		},
		["soap"] = new LiquidType
		{
			localeName = "soap",
			color = new Color32(161, byte.MaxValue, 186, byte.MaxValue),
			valuePerLiter = 14f,
			injectionSickness = 1.6f,
			onDrink = delegate(float ml, Body body)
			{
				float num4 = ml / 100f;
				body.Drink(num4 * 4f);
				body.sicknessAmount += num4 * 20f;
				body.happiness -= 2f * num4;
				body.talker.EatBad();
			},
			healthUsable = true,
			onHealthUse = delegate(float ml, Limb limb)
			{
				float num3 = ml / 100f;
				limb.SetDisinfect(Mathf.Clamp01(num3) * 30f);
				limb.body.dirtyness -= num3 * 25f;
			},
			qualities = new List<CraftingQuality>
			{
				new CraftingQuality("disinfectant", 0.05f)
			}
		},
		["producejuice"] = new LiquidType
		{
			localeName = "producejuice",
			color = new Color32(byte.MaxValue, 254, 181, byte.MaxValue),
			valuePerLiter = 14f,
			injectionSickness = 0.9f,
			onDrink = delegate(float ml, Body body)
			{
				float num2 = ml * 0.001f;
				body.Drink(num2 * 85f);
				body.temperature -= num2 * 3f;
				body.happiness += 0.25f * num2;
				body.Eat(num2 * 20f, num2 * 2f, 0);
			}
		},
		["refinedjuice"] = new LiquidType
		{
			localeName = "refinedjuice",
			color = new Color32(byte.MaxValue, 225, 115, byte.MaxValue),
			valuePerLiter = 18f,
			injectionSickness = 0.7f,
			onDrink = delegate(float ml, Body body)
			{
				float num = ml * 0.001f;
				body.Drink(num * 95f);
				body.temperature -= num * 2f;
				body.happiness += 2f * num;
				body.Eat(num * 25f, num * 2f, 0);
				body.talker.EatGood();
			}
		}
	};

	private static void HighGradeStimulantStep(Limb limb)
	{
		float num = CoUtils.instance.DurationOf("highgradestimulant");
		limb.body.stamina += 3f;
		limb.body.consciousness += 3.5f;
		limb.body.adrenaline += 25f;
		if (Random.value < 0.1f)
		{
			limb.body.miscShakeIntensity += 3f;
		}
		if (limb.body.stimulantMultiplier < 0.32f)
		{
			limb.body.stimulantMultiplier += 0.05f;
		}
		if (num > 320f)
		{
			if (Random.value < 0.18f)
			{
				limb.body.miscShakeIntensity += 3f;
			}
			if (Random.value < 0.06f)
			{
				limb.body.Ragdoll();
			}
			if (Random.value < 0.05f)
			{
				limb.body.consciousness -= 50f;
			}
			if (Random.value < 0.05f)
			{
				limb.body.temperature -= 1f;
			}
			if (Random.value < 0.03f)
			{
				limb.body.StartCoroutine("BrainControlReverse");
			}
			if (limb.body.stimulantMultiplier > -0.5f)
			{
				limb.body.stimulantMultiplier -= 0.1f;
			}
			limb.body.overdoseIndex = 3;
		}
		if (CoUtils.instance.HighestDurationOf("highgradestimulant") > 80f && num <= 1f)
		{
			limb.body.energy -= 10f;
			if (CoUtils.instance.HighestDurationOf("highgradestimulant") > 320f)
			{
				limb.body.energy -= 30f;
				limb.body.vomiter.Vomit();
			}
		}
	}

	private static void LowGradeStimulantStep(Limb limb)
	{
		float num = CoUtils.instance.DurationOf("lowgradestimulant");
		limb.body.stamina += 1.5f;
		limb.body.consciousness += 1f;
		limb.body.energy += 0.025f;
		limb.body.sicknessAmount += 0.18f;
		limb.body.adrenaline += 20f;
		limb.body.temperature += 0.03f;
		if (Random.value < 0.2f)
		{
			limb.body.miscShakeIntensity += 1.5f;
		}
		if (limb.body.stimulantMultiplier < 0.175f)
		{
			limb.body.stimulantMultiplier += 0.035f;
		}
		if (num > 160f)
		{
			if (Random.value < 0.2f)
			{
				limb.body.miscShakeIntensity += 1.5f;
			}
			if (Random.value < 0.1f)
			{
				limb.body.stamina -= 25f;
			}
			if (Random.value < 0.04f)
			{
				limb.body.energy -= 10f;
			}
			if (Random.value < 0.075f)
			{
				limb.body.bloodOxygen -= 3f;
			}
			if (Random.value < 0.1f)
			{
				limb.body.Ragdoll();
			}
			if (Random.value < 0.06f)
			{
				limb.body.consciousness = 0f;
			}
			if (Random.value < 0.035f)
			{
				limb.body.vomiter.Vomit();
			}
			if (Random.value < 0.02f)
			{
				limb.body.adrenaline = 0f;
			}
			if (Random.value < 0.03f)
			{
				limb.body.StartCoroutine("BrainControlReverse");
			}
			limb.body.temperature += 0.04f;
			limb.body.brainHealth -= 0.08f;
			if (limb.body.limbs[1].pain < 60f)
			{
				limb.body.limbs[1].pain += 4f;
			}
			if (limb.body.limbs[0].pain < 60f)
			{
				limb.body.limbs[0].pain += 4f;
			}
			limb.body.overdoseIndex = 3;
		}
		if (CoUtils.instance.HighestDurationOf("lowgradestimulant") > 50f)
		{
			if (num < 25f && limb.body.consciousness > num * 4f)
			{
				limb.body.consciousness = num * 4f;
			}
			if (num <= 1f)
			{
				limb.body.energy -= 50f;
				limb.body.consciousness = 0f;
				limb.body.vomiter.Vomit();
			}
		}
	}

	public static bool LiquidExists(string id)
	{
		return Registry.ContainsKey(id);
	}
}
