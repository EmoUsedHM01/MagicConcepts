::Nggh_MagicConcept.HooksMod.hook("scripts/entity/tactical/enemies/legend_basilisk_drone", function(q) 
{
	q.onInit = @(__original) function()
	{
		__original();
		local chance = 25;

		if (!::Tactical.State.isScenarioMode() && ::World.getTime().Days >= 100)
			chance = ::Math.min(100, chance + ::Math.max(10, ::World.getTime().Days - 100));

		::Nggh_MagicConcept.HooksHelper.randomlyRollPerk(this, [::Const.Perks.PerkDefs.NggH_Basilisk_Preening], chance - (this.isLow() ? 15 : 5));

		if (("Assets" in ::World) && ::World.Assets != null && ::World.Assets.getCombatDifficulty() == ::Const.Difficulty.Legendary)
			chance = 100;

		::Nggh_MagicConcept.HooksHelper.randomlyRollPerk(this, [::Const.Perks.PerkDefs.NggH_Basilisk_Stomp, ::Const.Perks.PerkDefs.NggH_Basilisk_AimTheHead], chance - (this.isLow() ? 35 : 20));
	}

	q.makeMiniboss <- function()
	{
		if (!actor.makeMiniboss())
			return false;

		local b = m.BaseProperties;
		b.MeleeSkill += 10;
		b.MeleeDefense += 5;
		b.Bravery += 20;

		foreach (perk in ["perk_nggh_basilisk_stomp", "perk_nggh_basilisk_aim_head", "perk_nggh_basilisk_preening"])
		{
			local p = ::new("scripts/skills/perks/" + perk);
			if (!getSkills().hasSkill(p.getID())) getSkills().add(p);
		}

		if (!::Tactical.State.isScenarioMode() && ::World.getTime().Days >= 150)
			getSkills().add(::new("scripts/skills/perks/perk_nggh_basilisk_paralysing_poison"));

		return true;
	}
});
