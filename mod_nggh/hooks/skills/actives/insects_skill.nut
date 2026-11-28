::Nggh_MagicConcept.HooksMod.hook("scripts/skills/actives/insects_skill", function ( q )
{
	q.create = @(__original) function()
	{
		__original();
		//m.IsMagicSkill = true;
		//m.MagicPointsCost = 6;
		//m.IsRequireStaff = true;
		m.Description = ::Nggh_MagicConcept.Strings.insects_skill.Description;
		m.Icon = "skills/active_69.png";
		m.IconDisabled = "skills/nggh_active_69_sw.png";
	}

	q.getTooltip = @(__original) function()
	{
		local ret = __original();
		ret.insert(3, {
			id = 7,
			type = "text",
			icon = "ui/icons/vision.png",
			text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.insects_skill.Tooltip1, ::Const.UI.Color.PositiveValue, getMaxRange())
		});

		if (::Tactical.isActive() && getContainer().getActor().isEngagedInMelee())
			ret.push({
				id = 9,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.insects_skill.Tooltip2, ::Const.UI.Color.NegativeValue)
			});
		
		return ret;
	}
	
});