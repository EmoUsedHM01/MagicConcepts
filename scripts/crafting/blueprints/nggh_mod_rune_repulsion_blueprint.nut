nggh_mod_rune_repulsion_blueprint <- ::inherit("scripts/crafting/legend_rune", {
	m = {},
	function create()
	{
		::Nggh_MagicConcept.setupRuneBlueprint(this, ::Legends.Rune.NgGHRsaRepulsion, "blueprint.rune_repulsion");
		legend_rune.create();
	}

});

