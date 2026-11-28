::Nggh_MagicConcept.HooksMod.hook("scripts/items/shields/beasts/legend_greenwood_schrat_shield", function(q) 
{
	q.create = @(__original) function()
	{
		__original();
		m.Variants = [1];
		m.Description = ::Nggh_MagicConcept.Strings.legend_greenwood_schrat_shield.Description;
	}

	q.updateVariant = @(__original) function()
	{
		__original();
		m.ShieldDecal = "bust_schrat_shield_0" + m.Variant + "_dead";
		m.IconLarge = "shields/nggh_inventory_schrat_shield_0" + m.Variant + ".png";
		m.Icon = "shields/nggh_icon_schrat_shield_0" + m.Variant + ".png";
	}

	q.getTooltip <- function()
	{
		local result = shield.getTooltip();
		result.extend([
			{
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.legend_greenwood_schrat_shield.Tooltip1, ::Const.UI.Color.PositiveValue)
			},
			{
				id = 100,
				type = "hint",
				icon = "ui/icons/warning.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.legend_greenwood_schrat_shield.Tooltip2, ::Const.UI.Color.NegativeValue)
			}
		]);
		return result;
	}

	q.onEquip <- function()
	{
		shield.onEquip();
		addSkill(::new("scripts/skills/actives/shieldwall"));
		addSkill(::new("scripts/skills/actives/knock_back"));
	}

	q.onTurnStart <- function()
	{
		m.Condition = ::Math.min(m.ConditionMax, m.Condition + 4);
		updateAppearance();
	}

	q.onCombatFinished <- function()
	{
		if (isInBag()) getContainer().removeFromBag(this);
		else getContainer().unequip(this);
	}
	
});