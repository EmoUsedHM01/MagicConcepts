::Nggh_MagicConcept.HooksMod.hook("scripts/skills/actives/wither_skill", function(q) 
{
	q.create = @(__original) function()
	{
		__original();
		m.Description = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.wither_skill.Description, ::Const.UI.Color.NegativeValue);
		m.IconDisabled = "skills/active_217_sw.png";
	}

	q.getTooltip <- function()
	{
		local ret = getDefaultUtilityTooltip();
		ret.extend([
			{
				id = 7,
				type = "text",
				icon = "ui/icons/vision.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.wither_skill.Tooltip1, ::Const.UI.Color.PositiveValue, getMaxRange())
			},
			{
				id = 7,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.Strings.wither_skill.Tooltip2
			},
		]);
		return ret;
	}

	q.onVerifyTarget <- function( _originTile, _targetTile )
	{
		return skill.onVerifyTarget(_originTile, _targetTile) && !_targetTile.getEntity().getFlags().has("undead");
	}
	
});