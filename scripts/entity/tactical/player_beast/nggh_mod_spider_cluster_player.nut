this.nggh_mod_spider_cluster_player <- ::inherit("scripts/entity/tactical/nggh_mod_player_beast", {
	m = {
		DistortTargetA = null,
		DistortTargetPrevA = ::createVec(0, 0),
		DistortAnimationStartTimeA = 0,
		Size = 1.0,
		IsFlipping = false
	},

	function getStrengthMult()
	{
		return 0.5;
	}

	function getHitpointsPerVeteranLevel()
	{
		return ::Math.rand(1, 2);
	}

	function getSize()
	{
		return this.m.Size;
	}

	function setSize( _s , _update = true )
	{
		this.m.Size = _s;
		this.m.DecapitateBloodAmount = _s * 0.75;
		this.getSprite("body").Scale = _s;
		this.getSprite("injury").Scale = _s;
		this.getSprite("status_rooted").Scale = _s * 0.65;
		this.getSprite("status_rooted_back").Scale = _s * 0.65;
		local offset = ::createVec(0, -10.0 * (1.0 - _s));
		this.setSpriteOffset("body", offset);
		this.setSpriteOffset("injury", offset);
		this.setSpriteOffset("status_rooted", ::createVec(7, 10 - 10.0 * (1.0 - _s)));
		this.setSpriteOffset("status_rooted_back", ::createVec(7, 10 - 10.0 * (1.0 - _s)));

		if (_update)
			this.setDirty(true);
	}

	function create()
	{
		this.nggh_mod_player_beast.create();
		this.m.BloodType = ::Const.BloodType.Green;
		this.m.BloodSplatterOffset = ::createVec(0, 0);
		this.m.DecapitateSplatterOffset = ::createVec(20, -15);
		this.m.DecapitateBloodAmount = 1.0;
		this.m.SignaturePerks = ["Pathfinder", "Backstabber", "LegendPoisonImmunity"];
		this.m.ExcludedTraits = ::Const.Nggh_ExcludedTraits.SpiderCluster;
		this.m.AttributesLevelUp = ::Const.Nggh_AttributesLevelUp.SpiderCluster;
		this.m.BonusHealthRecoverMult = 0.75;
		this.m.AttributesMax = {
			Hitpoints = 200,
			Bravery = 150,
			Fatigue = 250,
			Initiative = 350,
			MeleeSkill = 110,
			RangedSkill = 50,
			MeleeDefense = 100,
			RangedDefense = 150,
		};
		this.m.ExcludedInjuries = [
			"injury.fractured_hand",
			"injury.crushed_finger",
			"injury.fractured_elbow",
			"injury.smashed_hand",
			"injury.broken_arm",
			"injury.cut_arm_sinew",
			"injury.cut_arm",
			"injury.split_hand",
			"injury.pierced_hand",
			"injury.pierced_arm_muscles",
			"injury.burnt_hands"
		];
		this.m.Sound[::Const.Sound.ActorEvent.DamageReceived] = ::Legends.S.setSounds("sounds/enemies/dlc2/giant_spider_hurt", 7);
		this.m.Sound[::Const.Sound.ActorEvent.Death] = ::Legends.S.setSounds("sounds/enemies/dlc2/giant_spider_death", 8);
		this.m.Sound[::Const.Sound.ActorEvent.Flee] = ::Legends.S.setSounds("sounds/enemies/dlc2/giant_spider_flee", 4);
		this.m.Sound[::Const.Sound.ActorEvent.Idle] = ::Legends.S.setSounds("sounds/enemies/dlc2/giant_spider_idle", 16);
		this.m.Sound[::Const.Sound.ActorEvent.Move] = this.m.Sound[::Const.Sound.ActorEvent.Idle];
		this.m.SoundVolume[::Const.Sound.ActorEvent.Move] = 0.7;
		this.m.SoundVolume[::Const.Sound.ActorEvent.Idle] = 2.0;
		this.m.SoundPitch = ::Math.rand(105, 120) * 0.01;
		this.m.Flags.add("regen_armor");
		this.m.Flags.add("spider");

		// can't equip anything but accessories
		local items = this.getItems();
		items.getData()[::Const.ItemSlot.Offhand][0] = -1;
		items.getData()[::Const.ItemSlot.Mainhand][0] = -1;
		items.getData()[::Const.ItemSlot.Body][0] = -1;
		items.getData()[::Const.ItemSlot.Head][0] = -1;
		items.getData()[::Const.ItemSlot.Ammo][0] = -1;
	}

	function playSound( _type, _volume, _pitch = 1.0 )
	{
		if (_type == ::Const.Sound.ActorEvent.Move && ::Math.rand(1, 100) <= 33)
			return;

		this.nggh_mod_player_beast.playSound(_type, _volume, _pitch);
	}

	function onDeath( _killer, _skill, _tile, _fatalityType )
	{
		this.nggh_mod_player_beast.onDeath(_killer, _skill, _tile, _fatalityType);
		local flip = this.m.IsCorpseFlipped;

		if (_tile != null) {
			local body = this.getSprite("body");
			local decal = _tile.spawnDetail("bust_spider_cluster_body_01_dead", ::Const.Tactical.DetailFlag.Corpse, flip);
			decal.Color = body.Color;
			decal.Saturation = body.Saturation;
			decal.Scale = 0.9 * this.m.Size;

			this.spawnTerrainDropdownEffect(_tile);
			this.spawnFlies(_tile);
			local corpse = clone ::Const.Corpse;
			corpse.CorpseName = this.getName();
			corpse.IsResurrectable = false;
			corpse.IsConsumable = false;
			corpse.IsHeadAttached = true;
			corpse.Items = _fatalityType != ::Const.FatalityType.Unconscious ? this.getItems() : null;
			corpse.Armor = this.m.BaseProperties.Armor;
			corpse.Tile = _tile;
			corpse.Value = 2.0;
			corpse.IsPlayer = true;
			_tile.Properties.set("Corpse", corpse);
			::Tactical.Entities.addCorpse(_tile);

			if (_fatalityType == ::Const.FatalityType.Unconscious)
				return;

			if (::Math.rand(1, 100) <= 30)
				::new("scripts/items/misc/poison_gland_item").drop(_tile);
		}
	}

	function onDamageReceived( _attacker, _skill, _hitInfo )
	{
		_hitInfo.BodyPart = ::Const.BodyPart.Body;
		return this.nggh_mod_player_beast.onDamageReceived(_attacker, _skill, _hitInfo);
	}

	function hasZoneOfControl()
	{
		return false;
	}

	function onBeforeCombatStarted()
	{
		this.setRenderCallbackEnabled(true);
	}

	function onCombatFinished()
	{
		this.m.DistortTargetA = null;
		this.m.DistortTargetPrevA = ::createVec(0, 0);
		this.m.DistortAnimationStartTimeA = 0;
		this.m.IsFlipping = false;
		this.setRenderCallbackEnabled(false);
		this.nggh_mod_player_beast.onCombatFinished();
	}

	function onAfterFactionChanged()
	{
		local flip = this.isAlliedWithPlayer();
		this.getSprite("body").setHorizontalFlipping(flip);
		this.getSprite("injury").setHorizontalFlipping(flip);

		this.nggh_mod_player_beast.onAfterFactionChanged();
	}

	function onInit()
	{
		this.nggh_mod_player_beast.onInit();
		local b = this.getBaseProperties();
		b.IsAffectedByNight = false;
		b.IsImmuneToPoison = true;
		b.IsImmuneToDisarm = true;
		b.IsAffectedByFreshInjuries = false;

		this.m.ActionPoints = b.ActionPoints;
		this.m.CurrentProperties = clone b;
		this.m.MaxTraversibleLevels = 3;
		this.m.ActionPointCosts = ::Const.DefaultMovementAPCost;
		this.m.FatigueCosts = ::Const.DefaultMovementFatigueCost;

		local injury = this.addSprite("injury");
		injury.Visible = false;

		this.addDefaultStatusSprites();
		this.getSprite("status_rooted").Scale = 0.65;
		this.setSpriteOffset("status_rooted", ::createVec(7, 10));
		this.setSpriteOffset("status_stunned", ::createVec(0, -20));
		this.setSpriteOffset("arrow", ::createVec(0, -20));
	}

	function onAppearanceChanged( _appearance, _setDirty = true )
	{
		// hide accessory sprite
		_appearance.Accessory = "";
		this.nggh_mod_player_beast.onAppearanceChanged(_appearance, _setDirty);
		this.setAlwaysApplySpriteOffset(true);
	}

	function setStartValuesEx( _isElite = false, _size = 0.0 )
	{
		local b = this.m.BaseProperties;
		local type = ::Const.EntityType.LegendSpiderCluster;
		local body = this.getSprite("body");
		local injury = this.getSprite("injury");

		if (_size == 0.0)
			_size = ::Math.rand(70, 90) * 0.01;

		b.setValues(::Const.Tactical.Actor.LegendSpiderCluster);
		b.IsAffectedByNight = false;
		b.IsImmuneToPoison = true;
		b.IsImmuneToDisarm = true;
		b.IsAffectedByFreshInjuries = false;
		this.m.CurrentProperties = clone b;

		body.setBrush("bust_spider_cluster_body_01");
		injury.setBrush("bust_spider_cluster_body_01_wounded");

		if (::Math.rand(0, 100) < 90)
			body.varySaturation(0.3);

		if (::Math.rand(0, 100) < 90)
			body.varyColor(0.1, 0.1, 0.1);

		if (::Math.rand(0, 100) < 90)
			body.varyBrightness(0.1);

		injury.Visible = false;
		this.addDefaultBackground(type, _isElite);
		this.setSize(_size, false);
		this.setScenarioValues(type, _isElite);
	}

	function onRender()
	{
		this.nggh_mod_player_beast.onRender();

		if (this.m.DistortTargetA == null) {
			this.m.DistortTargetA = this.m.IsFlipping ? ::createVec(0, 1.0 * this.m.Size) : ::createVec(0, -1.0 * this.m.Size);
			this.m.DistortAnimationStartTimeA = ::Time.getVirtualTimeF() - ::Math.rand(10, 100) * 0.01;
		}

		this.moveSpriteOffset("injury", this.m.DistortTargetPrevA, this.m.DistortTargetA, 1.0, this.m.DistortAnimationStartTimeA);

		if (this.moveSpriteOffset("body", this.m.DistortTargetPrevA, this.m.DistortTargetA, 1.0, this.m.DistortAnimationStartTimeA)) {
			this.m.DistortAnimationStartTimeA = ::Time.getVirtualTimeF();
			this.m.DistortTargetPrevA = this.m.DistortTargetA;
			this.m.DistortTargetA = this.m.IsFlipping ? ::createVec(0, 1.0 * this.m.Size) : ::createVec(0, -1.0 * this.m.Size);
			this.m.IsFlipping = !this.m.IsFlipping;
		}
	}

	function getBarberSpriteChange()
	{
		return [
			"body",
		];
	}

	function getPossibleSprites( _layer )
	{
		switch (_layer)
		{
		case "body":
			return [
				"bust_spider_cluster_body_01",
			];
		}

		return [];
	}

	function updateVariant()
	{
		local app = this.getItems().getAppearance();
		app.Body = this.getSprite("body").getBrush().Name;
		app.Corpse = "bust_spider_cluster_body_01_dead";

		local b = this.m.BaseProperties;
		b.DailyFood = 1;
	}

	function onSerialize( _out )
	{
		this.nggh_mod_player_beast.onSerialize(_out);
		_out.writeF32(this.m.Size);
	}

	function onDeserialize( _in )
	{
		this.nggh_mod_player_beast.onDeserialize(_in);
		this.m.Size = _in.readF32();
		this.setSize(this.m.Size);
	}

});
