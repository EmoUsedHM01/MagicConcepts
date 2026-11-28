::Nggh_MagicConcept.HooksMod.hook("scripts/skills/actives/hex_skill", function(q) 
{
	q.onAdded <- function()
	{
		m.IsHidden = getContainer().getActor().getFlags().has("Hexe");
	}
});