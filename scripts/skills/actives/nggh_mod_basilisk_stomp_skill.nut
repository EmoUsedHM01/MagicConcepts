this.nggh_mod_basilisk_stomp_skill <- ::inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "actives.nggh_basilisk_stomp";
		this.m.Name = ::Nggh_MagicConcept.Strings.nggh_mod_basilisk_stomp_skill.Name;
		this.m.Description = ::Nggh_MagicConcept.Strings.nggh_mod_basilisk_stomp_skill.Description;
		this.m.KilledString = ::Nggh_MagicConcept.Strings.nggh_mod_basilisk_stomp_skill.KilledString;
		this.m.Icon = "skills/nggh_active_basilisk_stomp.png";
		this.m.IconDisabled = "skills/nggh_active_basilisk_stomp_sw.png";
		this.m.Overlay = "active_basilisk_stomp";
		this.m.SoundOnUse = ::Legends.S.setSounds("sounds/combat/hammer_strike", 3);
		this.m.SoundOnHit = [
			"sounds/combat/knockback_hit_01.wav",
			"sounds/combat/knockback_hit_02.wav",
			"sounds/combat/knockback_hit_03.wav"
		];
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.OffensiveTargeted;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsStacking = false;
		this.m.IsAttack = true;
		this.m.InjuriesOnBody = ::Const.Injury.BluntBody;
		this.m.InjuriesOnHead = ::Const.Injury.BluntHead;
		this.m.DirectDamageMult = 0.4;
		this.m.ActionPointCost = 6;
		this.m.FatigueCost = 25;
		this.m.MinRange = 1;
		this.m.MaxRange = 1;
		this.m.ChanceDecapitate = 0;
		this.m.ChanceDisembowel = 0;
		this.m.ChanceSmash = 50;
	}

	function getTooltip()
	{
		local tooltip = this.getDefaultTooltip();
		local s = ::Nggh_MagicConcept.Strings.nggh_mod_basilisk_stomp_skill;
		tooltip.extend([
			{
				id = 7,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(s.Tooltip1, ::Const.UI.Color.PositiveValue)
			},
			{
				id = 8,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(s.Tooltip2, ::Const.UI.Color.NegativeValue)
			}
		]);
		return tooltip;
	}

	function getKnockBackTile( _userTile, _targetTile )
	{
		local target = _targetTile.getEntity();

		if (target == null || target.getCurrentProperties().IsImmuneToKnockBackAndGrab || target.getCurrentProperties().IsRooted)
			return null;

		return this.skill.getForcedMovementDestinationTile(_userTile, _targetTile);
	}

	function onTargetSelected( _targetTile )
	{
		local knockToTile = this.getKnockBackTile(this.getContainer().getActor().getTile(), _targetTile);

		if (knockToTile != null)
			::Tactical.getHighlighter().addOverlayIcon("mortar_target_02", knockToTile, knockToTile.Pos.X, knockToTile.Pos.Y);
	}

	function onUse( _user, _targetTile )
	{
		local target = _targetTile.getEntity();
		this.spawnAttackEffect(_targetTile, ::Const.Tactical.AttackEffectBash);
		local success = this.attackEntity(_user, target);

		if (!success || ::Legends.S.isEntityNullOrDead(target) || ::Legends.S.isEntityNullOrDead(_user))
			return success;

		local active = ::Tactical.TurnSequenceBar.getActiveEntity();

		if (active == null || active.getID() != _user.getID())
			return success;

		local knockToTile = this.getKnockBackTile(_user.getTile(), _targetTile);

		if (knockToTile == null)
			return success;

		local skills = target.getSkills();
		skills.removeByID("effects.shieldwall");
		skills.removeByID("effects.spearwall");
		skills.removeByID("effects.riposte");

		if (this.m.SoundOnHit.len() != 0)
			::Sound.play(this.m.SoundOnHit[::Math.rand(0, this.m.SoundOnHit.len() - 1)], ::Const.Sound.Volume.Skill, _user.getPos());

		if (!_user.isHiddenToPlayer() && (_targetTile.IsVisibleForPlayer || knockToTile.IsVisibleForPlayer))
			::Tactical.EventLog.log(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_basilisk_stomp_skill.Log, ::Const.UI.getColorizedEntityName(_user), ::Const.UI.getColorizedEntityName(target)));

		::Tactical.State.handleInvoluntaryMovement(target, _user, _targetTile, knockToTile, this, null, this.onFollow);
		return success;
	}

	function onFollow( _tag )
	{
		if (::Legends.S.isEntityNullOrDead(_tag.Actor) || !_tag.TargetTile.IsEmpty)
			return;

		_tag.Actor.setCurrentMovementType(::Const.Tactical.MovementType.Default);
		::Tactical.getNavigator().teleport(_tag.Actor, _tag.TargetTile, null, null, false);
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (_skill != this)
			return;

		_properties.DamageRegularMin += 30;
		_properties.DamageRegularMax += 50;
		_properties.DamageArmorMult *= 1.25;
		_properties.HitChance[::Const.BodyPart.Head] = 0;
	}

});
