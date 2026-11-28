this.nggh_mod_favoured_night_effect <- ::inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "effect.favoured_night";
		this.m.Name = ::Nggh_MagicConcept.Strings.nggh_mod_favoured_night_effect.Name;
		this.m.Description = ::Nggh_MagicConcept.Strings.nggh_mod_favoured_night_effect.Description;
		this.m.Icon = "skills/status_effect_35.png";
		this.m.IconMini = "status_effect_35_mini";
		this.m.Type = ::Const.SkillType.StatusEffect | ::Const.SkillType.Special;
		this.m.IsActive = false;
		this.m.IsSerialized = false;
		this.m.IsRemovedAfterBattle = true;
	}

	function getTooltip()
	{
		local ret = [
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
				id = 11,
				type = "text",
				icon = "ui/icons/regular_damage.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_favoured_night_effect.Tooltip1, ::Const.UI.Color.PositiveValue)
			},
			{
				id = 13,
				type = "text",
				icon = "ui/icons/melee_defense.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_favoured_night_effect.Tooltip2, ::Const.UI.Color.PositiveValue)
			},
			{
				id = 13,
				type = "text",
				icon = "ui/icons/ranged_defense.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_favoured_night_effect.Tooltip3, ::Const.UI.Color.PositiveValue)
			}
		];
		
		return ret;
	}

	function onUpdate( _properties )
	{
		_properties.DamageTotalMult *= 1.05; 
		_properties.MeleeDefenseMult *= 1.1;
		_properties.RangedDefenseMult *= 1.1;
	}

});

