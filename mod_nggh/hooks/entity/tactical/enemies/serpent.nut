::Nggh_MagicConcept.HooksMod.hook("scripts/entity/tactical/enemies/serpent", function(q) 
{
	q.onInit = @(__original) function()
	{
		__original();
		local chance = 15;

		if (("Assets" in ::World) && ::World.Assets != null && ::World.Assets.getCombatDifficulty() == ::Const.Difficulty.Legendary)
			chance = 115;

		if (!::Tactical.State.isScenarioMode() && ::World.getTime().Days >= 50)
			chance = ::Math.min(100, chance + ::Math.max(5, ::World.getTime().Days - 50));

		::Nggh_MagicConcept.HooksHelper.randomlyRollPerk(this, [::Const.Perks.PerkDefs.NggHSerpentBite, ::Const.Perks.PerkDefs.NggHSerpentVenom], chance - 25);
		::Nggh_MagicConcept.HooksHelper.randomlyRollPerk(this, [::Const.Perks.PerkDefs.NggHSerpentDrag, ::Const.Perks.PerkDefs.NggHSerpentGiant], chance - 35);
	}

	q.makeMiniboss <- function()
	{
		if (!actor.makeMiniboss())
			return false;

		getSkills().add(::new("scripts/skills/perks/perk_nggh_serpent_bite"));
		getSkills().add(::new("scripts/skills/perks/perk_nggh_serpent_drag"));
		getSkills().add(::new("scripts/skills/perks/perk_nggh_serpent_giant"));
		return true;
	}
});