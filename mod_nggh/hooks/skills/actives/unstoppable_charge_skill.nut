::Nggh_MagicConcept.HooksMod.hook("scripts/skills/actives/unstoppable_charge_skill", function ( q )
{
	q.create = @(__original) function()
	{
		__original();
		m.Description = ::Nggh_MagicConcept.Strings.unstoppable_charge_skill.Description;
		m.Icon = "skills/active_110.png";
		m.IconDisabled = "skills/nggh_active_110_sw.png";
	}

	q.getTooltip = @() function()
	{
		local ret = this.getDefaultUtilityTooltip();
		ret.extend([
			{
				id = 6,
				type = "text",
				icon = "ui/icons/vision.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.unstoppable_charge_skill.Tooltip1, ::Const.UI.Color.PositiveValue, getMaxRange())
			},
			{
				id = 7,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.unstoppable_charge_skill.Tooltip2, ::Const.UI.Color.PositiveValue, ::Const.UI.Color.PositiveValue)
			}
		]);
		
		if (::Tactical.isActive() && getContainer().getActor().isEngagedInMelee())
			ret.push({
				id = 9,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.unstoppable_charge_skill.Tooltip3, ::Const.UI.Color.NegativeValue)
			});

		if (m.IsSpent)
			ret.push({
				id = 9,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.unstoppable_charge_skill.Tooltip4, ::Const.UI.Color.NegativeValue)
			});
		
		return ret;
	}

	q.onCombatFinished = @() function() 
	{
		m.IsSpent = false;
	}
	
});