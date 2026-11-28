::Nggh_MagicConcept.HooksMod.hook("scripts/skills/racial/serpent_racial", function(q) 
{
	q.m.IsPlayer <- false;

	q.create = @(__original) function()
	{
		__original();
		m.Name = ::Nggh_MagicConcept.Strings.serpent_racial.Name;
		m.Description = ::Nggh_MagicConcept.Strings.serpent_racial.Description;
		m.Icon = "skills/status_effect_113.png";
		m.IconMini = "status_effect_113_mini";
		m.Type = ::Const.SkillType.Racial | ::Const.SkillType.StatusEffect;
		m.Order = ::Const.SkillOrder.First + 1;
		m.IsActive = false;
		m.IsStacking = false;
		m.IsHidden = false;
	}

	q.onAdded <- function()
	{
		m.IsPlayer = ::MSU.isKindOf(getContainer().getActor(), "player");
	}

	q.getTooltip <- function()
	{
		return [
			{
				id = 1,
				type = "title",
				text = getName()
			},
			{
				id = 2,
				type = "description",
				text = getDescription()
			},
			{
				id = 10,
				type = "text",
				icon = "ui/icons/initiative.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.serpent_racial.Tooltip1, ::Const.UI.Color.PositiveValue)
			},
			{
				id = 10,
				type = "text",
				icon = "ui/icons/sturdiness.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.serpent_racial.Tooltip2, ::Const.UI.Color.PositiveValue)
			}
		];
	}

	q.onUpdate = @(__original) function( _properties )
	{
		if (!::Tactical.isActive()) 
			return;

		if (!m.IsPlayer) {
			__original(_properties);
			return;
		}

		if (!getContainer().getActor().isEngagedInMelee())
			_properties.InitiativeForTurnOrderAdditional += 15;
	}

});