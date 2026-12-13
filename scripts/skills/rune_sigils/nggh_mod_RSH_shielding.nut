nggh_mod_RSH_shielding <- ::inherit("scripts/skills/skill", {
	m = {
		Hits = 0,
		HitsMax = 1,
		IsForceEnabled = false
	},

	function getHitsMax()
	{
		local item = this.getItem();
		return item != null ? ::Math.max(1, item.getRuneBonus1()) : m.HitsMax;
	}

	function create()
	{
		::Legends.Effects.onCreate(this, ::Legends.Effect.NgGHRshShielding);
		m.Description = ::Nggh_MagicConcept.Strings.nggh_mod_RSH_shielding.Description;
		m.Icon = "skills/nggh_effect_mc_02.png";
		m.IconMini = "effect_mc_02_mini";
		m.Overlay = "effect_mc_02";
		m.Type = ::Const.SkillType.StatusEffect;
		m.Order = ::Const.SkillOrder.VeryLast;
		m.IsActive = false;
		m.IsSerialized = false;
	}

	function getTooltip()
	{
		return [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			},
			{
				id = 7,
				type = "progressbar",
				icon = "ui/icons/sturdiness.png",
				value = m.Hits,
				valueMax = this.getHitsMax(),
				text = "" + m.Hits + " / " + this.getHitsMax() + "",
				style = "armor-body-slim"
			},
			{
				id = 10,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_RSH_shielding.Tooltip2, m.Hits)
			}
		];
	}

	function isHidden()
	{
		if (m.IsForceEnabled)
			return false;

		return getContainer().getActor().getArmor(::Const.BodyPart.Head) <= 0;
	}

	function isActivated()
	{
		return !this.isHidden() && m.Hits > 0;
	}
	
	function onAfterUpdate( _properties )
	{
		if (this.isActivated())
		{
			_properties.IsImmuneToBleeding = true;
			_properties.IsImmuneToPoison = true;
			_properties.IsImmuneToStun = true;
			_properties.RangedDefense -= 10;
		}
	}
	
	function onBeforeDamageReceived( _attacker, _skill, _hitInfo, _properties )
	{
		if (!this.isActivated() || (_hitInfo.DamageRegular == 0 && _hitInfo.DamageArmor == 0))
			return;

		this.spawnIcon("status_effect_322a", this.getContainer().getActor().getTile());
		this.spawnEffect();
		_properties.DamageReceivedTotalMult = 0.0;
		_hitInfo.DamageRegular = 0;
		_hitInfo.DamageArmor = 0;
		_hitInfo.DamageFatigue = 0;
		_hitInfo.DamageDirect = 0.0;
		--m.Hits;
		::Tactical.EventLog.log(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_RSH_shielding.Log4, this.getName(), m.Hits));

		if (m.Hits <= 0)
			::Tactical.EventLog.log(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_RSH_shielding.Log2, this.getName()));
	}
	
	function spawnEffect()
	{
		local owntile = this.getContainer().getActor().getTile();
		
		local effect = {
			Delay = 0,
			Quantity = 12,
			LifeTimeQuantity = 12,
			SpawnRate = 100,
			Brushes = [
				"bust_lich_aura_01"
			],
			Stages = [
				{
					LifeTimeMin = 1.0,
					LifeTimeMax = 1.0,
					ColorMin = ::createColor("ffffff5f"),
					ColorMax = ::createColor("ffffff5f"),
					ScaleMin = 1.0,
					ScaleMax = 1.0,
					RotationMin = 0,
					RotationMax = 0,
					VelocityMin = 80,
					VelocityMax = 100,
					DirectionMin = ::createVec(-1.0, -1.0),
					DirectionMax = ::createVec(1.0, 1.0),
					SpawnOffsetMin = ::createVec(-10, -10),
					SpawnOffsetMax = ::createVec(10, 10),
					ForceMin = ::createVec(0, 0),
					ForceMax = ::createVec(0, 0)
				},
				{
					LifeTimeMin = 1.0,
					LifeTimeMax = 1.0,
					ColorMin = ::createColor("ffffff2f"),
					ColorMax = ::createColor("ffffff2f"),
					ScaleMin = 0.9,
					ScaleMax = 0.9,
					RotationMin = 0,
					RotationMax = 0,
					VelocityMin = 80,
					VelocityMax = 100,
					DirectionMin = ::createVec(-1.0, -1.0),
					DirectionMax = ::createVec(1.0, 1.0),
					ForceMin = ::createVec(0, 0),
					ForceMax = ::createVec(0, 0)
				},
				{
					LifeTimeMin = 0.1,
					LifeTimeMax = 0.1,
					ColorMin = ::createColor("ffffff00"),
					ColorMax = ::createColor("ffffff00"),
					ScaleMin = 0.1,
					ScaleMax = 0.1,
					RotationMin = 0,
					RotationMax = 0,
					VelocityMin = 80,
					VelocityMax = 100,
					DirectionMin = ::createVec(-1.0, -1.0),
					DirectionMax = ::createVec(1.0, 1.0),
					ForceMin = ::createVec(0, 0),
					ForceMax = ::createVec(0, 0)
				}
			]
		};
		::Tactical.spawnParticleEffect(false, effect.Brushes, owntile, effect.Delay, effect.Quantity, effect.LifeTimeQuantity, effect.SpawnRate, effect.Stages, ::createVec(0, 40));
	}

	function onAdded()
	{
		m.Hits = this.getHitsMax();
	}

	function onCombatStarted()
	{
		m.Hits = this.getHitsMax();
	}
	
	function onCombatFinished()
	{
		m.Hits = this.getHitsMax();
	}

});
