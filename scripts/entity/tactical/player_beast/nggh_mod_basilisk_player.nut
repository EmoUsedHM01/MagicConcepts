this.nggh_mod_basilisk_player <- ::inherit("scripts/entity/tactical/nggh_mod_player_beast", {
	m = {},
	function isSentry()
	{
		return this.getFlags().get("Type") == ::Const.EntityType.LegendBasiliskSentry;
	}

	function isLow()
	{
		return this.getFlags().get("Type") == ::Const.EntityType.LegendBasiliskDroneLow;
	}

	function getStrengthMult()
	{
		if (this.isSentry())
			return 1.6;

		return this.isLow() ? 1.2 : 1.5;
	}

	function getHitpointsPerVeteranLevel()
	{
		return ::Math.rand(2, 3);
	}

	function create()
	{
		this.nggh_mod_player_beast.create();
		this.m.BloodType = ::Const.BloodType.Red;
		this.m.BloodSplatterOffset = ::createVec(0, 0);
		this.m.DecapitateSplatterOffset = ::createVec(40, -20);
		this.m.DecapitateBloodAmount = 3.0;
		this.m.SignaturePerks = ["Pathfinder", "CripplingStrikes"];
		this.m.ExcludedTraits = ::Const.Nggh_ExcludedTraits.Basilisk;
		this.m.AttributesLevelUp = ::Const.Nggh_AttributesLevelUp.Basilisk;
		this.m.BonusHealthRecoverMult = 1.0;
		this.m.AttributesMax = {
			Hitpoints = 600,
			Bravery = 250,
			Fatigue = 400,
			Initiative = 250,
			MeleeSkill = 135,
			RangedSkill = 50,
			MeleeDefense = 110,
			RangedDefense = 110,
		};
		this.m.ExcludedInjuries = [
			"injury.fractured_hand",
			"injury.crushed_finger",
			"injury.smashed_hand",
			"injury.broken_arm",
			"injury.split_hand",
			"injury.pierced_hand",
			"injury.injured_knee_cap",
			"injury.split_nose",
			"injury.ripped_ear",
			"injury.sprained_ankle",
			"injury.burnt_hands"
		];
		this.m.Sound[::Const.Sound.ActorEvent.Death] = ::Legends.S.setSounds("sounds/enemies/basilisk_death", 3);
		this.m.Sound[::Const.Sound.ActorEvent.Flee] = ::Legends.S.setSounds("sounds/enemies/basilisk_flee", 3);
		this.m.Sound[::Const.Sound.ActorEvent.DamageReceived] = ::Legends.S.setSounds("sounds/enemies/basilisk_hurt", 6);
		this.m.Sound[::Const.Sound.ActorEvent.Idle] = ::Legends.S.setSounds("sounds/enemies/basilisk_idle", 10);
		this.m.Sound[::Const.Sound.ActorEvent.Move] = ::Legends.S.setSounds("sounds/enemies/basilisk_fatigue", 3);
		this.m.Sound[::Const.Sound.ActorEvent.Fatigue] = this.m.Sound[::Const.Sound.ActorEvent.Move];
		this.m.SoundPitch = ::Math.rand(90, 110) * 0.01;
		this.m.SoundVolumeOverall = 1.25;
		this.m.Flags.add("regen_armor");
		this.m.Flags.add("basilisk");

		// can't equip most things
		local items = this.getItems();
		items.getData()[::Const.ItemSlot.Offhand][0] = -1;
		items.getData()[::Const.ItemSlot.Mainhand][0] = -1;
		items.getData()[::Const.ItemSlot.Body][0] = -1;
		items.getData()[::Const.ItemSlot.Head][0] = -1;
		items.getData()[::Const.ItemSlot.Ammo][0] = -1;
	}

	function playSound( _type, _volume, _pitch = 1.0 )
	{
		if (_type == ::Const.Sound.ActorEvent.Move && ::Math.rand(1, 100) <= 50)
			return;

		this.nggh_mod_player_beast.playSound(_type, _volume, _pitch);
	}

	function onDeath( _killer, _skill, _tile, _fatalityType )
	{
		this.nggh_mod_player_beast.onDeath(_killer, _skill, _tile, _fatalityType);
		local flip = this.m.IsCorpseFlipped;

		if (_tile != null) {
			local body = this.getSprite("body");
			local head = this.getSprite("head");
			local decal = _tile.spawnDetail(body.getBrush().Name + "_dead", ::Const.Tactical.DetailFlag.Corpse, flip);
			decal.Color = body.Color;
			decal.Saturation = body.Saturation;
			decal.Scale = 0.9;
			decal.setBrightness(0.9);

			if (_fatalityType != ::Const.FatalityType.Decapitated) {
				decal = _tile.spawnDetail(head.getBrush().Name + "_dead", ::Const.Tactical.DetailFlag.Corpse, flip);
				decal.Color = head.Color;
				decal.Saturation = head.Saturation;
				decal.Scale = 0.9;
				decal.setBrightness(0.9);
			}
			else {
				local decap = ::Tactical.spawnHeadEffect(this.getTile(), [head.getBrush().Name + "_dead"], ::createVec(-75, 50), 90.0, "bust_direwolf_head_bloodpool");
				decap[0].Color = head.Color;
				decap[0].Saturation = head.Saturation;
				decap[0].Scale = 0.9;
				decap[0].setBrightness(0.9);
			}

			if (_fatalityType == ::Const.FatalityType.Disemboweled) {
				decal = _tile.spawnDetail("bust_unhold_guts", ::Const.Tactical.DetailFlag.Corpse, flip);
				decal.Scale = 0.9;
			}
			else if (_skill && _skill.getProjectileType() == ::Const.ProjectileType.Arrow) {
				decal = _tile.spawnDetail(body.getBrush().Name + "_dead_arrows", ::Const.Tactical.DetailFlag.Corpse, flip);
				decal.Scale = 0.9;
			}
			else if (_skill && _skill.getProjectileType() == ::Const.ProjectileType.Javelin) {
				decal = _tile.spawnDetail(body.getBrush().Name + "_dead_javelin", ::Const.Tactical.DetailFlag.Corpse, flip);
				decal.Scale = 0.9;
			}

			this.spawnTerrainDropdownEffect(_tile);
			this.spawnFlies(_tile);
			local corpse = clone ::Const.Corpse;
			corpse.CorpseName = this.getName();
			corpse.IsResurrectable = false;
			corpse.IsConsumable = _fatalityType != ::Const.FatalityType.Unconscious;
			corpse.IsHeadAttached = _fatalityType != ::Const.FatalityType.Decapitated;
			corpse.Items = _fatalityType != ::Const.FatalityType.Unconscious ? this.getItems() : null;
			corpse.Armor = this.m.BaseProperties.Armor;
			corpse.Tile = _tile;
			corpse.Value = 10.0;
			corpse.IsPlayer = true;
			_tile.Properties.set("Corpse", corpse);
			::Tactical.Entities.addCorpse(_tile);

			if (_fatalityType == ::Const.FatalityType.Unconscious)
				return;

			if (::Math.rand(1, 100) <= 66)
				::new("scripts/items/supplies/strange_meat_item").drop(_tile);

			local n = 1 + (::Math.rand(1, 100) <= ::World.Assets.getExtraLootChance() ? 1 : 0);

			for( local i = 0; i < n; ++i )
			{
				local r = ::Math.rand(1, 100);

				if (r <= 33)
					::new("scripts/items/misc/legend_basilisk_feathers_item").drop(_tile);
				else if (r <= 66)
					::new("scripts/items/loot/legend_basilisk_talon_item").drop(_tile);
				else
					::new("scripts/items/misc/legend_basilisk_eye_item").drop(_tile);
			}
		}
	}

	function onAfterFactionChanged()
	{
		local flip = this.isAlliedWithPlayer();
		this.getSprite("body").setHorizontalFlipping(flip);
		this.getSprite("head").setHorizontalFlipping(flip);
		this.getSprite("injury").setHorizontalFlipping(flip);

		this.nggh_mod_player_beast.onAfterFactionChanged();
	}

	function onInit()
	{
		this.nggh_mod_player_beast.onInit();
		local b = this.m.BaseProperties;
		b.IsImmuneToDisarm = true;
		b.IsImmuneToPoison = true;

		this.m.ActionPoints = b.ActionPoints;
		this.m.CurrentProperties = clone b;
		this.m.ActionPointCosts = ::Const.DefaultMovementAPCost;
		this.m.FatigueCosts = ::Const.DefaultMovementFatigueCost;

		this.addSprite("head");
		local injury = this.addSprite("injury");
		injury.Visible = false;

		this.addDefaultStatusSprites();
		this.getSprite("status_rooted").Scale = 0.65;
		this.setSpriteOffset("status_rooted", ::createVec(-10, 16));
		this.setSpriteOffset("status_stunned", ::createVec(0, 10));
		this.setSpriteOffset("arrow", ::createVec(0, 10));
	}

	function onAppearanceChanged( _appearance, _setDirty = true )
	{
		// hide accessory sprite
		_appearance.Accessory = "";
		this.nggh_mod_player_beast.onAppearanceChanged(_appearance, _setDirty);
	}

	function setStartValuesEx( _isElite = false, _type = null )
	{
		local b = this.m.BaseProperties;
		local type = _type != null ? _type : ::Const.EntityType.LegendBasiliskDrone;
		local body = this.getSprite("body");
		local head = this.getSprite("head");
		local injury = this.getSprite("injury");

		switch (type)
		{
		case ::Const.EntityType.LegendBasiliskSentry:
			b.setValues(::Const.Tactical.Actor.LegendBasiliskSentry);
			body.setBrush("basilisk_sentry_01");
			head.setBrush("basilisk_sentry_head_01");
			injury.setBrush("basilisk_sentry_01_injured");
			break;

		case ::Const.EntityType.LegendBasiliskDroneLow:
			b.setValues(::Const.Tactical.Actor.LegendBasiliskDroneLow);
			body.setBrush("basilisk_drone_01");
			head.setBrush("basilisk_drone_head_01");
			injury.setBrush("basilisk_drone_01_injured");
			break;

		default:
			type = ::Const.EntityType.LegendBasiliskDrone;
			b.setValues(::Const.Tactical.Actor.LegendBasiliskDrone);
			body.setBrush("basilisk_drone_01");
			head.setBrush("basilisk_drone_head_01");
			injury.setBrush("basilisk_drone_01_injured");
		}

		b.IsImmuneToDisarm = true;
		b.IsImmuneToPoison = true;
		this.m.CurrentProperties = clone b;

		body.varySaturation(0.1);
		body.varyColor(0.09, 0.09, 0.09);
		head.Color = body.Color;
		head.Saturation = body.Saturation;
		injury.Visible = false;
		this.getSprite("status_rooted").Scale = 0.65;
		this.setSpriteOffset("status_rooted", ::createVec(-10, 16));
		this.addDefaultBackground(type, _isElite);
		this.setScenarioValues(type, _isElite);
	}

	function getPossibleSprites( _layer )
	{
		switch (_layer)
		{
		case "body":
			return [
				"basilisk_drone_01",
				"basilisk_sentry_01",
			];

		case "head":
			return [
				"basilisk_drone_head_01",
				"basilisk_sentry_head_01",
			];
		}

		return [];
	}

	function updateVariant()
	{
		local app = this.getItems().getAppearance();
		app.Body = this.getSprite("body").getBrush().Name;
		app.Corpse = app.Body + "_dead";

		local b = this.m.BaseProperties;
		b.DailyFood = this.isLow() ? 4 : 5;
	}

});
