::Nggh_MagicConcept.HooksMod.hook("scripts/skills/actives/teleport_skill", function ( q )
{
	q.create = @(__original) function()
	{
		__original();
		m.Description = ::Nggh_MagicConcept.Strings.teleport_skill.Description;
		m.Icon = "skills/active_167.png";
		m.IconDisabled = "skills/nggh_active_167_sw.png";
		m.Overlay = "active_167";
	}

	q.onAdded <- function()
	{
		m.IsVisibleTileNeeded = ::MSU.isKindOf(getContainer().getActor(), "player");
	}

	q.onUpdate <- function( _properties )
	{
		_properties.Vision += 7;
	}

	q.onAfterUpdate <- function( _properties )
	{
		local actor = getContainer().getActor();

		if (::MSU.isKindOf(getContainer().getActor(), "player")) {
			m.ActionPointCost += 1;
			m.MaxRange -= 15;
		}
	}

	q.getTooltip = @() function()
	{
		local ret = getDefaultUtilityTooltip();
		ret.extend([
			{
				id = 6,
				type = "text",
				icon = "ui/icons/vision.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.teleport_skill.Tooltip1, ::Const.UI.Color.PositiveValue, getMaxRange())
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.Strings.teleport_skill.Tooltip2
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.Strings.teleport_skill.Tooltip3
			},
		]);
		return ret;
	}

	q.onUse = @(__original) function( _user, _targetTile )
	{
		local free = getContainer().getSkillByID("actives.break_free");

		if (free != null) {
			free.setChanceBonus(2000);

			if (!free.onUse(_user, _user.getTile()))
				return false;
		}

		return __original(_user, _targetTile);
	}
	
});