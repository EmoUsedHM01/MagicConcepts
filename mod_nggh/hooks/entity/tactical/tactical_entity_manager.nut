::Nggh_MagicConcept.HooksMod.hook("scripts/entity/tactical/tactical_entity_manager", function(q) 
{
	q.m.RandomizedFactor <- null;

	q.spawn = @(__original) function( _properties )
	{
		local all_players = _properties.IsUsingSetPlayers ? _properties.Players : ::World.getPlayerRoster().getAll();

		foreach(p in all_players)
		{
			p.onBeforeCombatStarted();
		}

		__original(_properties);
	}

	q.setupEntity = @(__original) function( _e, _t )
	{
		__original(_e, _t);
		local update = false;

		if (::Nggh_MagicConcept.Mod.ModSettings.getSetting("randomize_stats_is_enabled").getValue() && !_e.isNonCombatant() && ::Math.rand(1, 100) <= ::Nggh_MagicConcept.RandomizedStatsMode.Chance) {
			local b = _e.m.BaseProperties;
			foreach(key in ::Const.StatsToRandomized)
			{
				b[key] = ::Math.ceil(b[key] * ::Math.rand(m.RandomizedFactor.Min, m.RandomizedFactor.Max) * 0.01);
			}

			update = true;
		}

		_e.getItems().onCombatStarted();
		_e.getSkills().onCombatStarted();

		if (update)
			_e.setHitpointsPct(1.0);
	}

	q.calculateRandomizedStatsScaling <- function()
	{
		local days = ::World.getTime().Days, ret = {
			Min = ::Nggh_MagicConcept.RandomizedStatsMode.Min,
			Max = ::Nggh_MagicConcept.RandomizedStatsMode.Max,
		};

		switch(true)
		{
		case days <= 50:
			break;

		case days <= 110:
			ret.Max += 3;
			break

		case days <= 170:
			ret.Max += 5;
			break;

		case days <= 230:
			ret.Min += 3;
			ret.Max += 8;
			break;

		default:
			ret.Min += 5;
			ret.Max += 10;
		}

		m.RandomizedFactor = ret;
	}

	q.checkCombatFinished = @(__original) function( _forceFinish = false )
	{
		if (!_forceFinish && !m.IsCombatFinished && !m.Busy && getHostilesNum() == 0 && getInstancesOfFaction(::Const.Faction.Player).len() != 0)
			digestSwallowedEnemies();

		__original(_forceFinish);
	}

	q.digestSwallowedEnemies <- function()
	{
		foreach (faction in [::Const.Faction.Player, ::Const.Faction.PlayerAnimals])
		{
			foreach (eater in getInstancesOfFaction(faction))
			{
				foreach (id in ["actives.swallow_whole", "actives.legend_skin_ghoul_swallow_whole"])
				{
					local skill = eater.getSkills().getSkillByID(id);

					if (skill == null || ::MSU.isNull(skill.getSwallowedEntity()))
						continue;

					local victim = skill.getSwallowedEntity();

					if (typeof victim == "instance")
						victim = victim.get();

					if (victim.isAlliedWithPlayer())
						continue;

					if (::MSU.isKindOf(eater, "player") && ::MSU.isIn("onSwallow", skill, true))
						skill.onSwallow(eater);

					skill.m.SwallowedEntity = null;
					eater.getSkills().removeByID("effects.swallowed_whole");
					victim.getFlags().set("Devoured", false);

					if (victim.getType() != ::Const.EntityType.Serpent)
						::Tactical.getTemporaryRoster().remove(victim);

					local tile = findEmptyTileNear(eater.getTile());

					// the victim is put back next to the ghoul and killed there, so it drops its gear and counts as a kill
					if (tile != null) {
						victim.setIsAlive(true);
						::Tactical.addEntityToMap(victim, tile.Coords.X, tile.Coords.Y);
						victim.kill(eater, skill, ::Const.FatalityType.None, true);
					}
					else if (victim.m.WorldTroop != null && ("Party" in victim.m.WorldTroop) && !::MSU.isNull(victim.m.WorldTroop.Party)) {
						victim.m.WorldTroop.Party.removeTroop(victim.m.WorldTroop);
					}
				}
			}
		}
	}

	q.findEmptyTileNear <- function( _tile )
	{
		local checked = [_tile.ID];
		local current = [_tile];

		for (local step = 0; step < 4; ++step)
		{
			local next = [];

			foreach (tile in current)
			{
				for (local i = 0; i < 6; ++i)
				{
					if (!tile.hasNextTile(i))
						continue;

					local neighbor = tile.getNextTile(i);

					if (checked.find(neighbor.ID) != null)
						continue;

					if (neighbor.IsEmpty)
						return neighbor;

					checked.push(neighbor.ID);
					next.push(neighbor);
				}
			}

			current = next;
		}

		return null;
	}
	
});