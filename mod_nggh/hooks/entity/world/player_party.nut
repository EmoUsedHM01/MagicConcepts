::Nggh_MagicConcept.HooksMod.hook("scripts/entity/world/player_party", function ( q )
{
	q.updateStrength = @(__original) function()
	{
		__original();

		if (::World.Assets.getOrigin() == null)
			return;

		local count = 0;
		local enableCosmetic = ::Nggh_MagicConcept.Mod.ModSettings.getSetting("cosmetic_helmet").getValue();
		foreach( bro in ::World.getPlayerRoster().getAll() )
		{
			if (count >= ::World.Assets.getBrothersScaleMax())
				break;

			if (bro.getSkills().hasSkill("perk.legend_pacifist"))
				continue;

			local mult = 1.0, brolevel = bro.getLevel();

			if (bro.getFlags().has("nggh_character"))
				mult *= bro.getStrengthMult();

			if (bro.getSkills().hasSkill("racial.champion"))
				mult *= 1.25;

			++count;
			mult -= 1.0;
			m.Strength += ::Legends.Difficulty.BroStrengthScaling(brolevel, count - 1) * mult;

			if (!enableCosmetic || !bro.getSkills().hasSkill("special.cosmetic"))
				continue;

			// item scaling
			local gearValue = 0, gearMult = 1.0;

			for(local i = ::Const.ItemSlot.Mainhand; i <= ::Const.ItemSlot.Head; ++i)
			{
				local item = bro.getItems().getItemAtSlot(i);

				if (item == null) continue;

				gearValue += ::Math.floor(item.getValue() * ::Const.World.Assets.BaseSellPrice);
			}

			m.Strength -= gearValue * gearMult / 1000;
		}
	}
});