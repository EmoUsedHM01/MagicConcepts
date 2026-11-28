::Nggh_MagicConcept.HooksMod.hook("scripts/skills/effects/fake_charmed_effect", function(q) 
{
	q.getName <- function()
	{
		return "Simp";
	}

	q.getDescription <- function()
	{
		return ::Nggh_MagicConcept.Strings.fake_charmed_effect.Text;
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
				icon = "ui/icons/bravery.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.fake_charmed_effect.Tooltip, ::Const.UI.Color.PositiveValue)
			}
		];
	}
});