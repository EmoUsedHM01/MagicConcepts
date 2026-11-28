this.nggh_mod_named_redback_dagger <- ::inherit("scripts/items/weapons/named/named_weapon", {
	m = {},
	function create()
	{
		this.named_weapon.create();
		this.m.SoundOnUse <- ::Legends.S.setSounds("sounds/combat/puncture", 3);
		this.m.SoundOnHit <- ::Legends.S.setSounds("sounds/combat/puncture_hit", 3);
		this.m.ID = "weapon.nggh_named_redback_dagger";
		this.m.NameList = ::Const.Strings.DaggerNames;
		this.m.Description = ::Nggh_MagicConcept.Strings.nggh_mod_named_redback_dagger.Description;
		this.m.IconLarge = "weapons/melee/legend_redback_dagger.png";
		this.m.Icon = "weapons/melee/legend_redback_dagger_70x70.png";
		this.m.WeaponType = ::Const.Items.WeaponType.Dagger;
		this.m.SlotType = ::Const.ItemSlot.Mainhand;
		this.m.ItemType = ::Const.Items.ItemType.Named | ::Const.Items.ItemType.Weapon | ::Const.Items.ItemType.MeleeWeapon | ::Const.Items.ItemType.OneHanded;
		this.m.IsDoubleGrippable = true;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_legend_redback_dagger";
		this.m.Condition = 70.0;
		this.m.ConditionMax = 70.0;
		this.m.Value = 6000;
		this.m.Ammo = 8;
		this.m.AmmoMax = 8;
		this.m.AmmoCost = 1;
		this.m.RegularDamage = 26;
		this.m.RegularDamageMax = 52;
		this.m.ArmorDamageMult = 0.7;
		this.m.DirectDamageMult = 0.2;
		this.m.StaminaModifier = -1;
		this.randomizeValues();
	}

	function createRandomName()
	{
		return ::MSU.Array.rand(::Const.Strings.SpiderNames);
	}

	function setName( _name )
	{
		this.m.Name = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_named_redback_dagger.Name, _name, ::MSU.Array.rand(this.m.NameList));
	}

	function getIconOverlay()
	{
		local L = ["layers/named_icon_glow.png", this.m.Icon];

		if (this.isRuned())
			L.push("layers/glow_runed_icon.png");

		return L;
	}

	function getIconLargeOverlay()
	{
		local L = ["layers/named_inventory_glow.png", this.m.IconLarge];

		if (this.isRuned())
			L.push("layers/glow_runed_inventory.png");

		return L;
	}

	function getAmmo()
	{
		return this.m.Ammo;
	}

	function getAmmoMax()
	{
		return this.m.AmmoMax;
	}

	function getTooltip()
	{
		local result = this.named_weapon.getTooltip();
		result.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Nggh_MagicConcept.Strings.nggh_mod_named_redback_dagger.Tooltip1
		});
		result.push({
			id = 7,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Nggh_MagicConcept.Strings.nggh_mod_named_redback_dagger.Tooltip2
		});
		return result;
	}

	function onEquip()
	{
		this.named_weapon.onEquip();
		::Legends.Actives.grant(this, ::Legends.Active.LegendBackstab);
		::Legends.Actives.grant(this, ::Legends.Active.Puncture);
		::Legends.Actives.grant(this, ::Legends.Active.LegendThrowKnife);
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (_skill != null && _skill.getID() == ::Legends.Actives.getID(::Legends.Active.Puncture) && _targetEntity != null && _targetEntity.getCurrentProperties().IsRooted)
			_properties.DamageRegularMult *= 1.33;
	}

	function spawnIcon( _brush, _tile )
	{
		if (!_tile.IsVisibleForPlayer)
			return;

		::Tactical.spawnIconEffect(_brush, _tile, ::Const.Tactical.Settings.SkillIconOffsetX, ::Const.Tactical.Settings.SkillIconOffsetY, ::Const.Tactical.Settings.SkillIconScale, ::Const.Tactical.Settings.SkillIconFadeInDuration, ::Const.Tactical.Settings.SkillIconStayDuration, ::Const.Tactical.Settings.SkillIconFadeOutDuration, ::Const.Tactical.Settings.SkillIconMovement);
	}

	function onDamageDealt( _target, _skill, _hitInfo )
	{
		this.named_weapon.onDamageDealt(_target, _skill, _hitInfo);

		if (_target.getCurrentProperties().IsImmuneToPoison || _hitInfo.DamageInflictedHitpoints <= ::Const.Combat.PoisonEffectMinDamage || _target.getHitpoints() <= 0 || !_target.isAlive())
			return;

		if (!_target.isHiddenToPlayer())
		{
			if (this.m.SoundOnUse.len() != 0)
				::Sound.play(this.m.SoundOnUse[::Math.rand(0, this.m.SoundOnUse.len() - 1)], ::Const.Sound.Volume.RacialEffect * 1.5, _target.getPos());

			::Tactical.EventLog.log(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_named_redback_dagger.Log, ::Const.UI.getColorizedEntityName(_target)));
		}

		this.spawnIcon("status_effect_54", _target.getTile());
		local poison = ::Legends.Effects.get(_target, ::Legends.Effect.LegendRedbackSpiderPoison);
		local actor = this.getContainer().getActor();

		if (poison == null)
		{
			::Legends.Effects.grant(_target, ::Legends.Effect.LegendRedbackSpiderPoison, function ( _effect ) {
				if (actor.getFaction() == ::Const.Faction.Player)
					_effect.setActor(actor);
			}.bindenv(this));
		}
		else
		{
			if (actor.getFaction() == ::Const.Faction.Player)
				poison.setActor(actor);

			poison.resetTime();
		}
	}

});
