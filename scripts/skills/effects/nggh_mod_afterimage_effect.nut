this.nggh_mod_afterimage_effect <- ::inherit("scripts/skills/skill", {
	m = {
		Count = 1,
		TurnsLeft = 1,
	},
	function create()
	{
		this.m.ID = "effects.afterimage";
		this.m.Name = ::Nggh_MagicConcept.Strings.nggh_mod_afterimage_effect.Name;
		this.m.Icon = "skills/status_effect_102.png";
		this.m.IconMini = "status_effect_102_mini";
		this.m.Overlay = "status_effect_102";
		this.m.Type = ::Const.SkillType.StatusEffect;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsRemovedAfterBattle = true;
	}

	function getName()
	{
		if (this.m.Count <= 1)
		{
			return this.m.Name;
		}
		else
		{
			return ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_afterimage_effect.Text1, this.m.Name, this.m.Count);
		}
	}

	function getDescription()
	{
		return ::Nggh_MagicConcept.Strings.nggh_mod_afterimage_effect.Text2;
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
				icon = "ui/icons/melee_defense.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_afterimage_effect.Tooltip1, ::Const.UI.Color.PositiveValue, (15 + 5 * this.m.Count))
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/ranged_defense.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_afterimage_effect.Tooltip2, ::Const.UI.Color.PositiveValue, (15 + 5 * this.m.Count))
			},
		];
	}

	function onRefresh()
	{
		++this.m.Count;
	}

	function onUpdate( _properties )
	{
		_properties.MeleeDefense += 15 + 5 * this.m.Count;
		_properties.RangedDefense += 15 + 5 * this.m.Count;
	}

	function onTurnStart()
	{
		if (--this.m.TurnsLeft <= 0)
		{
			this.removeSelf();
		}
	}

});

