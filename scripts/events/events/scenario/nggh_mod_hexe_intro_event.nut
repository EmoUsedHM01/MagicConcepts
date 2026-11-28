this.nggh_mod_hexe_intro_event <- ::inherit("scripts/events/event", {
	m = {
		Hexe = null
	},
	function create()
	{
		this.m.ID = "event.hexe_intro_event";
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = ::Nggh_MagicConcept.Strings.nggh_mod_hexe_intro_event.Text3,
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::Nggh_MagicConcept.Strings.nggh_mod_hexe_intro_event.Text1,
					function getResult( _event )
					{
						return "B";
					}

				}
			],
			function start( _event )
			{
				this.Banner = "ui/banners/" + ::World.Assets.getBanner() + "s.png";
			}

		});
		
		this.m.Screens.push({
			ID = "B",
			Text = ::Nggh_MagicConcept.Strings.nggh_mod_hexe_intro_event.Text4, 
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::Nggh_MagicConcept.Strings.nggh_mod_hexe_intro_event.Text2,
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Hexe.getImagePath());
			}

		});
	}

	function onUpdateScore()
	{
		return;
	}

	function onPrepare()
	{
		this.m.Title = ::Nggh_MagicConcept.Strings.nggh_mod_hexe_intro_event.Title;
		
		foreach (b in ::World.getPlayerRoster().getAll())
		{
			if (b.getBackground().getID() == "background.hexe" || b.getFlags().has("Hexe"))
			{
				this.m.Hexe = b;
				break;
			}
		}
	}

	function onPrepareVariables( _vars )
	{
		local hexe;
		
		foreach (b in ::World.getPlayerRoster().getAll())
		{
			if (b.getBackground().getID() == "background.hexe_commander" || b.getFlags().has("Hexe"))
			{
				hexe= b;
				break;
			}
		}
		
		if (hexe == null)
		{
			_vars.push([
				"witch",
				"Ariel"
			]);
		}
		else
		{
			_vars.push([
				"witch",
				hexe.getNameOnly()
			]);
		}
	}

	function onClear()
	{
	}

});

