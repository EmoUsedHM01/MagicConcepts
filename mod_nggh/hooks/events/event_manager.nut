// BD+ counts every player-controlled death in its arena towards the pay bonus, so MC summons and tentacles would inflate it
if (::Hooks.hasMod("blazing_deserts_plus"))
{
	::Nggh_MagicConcept.HooksMod.hook("scripts/events/event_manager", function(q)
	{
		q.onActorKilled = @(__original) function( _actor, _killer, _combatID )
		{
			__original(_actor, _killer, _combatID);

			if (_combatID != "Arena" || !_actor.isPlayerControlled() || !("BDP" in ::getroottable()) || !("Arena" in ::World))
				return;

			if (::World.Arena.getChosenBros().find(_actor.getID()) == null)
				::World.Statistics.getFlags().increment(::BDP.Arena.Flags.Deaths, -1);
		}
	});
}
