nggh_mod_rune_lucky_blueprint <- ::inherit("scripts/crafting/legend_rune", {
	m = {},
	function create()
	{
		::Nggh_MagicConcept.setupRuneBlueprint(this, ::Legends.Rune.NgGHRswLucky, "blueprint.rune_lucky");
		legend_rune.create();
	}

});

