::Nggh_MagicConcept.HooksMod.hook("scripts/events/events/dlc2/location/kraken_cult_enter_event", function (q) 
{
	q.onDetermineStartScreen = @(__original) function()
	{
		return ::World.Flags.get("IsKrakenOrigin") ? "H" : __original();
	}

	q.create = @(__original) function()
	{
		__original();

		// add new screen
		m.Screens.push({
			ID = "H",
			Text = ::Nggh_MagicConcept.Strings.kraken_cult_enter_event.Text2,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::Nggh_MagicConcept.Strings.kraken_cult_enter_event.Text,
					function getResult( _event )
					{
						::World.State.getLastLocation().setFaction(::World.FactionManager.getFactionOfType(::Const.FactionType.Beasts).getID());
						::World.Events.showCombatDialog(false, true, true);
						return 0;
					}

				}
			],
			function start( _event )
			{
			}

		});
	}
	
});