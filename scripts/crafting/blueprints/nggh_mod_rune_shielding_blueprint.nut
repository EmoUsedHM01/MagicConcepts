nggh_mod_rune_shielding_blueprint <- ::inherit("scripts/crafting/legend_rune", {
	m = {},
	function create()
	{
		::Nggh_MagicConcept.setupRuneBlueprint(this, ::Legends.Rune.NgGHRshShielding, "blueprint.rune_shielding");
		legend_rune.create();
	}

});

