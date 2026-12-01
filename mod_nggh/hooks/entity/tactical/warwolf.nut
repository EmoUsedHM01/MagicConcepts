::Nggh_MagicConcept.HooksMod.hook("scripts/entity/tactical/warwolf", function ( q )
{
	if (!::Is_AccessoryCompanions_Exist) {
		q.setVariant = @(__original) function( _v )
		{
			__original(_v);
			m.Items.getAppearance().Body = "bust_wolf_0" + _v;
		}
	}

	q.onDeath = @(__original) function( _killer, _skill, _tile, _fatalityType )
	{
		if (!::MSU.isNull(m.Item) && ::MSU.isNull(m.Item.getContainer()))
			m.Item = null;

		__original(_killer, _skill, _tile, _fatalityType);
	}
	
});