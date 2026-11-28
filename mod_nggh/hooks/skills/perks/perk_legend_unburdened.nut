::Nggh_MagicConcept.HooksMod.hook("scripts/skills/perks/perk_legend_unburdened", function(q) 
{
	q.m.IsForceEnabled <- false;

	q.getTooltip = @(__original) function()
	{
		if (m.IsForceEnabled)
		{
			local tooltip = skill.getTooltip();
			tooltip.push({
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.perk_legend_unburdened.Tooltip, ::Const.UI.Color.PositiveValue, ::Math.round(m.DamageMult * 100))
			});
			return tooltip;
		}

		return __original();
	}

	q.getBonus = @(__original) function()
	{
		return m.IsForceEnabled ? m.DamageMult : __original();
	}
});