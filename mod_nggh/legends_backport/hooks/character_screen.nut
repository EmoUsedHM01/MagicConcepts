// an essence dropped on a stash item is used on it instead of swapping the two
::Nggh_MagicConcept.HooksMod.hook("scripts/ui/screens/character/character_screen", function ( q )
{
	q.onSwapInventoryItem = @(__original) function( _data )
	{
		if (m.InventoryMode != ::Const.CharacterScreen.InventoryMode.Ground && ::Legends.Essence.onDropInStash(::Stash, _data[0], _data[1]))
			return ::UIDataHelper.convertStashAndEntityToUIData(null, null, false, m.InventoryFilter);

		return __original(_data);
	}
});
