::Nggh_MagicConcept.HooksMod.hook("scripts/skills/effects/berserker_rage_effect", function(q) 
{
	q.onAdded <- function()
	{
		if (getContainer().getActor().isPlayerControlled())
			m.Stacks = 1;
	}

	q.onCombatStarted <- function()
	{
		m.Stacks = 0;
		getContainer().getActor().updateRageVisuals(m.Stacks);
	}

	q.onCombatFinished <- function()
	{
		m.Stacks = 1;
		getContainer().getActor().updateRageVisuals(m.Stacks);
	}
});