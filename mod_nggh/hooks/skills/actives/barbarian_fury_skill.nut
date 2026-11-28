::Nggh_MagicConcept.HooksMod.hook("scripts/skills/actives/barbarian_fury_skill", function ( q )
{
	q.create = @(__original) function()
	{
		__original();
		m.Description = ::Nggh_MagicConcept.Strings.barbarian_fury_skill.Description;
		m.Icon = "skills/active_175.png";
		m.IconDisabled = "skills/active_175_sw.png";
	}

	q.onAdded <- function()
	{
		if (::MSU.isKindOf(getContainer().getActor(), "player"))
			setBaseValue("FatigueCost", 10);
	}

	q.getTooltip <- function()
	{
		local ret = getDefaultUtilityTooltip();

		if (getContainer().getActor().getCurrentProperties().IsRooted)
			ret.push({
				id = 9,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = ::Nggh_MagicConcept.Strings.barbarian_fury_skill.Tooltip1
			});
		
		if (m.IsSpent)
			ret.push({
				id = 9,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = ::Nggh_MagicConcept.Strings.barbarian_fury_skill.Tooltip2
			});

		return ret;
	}

	q.getCursorForTile <- function( _tile )
	{
		return ::Const.UI.Cursor.Rotation;
	}
});