::Nggh_MagicConcept.HooksMod.hook("scripts/skills/actives/gorge_skill", function ( q )
{
	q.create = @(__original) function()
	{
		__original();
		m.Description = ::Nggh_MagicConcept.Strings.gorge_skill.Description;
		m.Icon = "skills/active_107.png";
		m.IconDisabled = "skills/nggh_active_107_sw.png";
	}

	q.getTooltip <- function()
	{
		local ret = getDefaultTooltip();
		ret.push({
			id = 7,
			type = "text",
			icon = "ui/icons/vision.png",
			text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.gorge_skill.Tooltip, ::Const.UI.Color.PositiveValue, getMaxRange())
		});
		return ret;
	}

	q.onAfterUpdate <- function( _properties )
	{
		m.FatigueCostMult = _properties.IsSpecializedInAxes ? ::Const.Combat.WeaponSpecFatigueMult : 1.0;
	}
});