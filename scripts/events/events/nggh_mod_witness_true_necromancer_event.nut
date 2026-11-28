this.nggh_mod_witness_true_necromancer_event <- this.inherit("scripts/events/event", {
	m = {
		Necromancer = null,
		Representative = null,
		SelectedNamed = null,
		PlayerNamed = null,
		AvailableNamed = [],
		NamedLoots = [],
		SpawnList = null,
	},
	function create()
	{
		this.m.ID = "event.witness_true_necromancer";
		this.m.Title = ::Nggh_MagicConcept.Strings.nggh_mod_witness_true_necromancer_event.Title;
		this.m.Cooldown = 25.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "Meet",
			Text = ::Nggh_MagicConcept.Strings.nggh_mod_witness_true_necromancer_event.Text11,
			Image = "",
			List = [],
			Characters = [],
			Banner = [],
			Options = [
				{
					Text = ::Nggh_MagicConcept.Strings.nggh_mod_witness_true_necromancer_event.Text1,
					function getResult( _event )
					{
						return "Trade";
					}

				},
				/*
				{
					Text = "I have a better deal. Give me all of your valuables!",
					function getResult( _event )
					{
						return "Rob";
					}

				},
				*/
				{
					Text = ::Nggh_MagicConcept.Strings.nggh_mod_witness_true_necromancer_event.Text2,
					function getResult( _event )
					{
						return 0;
					}

				},
				
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Representative.getImagePath());
				this.Characters.push(_event.m.Necromancer.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "Trade",
			Text = ::Nggh_MagicConcept.Strings.nggh_mod_witness_true_necromancer_event.Text3,
			Image = "",
			List = [],
			Characters = [],
			Banner = [],
			Options = [],
			function start( _event )
			{
				this.Characters.push(_event.m.Representative.getImagePath());
				this.Characters.push(_event.m.Necromancer.getImagePath());
				
				this.List.extend([
					{
						id = 1,
						//icon = "ui/icons/nggh_dub.png",
						text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_witness_true_necromancer_event.Tooltip1, this.Const.UI.Color.DamageValue)
					},
					{
						id = 2,
						icon = "ui/items/" + _event.m.PlayerNamed.getIcon(),
						text = _event.m.PlayerNamed.getName()
					},
					{
						id = 3,
						//icon = "ui/icons/nggh_dub.png",
						text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_witness_true_necromancer_event.Tooltip2, this.Const.UI.Color.DamageValue)
					},
				]);
				
				local quotes = [
					::Nggh_MagicConcept.Strings.nggh_mod_witness_true_necromancer_event.Text4,
					::Nggh_MagicConcept.Strings.nggh_mod_witness_true_necromancer_event.Text5,
					::Nggh_MagicConcept.Strings.nggh_mod_witness_true_necromancer_event.Text6,
				];

				foreach(i, item in _event.m.AvailableNamed)
				{
					this.Options.push({
						Index = i,
						Text = ::MSU.Array.rand(quotes) + item.getName(),
						function getResult( _event )
						{
							_event.m.SelectedNamed = _event.m.AvailableNamed[this.Index];
							return "FinishTrade";
						}
					});

					this.List.extend([
						{
							id = 4 + i,
							icon = "ui/items/" + item.getIcon(),
							text = item.getName() + " (" + (::MSU.isKindOf(item, "weapon") ? item.m.Categories : "Shield") + ")"
						},
						{
							id = 1,
							//icon = "ui/icons/nggh_dub.png",
							text = ""
						},
					]);
				}
				
				this.Options.push({
					Text = ::Nggh_MagicConcept.Strings.nggh_mod_witness_true_necromancer_event.Text7,
					function getResult( _event )
					{
						return "Meet";
					}

				});
				
			}

		});
		this.m.Screens.push({
			ID = "FinishTrade",
			Text = ::Nggh_MagicConcept.Strings.nggh_mod_witness_true_necromancer_event.Text12,
			Image = "",
			List = [],
			Characters = [],
			Banner = [],
			Options = [
				{
					Text = ::Nggh_MagicConcept.Strings.nggh_mod_witness_true_necromancer_event.Text8,
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				local yourItem = _event.m.PlayerNamed;
				local tradeItem = _event.m.SelectedNamed;
				
				this.Characters.push(_event.m.Representative.getImagePath());
				this.Characters.push(_event.m.Necromancer.getImagePath());
				this.World.Assets.getStash().remove(yourItem);
				this.World.Assets.getStash().add(tradeItem);
				this.List.extend([
					{
						id = 10,
						icon = "ui/items/" + tradeItem.getIcon(),
						text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_witness_true_necromancer_event.Tooltip3, this.Const.UI.Color.DamageValue, tradeItem.getName())
					},
					{
						id = 1,
						//icon = "ui/icons/nggh_dub.png",
						text = ""
					},
					{
						id = 1,
						//icon = "ui/icons/nggh_dub.png",
						text = ""
					},
					{
						id = 11,
						icon = "ui/items/" + yourItem.getIcon(),
						text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_witness_true_necromancer_event.Tooltip4, this.Const.UI.Color.DamageValue, yourItem.getName())
					},
				]);				
			}

		});
		
		this.m.Screens.push({
			ID = "Rob",
			Text = ::Nggh_MagicConcept.Strings.nggh_mod_witness_true_necromancer_event.Text13,
			Image = "",
			List = [],
			Characters = [],
			Banner = [],
			Options = [
				{
					Text = ::Nggh_MagicConcept.Strings.nggh_mod_witness_true_necromancer_event.Text9,
					function getResult( _event )
					{
						local properties = this.World.State.getLocalCombatProperties(this.World.State.getPlayer().getPos());
						properties.CombatID = "Event";
						properties.Music = this.Const.Music.UndeadTracks;
						properties.PlayerDeploymentType = this.Const.Tactical.DeploymentType.Line;
						properties.EnemyDeploymentType = this.Const.Tactical.DeploymentType.Line;
						properties.Loot = [];
						properties.Loot.extend(_event.m.NamedLoots);
						properties.Loot.extend(_event.onPrepareRewards());
						properties.Entities = [];
						properties.Entities.push(clone _event.m.SpawnList.Necromancer);
						properties.Entities.push(clone _event.m.SpawnList.SwordSaint);
						properties.Entities.push(clone _event.m.SpawnList.SwordSaint);
						properties.Entities.push(clone _event.m.SpawnList.Wraith);
						properties.Entities.push(clone _event.m.SpawnList.Wraith);

						local f = this.World.FactionManager.getFactionOfType(this.Const.FactionType.Undead).getID();

						for( local i = 0; i < properties.Entities.len(); i = ++i )
						{
							properties.Entities[i].Faction <- f;
						}
						
						this.World.State.startScriptedCombat(properties, false, false, true);
						return 0;
					}
				},
				{
					Text = ::Nggh_MagicConcept.Strings.nggh_mod_witness_true_necromancer_event.Text10,
					function getResult( _event )
					{
						return 0;
					}

				},
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Representative.getImagePath());
				this.Characters.push(_event.m.Necromancer.getImagePath());
			}

		});
	}

	function onUpdateScore()
	{
		if (::World.getTime().Days < 50)
			return;
		
		local count = 0;
		
		foreach ( _item in ::World.Assets.getStash().getItems() )
		{
			if (_item == null)
				continue;
			
			if (!_item.isItemType(this.Const.Items.ItemType.Named))
				continue;
			
			if (_item.isItemType(this.Const.Items.ItemType.Weapon) || _item.isItemType(this.Const.Items.ItemType.Shield))
				++count;
		}

		if (count <= 0)
			return;

		local score = 25 * count, diff = ::World.getTime().Days - ::World.Statistics.getFlags().getAsInt("MeetNamedTrader");

		if (diff <= 30)
			score = ::Math.max(0, score - 15 * diff);

		this.m.Score = score;
	}

	function onPrepare()
	{
		local NamedItems = [];
		
		foreach ( _item in ::World.Assets.getStash().getItems() )
		{
			if (_item == null)
				continue;
			
			if (!_item.isItemType(this.Const.Items.ItemType.Named))
				continue;
			
			if (_item.isItemType(this.Const.Items.ItemType.Weapon) || _item.isItemType(this.Const.Items.ItemType.Shield))
				NamedItems.push(_item);
		}
		
		this.m.PlayerNamed = NamedItems[this.Math.rand(0, NamedItems.len() - 1)];
		
		local scriptFiles = this.IO.enumerateFiles(this.isKindOf(this.m.PlayerNamed, "weapon") ? "scripts/items/weapons/named/" : "scripts/items/shields/named/");
		local selectedScripts = [];
		local s;
		scriptFiles.remove(scriptFiles.find(this.isKindOf(this.m.PlayerNamed, "weapon") ? "scripts/items/weapons/named/named_weapon" : "scripts/items/shields/named/named_shield"));
		
		while (selectedScripts.len() < 5)
		{
			s = scriptFiles[this.Math.rand(0, scriptFiles.len() - 1)];
			selectedScripts.push(s);
		}
		
		foreach ( script in selectedScripts )
		{
			local _i = this.new(script);
			_i.onAddedToStash(null);
			this.m.AvailableNamed.push(_i);
			this.m.NamedLoots.push(script);
		}
		
		for ( local i = 0; i < 4; i = ++i )
		{
			this.m.NamedLoots.push(scriptFiles[this.Math.rand(0, scriptFiles.len() - 1)]);
		}
		
		local roster = this.World.getTemporaryRoster();
		local brothers = this.World.getPlayerRoster().getAll();
		local candidate;

		foreach( bro in brothers )
		{
			if (bro.getSkills().hasSkill("trait.player"))
			{
				candidate = bro;
				break;
			}
		}
		
		if (candidate == null)
			candidate = brothers[this.Math.rand(0, brothers.len() - 1)];
		
		this.m.Representative = candidate;
		this.m.Necromancer = roster.create("scripts/entity/tactical/enemies/nggh_mod_true_necromancer");
		this.m.Necromancer.assignRandomEquipment();
		/*
		this.m.SpawnList = {
			Necromancer = {
				ID = this.Const.EntityType.Necromancer,
				Variant = 0,
				Strength = 999999999,
				Cost = 10,
				Row = 3,
				Script = "scripts/entity/tactical/enemies/nggh_mod_true_necromancer",
			},
			SwordSaint = {
				ID = this.Const.EntityType.ZombieBetrayer,
				Variant = 0,
				Strength = 50000,
				Cost = 10,
				Row = 0,
				Script = "scripts/entity/tactical/enemies/zombie_swordsaint",
			},
			Wraith = {
				ID = this.Const.EntityType.Ghost,
				Variant = 0,
				Strength = 10000,
				Cost = 10,
				Row = 2,
				Script = "scripts/entity/tactical/enemies/wraith",
			},
		};
		*/

		::World.Statistics.getFlags().set("MeetNamedTrader", ::World.getTime().Days);
	}

	function onPrepareRewards()
	{
		local ret = [];
		local num = this.Math.rand(2, 7);

		for (local i = 0; i < num; i++) 
		{
		    ret.push("scripts/items/misc/legend_ancient_scroll_item");
		}

		local potions = [
			"cat_potion_item",
			"cat_potion_item",
			"iron_will_potion_item",
			"iron_will_potion_item",
			"recovery_potion_item",
			"recovery_potion_item",
			"lionheart_potion_item",
			"lionheart_potion_item",
			"night_vision_elixir_item",
			"night_vision_elixir_item",
			"legend_heartwood_sap_flask_item",
			"legend_hexen_ichor_potion_item",
			"legend_skin_ghoul_blood_flask_item",
			"legend_stollwurm_blood_flask_item",
		];

		for (local i = 0; i < 3; i++) 
		{
		    ret.push("scripts/items/accessory/" + potions[this.Math.rand(0, potions.len() - 1)]);
		}

		ret.push("scripts/items/loot/ornate_tome_item");
		ret.push("scripts/items/special/fountain_of_youth_item");
		ret.push("scripts/items/special/trade_jug_01_item");
		return ret;
	}
	
	function onDetermineStartScreen()
	{
		return "Meet";
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"leader",
			this.m.Representative.getName()
		]);
		
		_vars.push([
			"me",
			this.m.Necromancer.getName()
		]);
		
		_vars.push([
			"item",
			this.m.PlayerNamed.getName()
		]);
	}

	function onClear()
	{
		this.m.Necromancer = null;
		this.m.Representative = null;
		this.m.SpawnList = null;
		this.m.PlayerNamed = null;
		this.m.SelectedNamed = null;
		this.m.AvailableNamed = [];
		this.m.NamedLoots = [];
		this.World.getTemporaryRoster().clear();
	}

});

