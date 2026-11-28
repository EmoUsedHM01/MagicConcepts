::Nggh_MagicConcept.HooksMod.hook("scripts/skills/actives/miasma_skill", function(q) 
{
	q.create = @(__original) function()
	{
		__original();
		m.Description = ::Nggh_MagicConcept.Strings.miasma_skill.Description;
		m.Icon = "skills/active_101.png";
		m.IconDisabled = "skills/active_101_sw.png";
		m.Order =  ::Const.SkillOrder.UtilityTargeted + 3;
	}

	q.onAdded <- function()
	{
		if (::MSU.isKindOf(getContainer().getActor(), "player")) // huge nerf for player
			setBaseValue("FatigueCost", 25);
	}

	q.getTooltip <- function()
	{
		local ret = getDefaultUtilityTooltip();
		ret.extend([
			{
				id = 7,
				type = "text",
				icon = "ui/icons/vision.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.miasma_skill.Tooltip1, ::Const.UI.Color.PositiveValue, getMaxRange())
			},
			{
				id = 10,
				type = "text",
				icon = "ui/icons/damage_received.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.miasma_skill.Tooltip2, ::Const.UI.Color.DamageValue, ::Const.UI.Color.DamageValue)
			}
		]);

		return ret;
	}

	q.onTargetSelected <- function( _targetTile )
	{
		local ownTile = _targetTile;

		for( local i = 0; i != 6; ++i )
		{
			if (!ownTile.hasNextTile(i))
				continue;

			local tile = ownTile.getNextTile(i);

			if ( ::Math.abs(tile.Level - ownTile.Level) <= 1)
				 ::Tactical.getHighlighter().addOverlayIcon( ::Const.Tactical.Settings.AreaOfEffectIcon, tile, tile.Pos.X, tile.Pos.Y);
		}
	}
	
});