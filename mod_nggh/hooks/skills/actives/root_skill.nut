::Nggh_MagicConcept.HooksMod.hook("scripts/skills/actives/root_skill", function ( q )
{
	q.create = @(__original) function()
	{
		__original();
		m.Description = ::Nggh_MagicConcept.Strings.root_skill.Description;
		m.Icon = "skills/active_70.png";
		m.IconDisabled = "skills/nggh_active_70_sw.png";
	}

	q.onAdded <- function()
	{
		if (::MSU.isKindOf(getContainer().getActor(), "player"))
			setBaseValue("FatigueCost", 20);
	}

	q.getTooltip = @() function()
	{
		local ret = getDefaultUtilityTooltip();
		ret.extend([
			{
				id = 7,
				type = "text",
				icon = "ui/icons/vision.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.root_skill.Tooltip1, ::Const.UI.Color.PositiveValue, getMaxRange())
			},
			{
				id = 8,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.Strings.root_skill.Tooltip2
			},
			{
				id = 9,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.Strings.root_skill.Tooltip3
			}
		]);
		return ret;
	}

	q.onTargetSelected <- function( _targetTile )
	{
		::Tactical.getHighlighter().addOverlayIcon(::Const.Tactical.Settings.AreaOfEffectIcon, _targetTile, _targetTile.Pos.X, _targetTile.Pos.Y);
		
		for( local i = 0; i < 6; ++i )
		{
			if (!_targetTile.hasNextTile(i))
				continue;

			local tile = _targetTile.getNextTile(i);
			::Tactical.getHighlighter().addOverlayIcon(::Const.Tactical.Settings.AreaOfEffectIcon, tile, tile.Pos.X, tile.Pos.Y);
		}
	}
	
});