::Nggh_MagicConcept.HooksMod.hook("scripts/skills/actives/charge", function ( q )
{
	q.create = @(__original) function()
	{
		__original();
		m.Description = ::Nggh_MagicConcept.Strings.charge.Description;
		m.Icon = "skills/active_52.png";
		m.IconDisabled = "skills/nggh_active_52_sw.png";
	}

	q.onAdded <- function()
	{
		local AI = getContainer().getActor().getAIAgent();

		if (AI.getID() == ::Const.AI.Agent.ID.Player)
			setBaseValue("FatigueCost", 30);
		else {
			AI.addBehavior(::new("scripts/ai/tactical/behaviors/ai_charge"));
			AI.m.Properties.EngageRangeMin = 1;
			AI.m.Properties.EngageRangeMax = 2;
			AI.m.Properties.EngageRangeIdeal = 2;
		}
	}

	q.getTooltip = @(__original) function()
	{
		local ret = __original();

		ret.extend([
			{
				id = 7,
				type = "text",
				icon = "ui/icons/vision.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.charge.Tooltip1, ::Const.UI.Color.PositiveValue, getMaxRange())
			},
			{
				id = 7,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.charge.Tooltip2, ::Const.UI.Color.PositiveValue)
			}
		])

		if (m.IsSpent)
			ret.push({
				id = 9,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.charge.Tooltip3, ::Const.UI.Color.NegativeValue)
			});

		return ret;
	}
	
});