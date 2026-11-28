nggh_mod_rune_corrosion_blueprint <- ::inherit("scripts/crafting/legend_rune", {
	m = {},
	function create()
	{
		::Nggh_MagicConcept.setupRuneBlueprint(this, ::Legends.Rune.NgGHRswCorrosion, "blueprint.rune_corrosion");
		legend_rune.create();
	}

});

