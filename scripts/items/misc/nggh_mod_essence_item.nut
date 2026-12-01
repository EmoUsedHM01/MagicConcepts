// kept so essences in saves from before the system moved to Legends still load
this.nggh_mod_essence_item <- ::inherit("scripts/items/misc/legend_beast_essence_item", {
	m = {},
	function create()
	{
		this.legend_beast_essence_item.create();
	}

});
