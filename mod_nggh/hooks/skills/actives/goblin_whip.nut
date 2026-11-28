::Nggh_MagicConcept.HooksMod.hook("scripts/skills/actives/goblin_whip", function ( q )
{
	q.create = @(__original) function()
	{
		__original();
		m.Name = ::Nggh_MagicConcept.Strings.goblin_whip.Name;
		m.Description = ::Nggh_MagicConcept.Strings.goblin_whip.Description;
		m.Icon = "skills/active_72.png";
		m.IconDisabled = "skills/nggh_active_72_sw.png";
		m.Order = ::Const.SkillOrder.UtilityTargeted + 3;
		m.IsWeaponSkill = false;
	}

	q.onAdded <- function()
	{
		if (::MSU.isKindOf(getContainer().getActor(), "player"))
			setBaseValue("FatigueCost", 11);
	}

	q.getTooltip <- function()
	{
		local ret = getDefaultUtilityTooltip(); 

		ret.extend([
			{
				id = 7,
				type = "text",
				icon = "ui/icons/vision.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.goblin_whip.Tooltip1, ::Const.UI.Color.PositiveValue, getMaxRange())
			},
			{
				id = 8,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.goblin_whip.Tooltip2, ::Const.UI.Color.DamageValue)
			},
			{
				id = 7,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.Strings.goblin_whip.Tooltip3
			}
		]);

		return ret;
	}

	q.onDelayedEffect = @(__original) function( _target )
	{
		_target.getSkills().removeByID("effects.sleeping");
		__original(_target);
	}
});