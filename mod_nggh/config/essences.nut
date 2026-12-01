// The essence system lives in Legends now. Named beast gear made by Magic Concept before that is kept for old saves,
// and an essence turns such a piece into the Legends named version: [old item id, Legends named item id]
local old = [
	["accessory.named_alp_trophy", "accessory.legend_named_alp_trophy"],
	["accessory.named_basilisk_trophy", "accessory.legend_named_basilisk_trophy"],
	["accessory.nggh_named_demonalp_trophy", "accessory.legend_named_demonalp_trophy"],
	["accessory.named_ghoul_trophy", "accessory.legend_named_ghoul_trophy"],
	["legend_named_armor_upgrade.legend_basilisk_cloak", "legend_armor.body.legend_named_basilisk_cloak"],
	["legend_named_armor_upgrade.bone_platings", "legend_armor_upgrade.body.legend_named_bone_platings"],
	["legend_named_armor_upgrade.direwolf_pelt", "legend_armor.body.legend_named_direwolf_pelt_cloak"],
	["legend_named_armor_upgrade.horn_plate", "legend_armor_upgrade.body.legend_named_horn_plate"],
	["legend_named_armor_upgrade.hyena_fur", "legend_armor.body.legend_named_hyena_fur_cloak"],
	["legend_named_armor_upgrade.nggh_kraken_pauldrons", "legend_armor_upgrade.body.legend_named_pauldrons_kraken"],
	["legend_named_armor_upgrade.light_padding_replacement", "legend_armor_upgrade.body.legend_named_light_padding_replacement"],
	["legend_named_armor_upgrade.lindwurm_scales", "legend_armor.body.legend_named_lindwurm_scales_cloak"],
	["legend_named_armor_upgrade.serpent_skin", "legend_armor.body.legend_named_serpent_skin_cloak"],
	["legend_armor_upgrade.legend_stollwurm_scales", "legend_armor.body.legend_named_stollwurm_scales_cloak"],
	["legend_named_armor_upgrade.unhold_fur", "legend_armor.body.legend_named_unhold_fur_cloak"],
	["legend_named_armor_upgrade.legend_white_wolf_pelt", "legend_armor.body.legend_named_white_wolf_pelt_cloak"],
	["armor.head.nggh_named_demon_alp_helmet", "armor.head.legend_named_demon_alp_helmet"],
	["armor.head.nggh_named_mountain_helmet", "armor.head.legend_named_mountain_helmet"],
	["armor.head.nggh_named_nach_helm", "armor.head.legend_named_nach_helm"],
	["shield.named_schrat", "shield.legend_craftable_schrat"],
	["weapon.nggh_named_redback_dagger", "weapon.legend_named_redback_dagger"]
];

foreach (rules in ::Legends.Essence.Types)
{
	foreach (rule in rules)
	{
		foreach (pair in old)
		{
			if (rule.ID == pair[1] && rule.From.find(pair[0]) == null)
				rule.From.push(pair[0]);
		}
	}
}
