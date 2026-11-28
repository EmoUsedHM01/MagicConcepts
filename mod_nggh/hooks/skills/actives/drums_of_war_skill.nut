::Nggh_MagicConcept.HooksMod.hook("scripts/skills/actives/drums_of_war_skill", function ( q )
{
	q.create = @(__original) function()
	{
		__original();
		m.Description = ::Nggh_MagicConcept.Strings.drums_of_war_skill.Description;
		m.Icon = "skills/active_163.png";
		m.IconDisabled = "skills/nggh_active_163_sw.png";
	}

	q.getTooltip <- function()
	{
		local ret = getDefaultUtilityTooltip();
		ret.push({
			id = 6,
			type = "text",
			icon = "ui/icons/fatigue.png",
			text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.drums_of_war_skill.Tooltip, ::Const.UI.Color.NegativeValue)
		});
		return ret;
	}
});