::Nggh_MagicConcept.HooksMod.hook("scripts/skills/actives/legend_stollwurm_move_skill", function ( q )
{
	q.create = @(__original) function()
	{
		__original();
		m.Description = ::Nggh_MagicConcept.Strings.legend_stollwurm_move_skill.Description;
		m.Icon = "skills/active_149.png";
		m.IconDisabled = "skills/nggh_active_149_sw.png";
		m.Overlay = "active_149";
	}

	q.onAdded <- function()
	{
		m.IsVisibleTileNeeded = ::MSU.isKindOf(getContainer().getActor(), "player");
	}
});