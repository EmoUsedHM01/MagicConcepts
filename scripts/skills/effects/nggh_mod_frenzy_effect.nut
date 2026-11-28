this.nggh_mod_frenzy_effect <- ::inherit("scripts/skills/skill", {
	m = {
		TurnsLeft = 2,
		SkillCount = 0,
		LastTargetID = 0,
		IsCombatOver = false,
	},
	function create()
	{
		this.m.ID = "effects.frenzy";
		this.m.Name = ::Nggh_MagicConcept.Strings.nggh_mod_frenzy_effect.Name;
		this.m.Icon = "ui/perks/nggh_perk_madden.png";
		this.m.IconMini = "perk_madden_mini";
		this.m.Overlay = "perk_madden";
		this.m.Type = ::Const.SkillType.StatusEffect;
		this.m.IsActive = false;
		this.m.IsRemovedAfterBattle = true;
	}

	function getDescription()
	{
		return ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_frenzy_effect.Text, ::Const.UI.Color.PositiveValue, this.m.TurnsLeft);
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
				id = 6,
				type = "text",
				icon = "ui/icons/regular_damage.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_frenzy_effect.Tooltip1, ::Const.UI.Color.PositiveValue)
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/melee_skill.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_frenzy_effect.Tooltip2, ::Const.UI.Color.PositiveValue)
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/initiative.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_frenzy_effect.Tooltip3, ::Const.UI.Color.PositiveValue)
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/melee_defense.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_frenzy_effect.Tooltip4, ::Const.UI.Color.NegativeValue)
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_frenzy_effect.Tooltip5, ::Const.UI.Color.PositiveValue)
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_frenzy_effect.Tooltip6, ::Const.UI.Color.PositiveValue)
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.Strings.nggh_mod_frenzy_effect.Tooltip7
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.Strings.nggh_mod_frenzy_effect.Tooltip8
			},
		];
	}

	function onUpdate( _properties )
	{
		_properties.AdditionalActionPointCost -= 1;
		_properties.FatalityChanceMult *= 10000.0;
		_properties.MeleeDamageMult *= 1.15;
		_properties.MeleeSkillMult *= 1.15;
		_properties.InitiativeMult *= 1.5;
		_properties.MeleeDefenseMult *= 0.5;
		_properties.TargetAttractionMult *= 1.15;
		_properties.IsImmuneToKnockBackAndGrab = true;
		_properties.IsImmuneToStun = true;
	}

	function onTargetHit( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		this.applyOverwhelmed(_targetEntity);
	}

	function onTargetMissed( _skill, _targetEntity )
	{
		this.applyOverwhelmed(_targetEntity);
	}

	function applyOverwhelmed( _targetEntity )
	{
		if (::Tactical.TurnSequenceBar.getActiveEntity() == null || ::Tactical.TurnSequenceBar.getActiveEntity().getID() != this.getContainer().getActor().getID())
		{
			return;
		}

		if (!_targetEntity.isAlive() || _targetEntity.isDying() || _targetEntity.isAlliedWith(this.getContainer().getActor()))
		{
			return;
		}
		
		if (_targetEntity.getCurrentProperties().IsImmuneToOverwhelm)
		{
			return;
		}
	
		if (!_targetEntity.isTurnStarted() && !_targetEntity.isTurnDone())
		{
			if (this.m.SkillCount == ::Const.SkillCounter && this.m.LastTargetID == _targetEntity.getID())
			{
				return;
			}

			this.m.SkillCount = ::Const.SkillCounter;
			this.m.LastTargetID = _targetEntity.getID();
			_targetEntity.getSkills().add(::new("scripts/skills/effects/overwhelmed_effect"));
		}
	}

	function onRemoved()
	{
		if (this.m.IsCombatOver)
		{
			return;
		}

		if (!this.getContainer().hasSkill("effects.nacho_eat") && !this.getContainer().getActor().getCurrentProperties().IsImmuneToDaze)
		{
			this.getContainer().add(::new("scripts/skills/effects/dazed_effect"));
			::Tactical.EventLog.log(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_frenzy_effect.Log, ::Const.UI.getColorizedEntityName(this.getContainer().getActor())));
		}
	}

	function onCombatFinished()
	{
		this.m.IsCombatOver = true;
		this.skill.onCombatFinished();
	}

	function onTurnEnd()
	{
		if (--this.m.TurnsLeft <= 0)
		{
			this.removeSelf();
		}
	}

});

