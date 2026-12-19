::Nggh_MagicConcept.HooksMod.hook("scripts/items/weapons/barbarians/drum_item", function ( q )
{
	q.create = @(__original) function()
	{
		__original();
		m.IconLarge = "accessory/nggh_wildmen_10.png";
		m.Icon = "accessory/nggh_wildmen_10_70x70.png";
	}
});
