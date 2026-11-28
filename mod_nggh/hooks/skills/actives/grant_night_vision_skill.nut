::Nggh_MagicConcept.HooksMod.hook("scripts/skills/actives/grant_night_vision_skill", function ( q )
{
	q.create = @(__original) function()
	{
		__original();
		//m.IsMagicSkill = true;
		//m.MagicPointsCost = 1;
		//m.IsRequireStaff = true;
		m.Description = ::Nggh_MagicConcept.Strings.grant_night_vision_skill.Description;
		m.Icon = "skills/active_156.png";
		m.IconDisabled = "skills/nggh_active_156_sw.png";
		m.Order = ::Const.SkillOrder.UtilityTargeted + 3;
		m.IsTargetingActor = false;
	}

	q.getTooltip <- function()
	{
		local ret = getDefaultUtilityTooltip();

		ret.push({
			id = 9,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.grant_night_vision_skill.Tooltip1, ::Const.UI.Color.NegativeValue)
		});
		
		if (m.IsSpent)
			ret.push({
				id = 9,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.grant_night_vision_skill.Tooltip2, ::Const.UI.Color.NegativeValue)
			});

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