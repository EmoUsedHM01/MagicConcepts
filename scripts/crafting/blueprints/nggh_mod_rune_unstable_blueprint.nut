nggh_mod_rune_unstable_blueprint <- ::inherit("scripts/crafting/legend_rune", {
	m = {},
	function create()
	{
		::Nggh_MagicConcept.setupRuneBlueprint(this, ::Legends.Rune.NgGHRswUnstable, "blueprint.rune_unstable");
		legend_rune.create();
	}

});

