// Legends shows and crafts an item in the first variant it lists, these shields list none and would lose their look
foreach (script, variant in {
	craftable_kraken_shield = 9,
	craftable_lindwurm_shield = 7,
	craftable_schrat_shield = 8
})
{
	local v = variant;

	::Nggh_MagicConcept.HooksMod.hook("scripts/items/shields/special/" + script, function ( q )
	{
		q.create = @(__original) function()
		{
			__original();
			this.m.Variants = [v];
		}
	});
}
