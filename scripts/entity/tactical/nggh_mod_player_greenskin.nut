this.nggh_mod_player_greenskin <- ::inherit("scripts/entity/tactical/nggh_mod_inhuman_player", {
	m = {},
	// children give ::Const.Orc or ::Const.Goblin
	function getRaceConst()
	{
		return null;
	}

	function setAsType( _type )
	{
	}

	function setStartValuesEx( _isElite = false, _variant = -1, _pickRandom = true )
	{
		local race = this.getRaceConst();
		local type;

		if (_variant >= 0 && _variant < race.Variants.len())
		{
			type = race.Variants[_variant];
		}
		else if (_pickRandom)
		{
			type = ::MSU.Class.WeightedContainer(race.VariantRolls).roll();
		}
		else
		{
			type = race.Variants[0];
		}

		this.setAsType(type);

		// update the properties
		this.m.CurrentProperties = clone this.m.BaseProperties;
		this.addDefaultBackground(type, _isElite);
		this.setScenarioValues(type, _isElite);
		this.assignRandomEquipment();
	}

	function setScenarioValues( _type, _isElite = false, _randomizedTalents = false, _setName = true )
	{
		local c = this.m.CurrentProperties;
		this.m.ActionPoints = c.ActionPoints;
		this.m.Hitpoints = c.Hitpoints;
		this.m.Talents = [];
		this.m.Attributes = [];

		//if (_randomizedTalents)
		{
			this.player.fillTalentValues(3);
		}
		/*else
		{
			this.fillModsTalentValues(9, true);
		}
		*/
		
		this.getBackground().onfillTalentsValues(this);
		this.fillAttributeLevelUpValues(::Const.XP.MaxLevelWithPerkpoints - 1);

		if (_setName && (this.getBackground() == null || !("Names" in this.getBackground().m) || this.getBackground().m.Names.len() == 0))
			this.setName(::Const.Strings.EntityName[_type]);

		if (_isElite || (!_randomizedTalents && ::Math.rand(1, 100) == 1))
			this.m.Skills.add(::new("scripts/skills/racial/champion_racial"));
		else if (::Math.rand(1, 100) <= 1)
			this.getBackground().addPerk(::Const.Perks.PerkDefs.NggHMiscChampion, 6);

		if (!this.m.Skills.hasSkill("trait.legend_intensive_training"))
			this.m.Skills.add(::new("scripts/skills/traits/legend_intensive_training_trait"));

		this.getFlags().set("Type", _type);
		this.updateVariant();
	}

	function fillTalentValues( _num = null , _force = false )
	{
		local stars = 0;
		
		if (_num == null)
		{
			stars = this.Math.rand(1, 9);
		}
		else
		{
			_num = this.Math.max(1, this.Math.min(_num, 3));
			stars = this.Math.rand(_num, _num * 3);
		}
		
		this.m.Talents.resize(::Const.Attributes.COUNT, 0);
		this.fillModsTalentValues(stars, _force);
	}

	function fillModsTalentValues( _stars = 0 , _force = false )
	{
		if (this.getBackground() != null && ("Custom" in this.getBackground().m.TempData))
			::Nggh_MagicConcept.TalentFiller.fillModdedTalentValues(this , this.getBackground().m.TempData.Custom.Talents , _stars , _force);
	}

	function addCorpseStub( _skill, _fatalityType, _bodyBrush )
	{
		local appearance = this.getItems().getAppearance();
		local sprite_head = this.getSprite("head");
		local sprite_accessory = this.getSprite("accessory");

		if (!this.isGuest())
		{
			local stub = ::Tactical.getCasualtyRoster().create("scripts/entity/tactical/player_corpse_stub");
			stub.setCommander(this.isCommander());
			stub.setOriginalID(this.getID());
			stub.setName(this.getNameOnly());
			stub.setTitle(this.getTitle());
			stub.setCombatStats(this.m.CombatStats);
			stub.setLifetimeStats(this.m.LifetimeStats);
			stub.m.DaysWithCompany = this.getDaysWithCompany();
			stub.m.Level = this.getLevel();
			stub.m.DailyCost = this.getDailyCost();
			stub.addSprite("blood_1").setBrush(::MSU.Array.rand(::Const.BloodPoolDecals[::Const.BloodType.Red]));
			stub.addSprite("blood_2").setBrush(::MSU.Array.rand(::Const.BloodDecals[::Const.BloodType.Red]));
			stub.setSpriteOffset("blood_1", ::createVec(0, -15));
			stub.setSpriteOffset("blood_2", ::createVec(0, -30));

			if (_fatalityType == ::Const.FatalityType.Devoured)
			{
				for( local i = 0; i != ::Const.CorpsePart.len(); ++i )
				{
					stub.addSprite("stuff_" + i).setBrush(::Const.CorpsePart[i]);
				}
			}
			else
			{
				local decal = stub.addSprite("body");
				decal.setBrush(_bodyBrush);
				decal.Color = sprite_head.Color;
				decal.Saturation = sprite_head.Saturation;

				if (appearance.CorpseArmor != "")
				{
					decal = stub.addSprite("armor");
					decal.setBrush(appearance.CorpseArmor);
				}

				if (appearance.CorpseArmorUpgradeBack != "")
				{
					decal = stub.addSprite("upgrade_back");
					decal.setBrush(appearance.CorpseArmorUpgradeBack);
				}

				if (sprite_accessory.HasBrush)
				{
					decal = stub.addSprite("accessory");
					decal.setBrush(sprite_accessory.getBrush().Name + "_dead");
				}

				if (_skill && _skill.getProjectileType() == ::Const.ProjectileType.Arrow)
				{
					if (appearance.CorpseArmor != "")
					{
						stub.addSprite("arrows").setBrush(appearance.CorpseArmor + "_arrows");
					}
					else
					{
						stub.addSprite("arrows").setBrush(appearance.Corpse + "_arrows");
					}
				}
				else if (_skill && _skill.getProjectileType() == ::Const.ProjectileType.Javelin)
				{
					if (appearance.CorpseArmor != "")
					{
						stub.addSprite("arrows").setBrush(appearance.CorpseArmor + "_javelin");
					}
					else
					{
						stub.addSprite("arrows").setBrush(appearance.Corpse + "_javelin");
					}
				}

				if (_fatalityType != ::Const.FatalityType.Decapitated)
				{
					if (sprite_head.HasBrush)
					{
						if (!appearance.HideCorpseHead)
						{
							decal = stub.addSprite("head");
							decal.setBrush(sprite_head.getBrush().Name + "_dead");
							decal.Color = sprite_head.Color;
							decal.Saturation = sprite_head.Saturation;
						}
					}
					
					if (appearance.HelmetCorpse != "")
					{
						decal = stub.addSprite("helmet");
						decal.setBrush(appearance.HelmetCorpse);
					}
				}

				if (appearance.CorpseArmorUpgradeFront != "")
				{
					decal = stub.addSprite("upgrade_front");
					decal.setBrush(appearance.CorpseArmorUpgradeFront);
				}
			}
		}
	}

});
