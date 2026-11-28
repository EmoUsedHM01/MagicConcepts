::Nggh_MagicConcept.HooksMod.hook("scripts/skills/actives/crack_the_whip_skill", function ( q )
{
	q.create = @(__original) function()
	{
		__original();
		m.Description = ::Nggh_MagicConcept.Strings.crack_the_whip_skill.Description;
		m.Icon = "skills/active_162.png";
		m.IconDisabled = "skills/nggh_active_162_sw.png";
	}

	q.onAdded <- function()
	{
		if (::MSU.isKindOf(getContainer().getActor(), "player"))
			setBaseValue("FatigueCost", 15);
	}

	q.getTooltip <- function()
	{
		local ret = getDefaultUtilityTooltip();

		ret.extend([
			{
				id = 8,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.Strings.crack_the_whip_skill.Tooltip1
			},
			{
				id = 7,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.Strings.crack_the_whip_skill.Tooltip2
			}
		]);
		
		if (m.IsUsed)
			ret.push({
				id = 9,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.crack_the_whip_skill.Tooltip3, ::Const.UI.Color.NegativeValue)
			});

		return ret;
	}

	q.isUsable = @(__original) function()
	{
		if (getContainer().getActor().isPlayerControlled())
			return skill.isUsable() && !m.IsUsed && !getContainer().getActor().isEngagedInMelee();

		return __original();
	}

	q.onUse = @(__original) function( _user, _targetTile )
	{
		local ret = __original(_user, _targetTile);

		if (!_user.isPlayerControlled())
			return ret;

		foreach( a in ::Tactical.Entities.getInstancesOfFaction(_user.getFaction()) )
		{
			a.getSkills().removeByID("effects.sleeping");

			if (a.getType() == ::Const.EntityType.BarbarianUnhold || a.getType() == ::Const.EntityType.BarbarianUnholdFrost || !::MSU.isKindOf(a, "nggh_mod_player_beast"))
				continue;

			if (a.getMoraleState() < ::Const.MoraleState.Steady)
				a.setMoraleState(::Const.MoraleState.Steady);
				
			spawnIcon("status_effect_106", a.getTile());
		}

		return ret;
	};
});