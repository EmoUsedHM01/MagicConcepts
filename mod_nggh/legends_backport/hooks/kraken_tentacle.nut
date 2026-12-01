// tentacles grown by a champion kraken are champions too
::Nggh_MagicConcept.HooksMod.hook("scripts/entity/tactical/enemies/kraken_tentacle", function ( q )
{
	q.setParent = @(__original) function( _p )
	{
		__original(_p);

		if (_p != null && _p.m.IsMiniboss && !m.IsMiniboss)
			makeMiniboss();
	}
});
