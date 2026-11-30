::Nggh_MagicConcept.HooksMod.hook("scripts/ai/tactical/behaviors/ai_attack_default", function ( q )
{
	q.m.PossibleSkills.extend([
		"actives.unhold_hand_to_hand",
		"actives.spit_acid",
		"actives.mind_break",
		"actives.nggh_basilisk_stomp",
		"actives.grab_and_smack",
		"actives.unhold_grapple",
		"actives.patting",
		"actives.legend_banshee_scream",
		"actives.throw_rock",
		//"actives.death",
	]);

});