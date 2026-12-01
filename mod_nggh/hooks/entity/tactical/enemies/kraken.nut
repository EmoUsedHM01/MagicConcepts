::Nggh_MagicConcept.HooksMod.hook("scripts/entity/tactical/enemies/kraken", function ( q )
{
	q.onInit = @(__original) function()
	{
		__original();
		m.IsEnraged = ::World.Flags.get("IsKrakenOrigin");

		if (m.IsEnraged) {
			foreach( t in m.Tentacles )
			{
				if (!t.isNull())
					t.setMode(1);
			}
		}
	}
	
});