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