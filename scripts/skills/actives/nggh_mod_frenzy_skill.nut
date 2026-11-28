this.nggh_mod_frenzy_skill <- ::inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "actives.frenzy";
		this.m.Name = ::Nggh_MagicConcept.Strings.nggh_mod_frenzy_skill.Name;
		this.m.Description = ::Nggh_MagicConcept.Strings.nggh_mod_frenzy_skill.Description;
		this.m.Icon = "ui/perks/nggh_perk_madden_active.png";
		this.m.IconDisabled = "ui/perks/nggh_perk_madden_active_sw.png";
		this.m.Overlay = "perk_madden_active";
		this.m.SoundOnUse = [
			"sounds/enemies/ghoul_hurt_13.wav",
			"sounds/enemies/ghoul_hurt_14.wav",
			"sounds/enemies/ghoul_hurt_15.wav"
		];
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.Any;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = false;
		this.m.IsStacking = false;
		this.m.IsAttack = false;
		this.m.ActionPointCost = 3;
		this.m.FatigueCost = 25;
		this.m.MinRange = 0;
		this.m.MaxRange = 0;
	}

	function onAdded()
	{
		local AI = this.getContainer().getActor().getAIAgent();

		if (AI != null && AI.getID() != ::Const.AI.Agent.ID.Player && AI.findBehavior(::Const.AI.Behavior.ID.Warcry) == null)
		{
			AI.addBehavior(::new("scripts/ai/tactical/behaviors/ai_warcry"));
		}
	}

	function getTooltip()
	{
		local ret = this.getDefaultUtilityTooltip();

		ret.extend([
			{
				id = 6,
				type = "text",
				icon = "ui/icons/regular_damage.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_frenzy_skill.Tooltip1, ::Const.UI.Color.PositiveValue)
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/melee_skill.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_frenzy_skill.Tooltip2, ::Const.UI.Color.PositiveValue)
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/initiative.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_frenzy_skill.Tooltip3, ::Const.UI.Color.PositiveValue)
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/melee_defense.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_frenzy_skill.Tooltip4, ::Const.UI.Color.NegativeValue)
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_frenzy_skill.Tooltip5, ::Const.UI.Color.PositiveValue)
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_frenzy_skill.Tooltip6, ::Const.UI.Color.PositiveValue)
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.Strings.nggh_mod_frenzy_skill.Tooltip7
			}
			{
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.Strings.nggh_mod_frenzy_skill.Tooltip8
			},
		]);

		return ret;
	}

	function isUsable()
	{
		return this.skill.isUsable() && !this.getContainer().hasSkill("effects.frenzy") && !this.getContainer().hasSkill("effects.dazed");
	}

	function onVerifyTarget( _originTile, _targetTile )
	{
		return true;
	}

	function onUse( _user, _targetTile )
	{
		if (!this.getContainer().hasSkill("effects.frenzy"))
		{
			this.getContainer().add(::new("scripts/skills/effects/nggh_mod_frenzy_effect"));
			return true;
		}

		return false;
	}

});

