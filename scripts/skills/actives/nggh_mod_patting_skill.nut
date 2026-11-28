this.nggh_mod_patting_skill <- ::inherit("scripts/skills/skill", {
	m = {
		StunChance = 33,
		Count = 0,
		Hit = 0,
		Kill = 0,
	},
	function setStunChance( _c )
	{
		this.m.StunChance = _c;
	}

	function create()
	{
		this.m.ID = "actives.patting";
		this.m.Name = ::Nggh_MagicConcept.Strings.nggh_mod_patting_skill.Name;
		this.m.Description = ::Nggh_MagicConcept.Strings.nggh_mod_patting_skill.Description;
		this.m.Icon = "skills/nggh_patting_skill.png";
		this.m.IconDisabled = "skills/nggh_patting_skill_sw.png";
		this.m.Overlay = "patting_skill";
		this.m.SoundOnUse = ::Const.Sound.JesterImpact;
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.OffensiveTargeted + 2;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsStacking = false;
		this.m.IsAttack = true;
		this.m.IsIgnoredAsAOO = false;
		this.m.DirectDamageMult = 0.5;
		this.m.ActionPointCost = 4;
		this.m.FatigueCost = 10;
		this.m.MinRange = 1;
		this.m.MaxRange = 1;
		this.m.ChanceDecapitate = 0;
		this.m.ChanceDisembowel = 0;
		this.m.ChanceSmash = 100;
	}

	function getTooltip()
	{
		local ret = getDefaultTooltip();
		
		ret.push({
			id = 9,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_patting_skill.Tooltip1, ::Const.UI.Color.PositiveValue)
		});
		
		if (this.getContainer().getActor().getCurrentProperties().IsSpecializedInHammers)
			ret.push({
				id = 7,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_patting_skill.Tooltip2, ::Const.UI.Color.PositiveValue)
			});
		else
			ret.push({
				id = 7,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_patting_skill.Tooltip3, ::Const.UI.Color.PositiveValue, this.m.StunChance)
			});

		return ret;
	}

	function onAfterUpdate( _properties )
	{
		this.m.FatigueCostMult = _properties.IsSpecializedInHammers ? ::Const.Combat.WeaponSpecFatigueMult : 1.0;
	}

	function use( _targetTile , _forFree = false )
	{
		if (getContainer().getActor().getFlags().has("luft"))
			::Nggh_MagicConcept.spawnQuote("luft_pet_quote_" + ::Math.rand(1, 5), getContainer().getActor().getTile());
		
		return skill.use(_targetTile, _forFree);
	}

	function onUse( _user, _targetTile )
	{
		++this.m.Count;
		this.spawnAttackEffect(_targetTile, ::Const.AttackEffectPetting);
		local success = this.attackEntity(_user, _targetTile.getEntity());

		if (!_user.isAlive() || _user.isDying())
			return success;
		
		if (success && _targetTile.IsOccupiedByActor && _targetTile.getEntity().isAlive()) {
			local target = _targetTile.getEntity();
			local chance = _user.getCurrentProperties().IsSpecializedInHammers ? 50 : this.m.StunChance;
			target.checkMorale(1, 0, ::Const.MoraleCheckType.Default);

			if (::Math.rand(1, 100) <= chance) {
				target.getSkills().add(::new("scripts/skills/effects/distracted_effect"));

				if (!_user.isHiddenToPlayer() && (_targetTile.IsVisibleForPlayer))
					::Tactical.EventLog.log(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_patting_skill.Log, ::Const.UI.getColorizedEntityName(_targetTile.getEntity())));
			}
		}

		return success;
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (_skill == this)
		{
			local size = this.getContainer().getActor().getSize();
			_properties.DamageRegularMin = 10 + 15 * size;
			_properties.DamageRegularMax = 20 + 15 * size;
			_properties.DamageArmorMult = 0.5;
			_properties.DamageDirectAdd += 0.2;
			_properties.HitChance[::Const.BodyPart.Head] += 100.0;
			
			if (_properties.IsSpecializedInHammers)
				_properties.DamageTotalMult *= 1.5;
		}
	}

	function onCombatStarted()
	{
		this.m.Count = 0;
		this.m.Hit = 0;
		this.m.Kill = 0;
	}

	function onCombatFinished()
	{
		local actor = this.getContainer().getActor();

		if (this.m.Hit == 0 && this.m.Count > 0)
			actor.worsenMood(1.0, ::Nggh_MagicConcept.Strings.nggh_mod_patting_skill.Text1);
		else if (this.m.Hit == 0)
			actor.worsenMood(0.2, ::Nggh_MagicConcept.Strings.nggh_mod_patting_skill.Text2);
		else
			actor.improveMood(0.2, ::Nggh_MagicConcept.Strings.nggh_mod_patting_skill.Text3);

		if (this.m.Kill != 0)
			actor.improveMood(0.2, ::Nggh_MagicConcept.Strings.nggh_mod_patting_skill.Text4);
	}

	function onTargetHit( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		if (_skill == this)
			++this.m.Hit;
	}

	function onTargetKilled( _targetEntity, _skill )
	{
		if (_skill = this)
			++this.m.Kill;
	}

});

