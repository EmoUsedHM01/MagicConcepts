::Nggh_MagicConcept.HooksMod.hook("scripts/skills/actives/throw_dirt_skill", function ( q )
{
	q.create = @(__original) function()
	{
		__original();
		m.Description = ::Nggh_MagicConcept.Strings.throw_dirt_skill.Description;
		m.Icon = "skills/active_215.png";
		m.IconDisabled = "skills/active_215_sw.png";
		m.IsUsingHitchance = false;
	}

	q.getTooltip <- function()
	{
		local ret = getDefaultUtilityTooltip();
		ret.push({
			id = 7,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Nggh_MagicConcept.Strings.throw_dirt_skill.Tooltip
		});
		return ret;
	}

	q.isUsable = @() function()
	{
		return skill.isUsable();
	}

	q.onAfterUpdate <- function( _properties )
	{
		if (::MSU.isKindOf(getContainer().getActor(), "player"))
			m.FatigueCost += 7;
	}

});