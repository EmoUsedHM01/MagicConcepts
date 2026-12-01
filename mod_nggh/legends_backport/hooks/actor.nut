::Nggh_MagicConcept.HooksMod.hook("scripts/entity/tactical/actor", function ( q )
{
	q.makeMiniboss = @(__original) function()
	{
		local ret = __original();

		if (ret)
			::Legends.Champions.onMadeChampion(this);

		return ret;
	}

	q.getLootForTile = @(__original) function( _killer, _loot )
	{
		if (m.IsMiniboss && (_killer == null || _killer.getFaction() == ::Const.Faction.Player || _killer.getFaction() == ::Const.Faction.PlayerAnimals))
		{
			local essence = ::Legends.Essence.createFor(this);

			if (essence != null)
				_loot.push(essence);
		}

		return __original(_killer, _loot);
	}
});
