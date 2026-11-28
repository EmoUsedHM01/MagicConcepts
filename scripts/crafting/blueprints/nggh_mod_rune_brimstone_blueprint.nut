nggh_mod_rune_brimstone_blueprint <- ::inherit("scripts/crafting/legend_rune", {
	m = {},
	function create()
	{
		::Nggh_MagicConcept.setupRuneBlueprint(this, ::Legends.Rune.NgGHRssBrimstone, "blueprint.rune_brimstone");
		legend_rune.create();
	}

});

