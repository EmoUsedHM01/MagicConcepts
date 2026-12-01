// crafts that give the regular item now, the essence makes them named
local repoint = {
	KrakenShield = "scripts/items/shields/special/craftable_kraken_shield",
	LindwurmShield = "scripts/items/shields/special/craftable_lindwurm_shield",
	SchratShield = "scripts/items/shields/special/craftable_schrat_shield",
	LegendGreenwoodSchratShield = "scripts/items/shields/special/legend_greenwood_schrat_shield",
	LegendLindwurmHelmet = "scripts/items/legend_helmets/helm/legend_helmet_lindwurm_helmet",
	LegendLindwurmScaleArmor = "scripts/items/legend_armor/plate/legend_armor_lindwurm_scale",
	LegendMountainArmor = "scripts/items/legend_armor/plate/legend_armor_mountain",
	LegendSkinArmor = "scripts/items/legend_armor/plate/legend_armor_skin",
	LegendHornPlate = "scripts/items/legend_armor/plate/legend_armor_horn_plate"
};

foreach (def in ::Legends.Blueprints.BlueprintDefObjects)
{
	if (def.Const in repoint)
		def.ItemScript = repoint[def.Const];
}
