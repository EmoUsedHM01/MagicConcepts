nggh_mod_rune_thorns_blueprint <- ::inherit("scripts/crafting/legend_rune", {
	m = {},
	function create()
	{
		::Nggh_MagicConcept.setupRuneBlueprint(this, ::Legends.Rune.NgGHRsaThorns, "blueprint.rune_thorns");
		legend_rune.create();
	}

});

