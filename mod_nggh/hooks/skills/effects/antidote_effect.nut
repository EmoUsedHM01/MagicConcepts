::Nggh_MagicConcept.HooksMod.hook("scripts/skills/effects/antidote_effect", function( q )
{
	q.onAdded = @(__original) function()
	{
		__original();

		while (this.getContainer().hasEffect(::Legends.Effect.NggHBasiliskPoison))
			::Legends.Effects.remove(this.getContainer(), ::Legends.Effect.NggHBasiliskPoison);
	}
});
