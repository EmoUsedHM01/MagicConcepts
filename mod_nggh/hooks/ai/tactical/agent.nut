::Nggh_MagicConcept.HooksMod.hook("scripts/ai/tactical/agent", function ( q )
{
	q.onTurnStarted = @(__original) function()
	{
		if (getID() != ::Const.AI.Agent.ID.Player && !::MSU.isNull(m.Actor))
			::Nggh_MagicConcept.AI.addSkillBehaviors(this);

		__original();
	}
});
