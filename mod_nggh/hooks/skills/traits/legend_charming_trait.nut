::Nggh_MagicConcept.HooksMod.hook("scripts/skills/traits/legend_charming_trait", function (q)
{
	q.m.Bonus <- 5;

	q.getBonus <- function()
	{
		return m.Bonus;
	}

	q.getTooltip = @(__original) function()
	{
		local ret = __original();

		if (getContainer().hasSkill("spells.charm"))
			ret.push({
				id = 10,
				type = "text",
				icon = "ui/icons/health.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.legend_charming_trait.Tooltip, ::Const.UI.Color.PositiveValue, m.Bonus)
			});

		return ret;
	}
});