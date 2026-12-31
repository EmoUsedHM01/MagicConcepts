this.nggh_mod_hexe_origin_witch_hunter_event <- ::inherit("scripts/events/event", {
	m = {
		DifficultyMult = 0.0,
		DifficultyMultScale = 0.0,
		ChampionChance = 0,
		ResourceBoost = 0,
		Town = null,
		Hexe = null,
	},
	function create()
	{
		this.m.ID = "event.witch_hunter";
		this.m.Title = ::Nggh_MagicConcept.Strings.nggh_mod_hexe_origin_witch_hunter_event.Title;
		this.m.Cooldown = 21.0 * ::World.getTime().SecondsPerDay;

		this.m.Screens.push({
			ID = "Encounter",
			Text = ::Nggh_MagicConcept.Strings.nggh_mod_hexe_origin_witch_hunter_event.Text6,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::Nggh_MagicConcept.Strings.nggh_mod_hexe_origin_witch_hunter_event.Text1,
					function getResult( _event )
					{
						local playerTile = ::World.State.getPlayer().getTile();
						local spawnTile;
						local tries = 0;

						while (++tries < 250)
						{
							local x = ::Math.rand(playerTile.SquareCoords.X - 3, playerTile.SquareCoords.X + 3);
							local y = ::Math.rand(playerTile.SquareCoords.Y - 3, playerTile.SquareCoords.Y + 3);

							if (!::World.isValidTileSquare(x, y))
							{
								continue;
							}

							local tile = ::World.getTileSquare(x, y);

							if (tile.Type == ::Const.World.TerrainType.Impassable || tile.Type == ::Const.World.TerrainType.Ocean)
							{
								continue;
							}

							spawnTile = tile; 
							break;
						}

						if (spawnTile == null)
						{
							spawnTile = playerTile;
						}
						
						_event.spawnWitchHunterParty(spawnTile);
						return 0;
					}

				}
			],
			function start( _event )
			{
			}

		});
		this.m.Screens.push({
			ID = "Ambush",
			Text = ::Nggh_MagicConcept.Strings.nggh_mod_hexe_origin_witch_hunter_event.Text7,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::Nggh_MagicConcept.Strings.nggh_mod_hexe_origin_witch_hunter_event.Text2,
					function getResult( _event )
					{
						_event.spawnWitchHunterParty(::World.State.getPlayer().getTile());
						return 0;
					}

				},
			],
			function start( _event )
			{
				local _i = [];
				_i.extend(::Const.Injury.PiercingBody);
				_i.extend(::Const.Injury.PiercingHead);

				if (::Math.rand(1, 80) > _event.m.Hexe.getCurrentProperties().getRangedDefense())
				{
					local injury = _event.m.Hexe.addInjury(_i);
					this.List.push({
						id = 10,
						icon = injury.getIcon(),
						text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_hexe_origin_witch_hunter_event.Tooltip, _event.m.Hexe.getName(), injury.getNameOnly())
					});
					_event.m.Hexe.worsenMood(1.0, ::Nggh_MagicConcept.Strings.nggh_mod_hexe_origin_witch_hunter_event.Text3);
					this.Characters.push(_event.m.Hexe.getImagePath());
				}
				
				local brothers = ::World.getPlayerRoster().getAll();

				if (brothers.len() == 1) return;

				local bro = ::MSU.Array.rand(brothers);

				while (bro.getID() == _event.m.Hexe.getID())
				{
					bro = ::MSU.Array.rand(brothers);
				}

				if (::Math.rand(1, 80) > bro.getCurrentProperties().getRangedDefense())
				{
					local injury = bro.addInjury(_i);
					this.List.push({
						id = 10,
						icon = injury.getIcon(),
						text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_hexe_origin_witch_hunter_event.Tooltip, bro.getName(), injury.getNameOnly())
					});
					bro.worsenMood(1.0, ::Nggh_MagicConcept.Strings.nggh_mod_hexe_origin_witch_hunter_event.Text3);
				}
			}

		});
	}

	function onUpdateScore()
	{
		if (::World.getTime().Days < 25)
			return;

		local Hexe = 0;

		foreach( bro in ::World.getPlayerRoster().getAll() )
		{
			if (bro.getFlags().has("Hexe"))
				++Hexe;
		}

		if (Hexe == 0)
			return;

		local playerTile = ::World.State.getPlayer().getTile();
		local towns = ::World.EntityManager.getSettlements();
		local nearTown = false;

		foreach( t in towns )
		{
			if (t.isMilitary() || ::isKindOf(t, "city_state"))
				continue;

			local faction = t.getFactionOfType(::Const.FactionType.Settlement);

			if (faction == null)
				continue;
			else if (faction.getPlayerRelation() >= 90.0)
				continue;

			if (playerTile.getDistanceTo(t.getTile()) <= 10) {
				nearTown = true;
				break;
			}
		}

		if (!nearTown)
			return;

		this.m.Score = 20 * Hexe;
	}

	function onDetermineStartScreen()
	{
		if (!::World.getTime().IsDaytime)
			return "Ambush";

		if ([
			::Const.World.TerrainType.Swamp,
			::Const.World.TerrainType.Forest,
			::Const.World.TerrainType.SnowyForest,
			::Const.World.TerrainType.Mountains,
		].find(::World.State.getPlayer().getTile().Type) != null)
			return "Ambush";

		return "Encounter";
	}

	function onPrepare()
	{
		this.calcDifficultyMult();
		this.m.ResourceBoost = this.calcResourceBoost();
		this.m.DifficultyMultScale = this.getScaledDifficultyMult();
		local playerTile = ::World.State.getPlayer().getTile();
		local towns = ::World.EntityManager.getSettlements();
		local nearest = 9999;
		local town;

		foreach( t in towns )
		{
			if (t.isMilitary() || ::isKindOf(t, "city_state"))
				continue;

			local faction = t.getFactionOfType(::Const.FactionType.Settlement);

			if (faction != null) {
				if (faction.getPlayerRelation() >= 90.0)
					continue;
			}
			else {
				continue;
			}

			local d = playerTile.getDistanceTo(t.getTile());

			if (d < nearest) {
				nearest = d;
				town = t;
			}
		}

		this.m.Town = town;

		foreach (b in ::World.getPlayerRoster().getAll())
		{
			if (b.getFlags().has("Hexe")) {
				this.m.Hexe = b;
				break;
			}
		}
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"townname",
			this.m.Town.getName()
		]);
	}

	function onClear()
	{
		this.m.DifficultyMult = 0.0;
		this.m.DifficultyMultScale = 0.0;
		this.m.ResourceBoost = 0;
		this.m.Town = null;
	}

	function spawnWitchHunterParty( _tile )
	{
		::World.State.setPause(true);
		local faction = this.m.Town.getFactionOfType(::Const.FactionType.Settlement);
		
		if (faction == null)
			faction = ::World.FactionManager.getFaction(this.m.Town.getFaction());

		local party = faction.spawnEntity(_tile, ::Nggh_MagicConcept.Strings.nggh_mod_hexe_origin_witch_hunter_event.Text4, false, null, 0);
		local template = ("DynamicTroops" in ::Legends ? ::Legends.DynamicTroops : ::Const.World.Common).buildDynamicTroopList(::Const.World.Spawn.Nggh_WitchHunter, this.getResources());
		local troopMbMap = {};

		party.getSprite("banner").setBrush(this.m.Town.getBanner());
		party.getSprite("body").setBrush(template.Body);
		party.setMovementSpeed(::Const.World.MovementSettings.Speed * template.MovementSpeedMult);
		party.setVisibilityMult(template.VisibilityMult);
		party.setVisionRadius(::Const.World.Settings.Vision * template.VisionMult);
		party.setDescription(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_hexe_origin_witch_hunter_event.Text5, ::Const.UI.Color.NegativeValue, this.m.Town.getName()));
		party.setFootprintType(::Const.World.FootprintsType.Militia);
		party.setAttackableByAI(false);
		party.setAlwaysAttackPlayer(true);
		party.setUsingGlobalVision(true);
		party.getFlags().set("WitchHunters", true);
		party.getLoot().Money = ::Math.rand(100, 200);
		party.getLoot().ArmorParts = ::Math.rand(0, 25);
		party.getLoot().Medicine = ::Math.rand(0, 5);
		party.getLoot().Ammo = ::Math.rand(0, 30);

		foreach( troop in template.Troops )
		{
			local key = "Enemy" + troop.Type.ID;

			if (!(key in troopMbMap))
				troopMbMap[key] <- ::Legends.FavoriteEnemy.getFavEnemyBossChance(troop.Type.ID);
			
			local mb = troopMbMap[key];

			for( local i = 0; i != troop.Num; ++i )
			{
				::Const.World.Common.addTroop(party, troop, false, this.m.ChampionChance + mb);
			}
		}

		faction.addPlayerRelation(-faction.getPlayerRelation() + 10, "Heretics");
		party.updatePlayerRelation();
		party.updateStrength();
		local c = party.getController();
		c.getBehavior(::Const.World.AI.Behavior.ID.Flee).setEnabled(false);
		local attack = ::new("scripts/ai/world/orders/intercept_order");
		attack.setTarget(::World.State.getPlayer());
		c.addOrder(attack);
	}

	function calcDifficultyMult()
	{
		local r;

		if (::World.getTime().Days < 20)
		{
			r = ::Math.rand(1, 30);
		}
		else if (::World.getTime().Days < 40)
		{
			r = ::Math.rand(1, 80);
		}
		else
		{
			r = ::Math.rand(1, 100);
		}

		if (r <= 30)
		{
			this.m.ChampionChance = 0;
			this.m.DifficultyMult = ::Math.rand(65, 70) * 0.01;
		}
		else if (r <= 80)
		{
			this.m.ChampionChance = 1;
			this.m.DifficultyMult = ::Math.rand(90, 105) * 0.01;
		}
		else
		{
			this.m.ChampionChance = 4;
			this.m.DifficultyMult = ::Math.rand(115, 130) * 0.01;
		}

		this.m.ChampionChance += this.getAdditionalChampionChance();
	}

	function getAdditionalChampionChance()
	{
		if (::World.getTime().Days < 50)
		{
			return 0;
		}
		else if (::World.getTime().Days < 90)
		{
			return 1;
		}
		else
		{
			return 3;
		}
	}

	function getScaledDifficultyMult()
	{
		return ::Math.minf(5.0, ::Math.maxf(0.75, ::Math.pow(0.01 * ::World.State.getPlayer().getStrength(), 0.85))) * ::Const.Difficulty.EnemyMult[::World.Assets.getCombatDifficulty()];
	}

	function getResources()
	{
		return (100 + this.m.ResourceBoost) * this.m.DifficultyMult * this.m.DifficultyMultScale;
	}

	function calcResourceBoost()
	{
		return 25 + ::Math.min(::World.getTime().Days / 5, 50);
	}

});

