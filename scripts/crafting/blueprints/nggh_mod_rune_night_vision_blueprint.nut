nggh_mod_rune_night_vision_blueprint <- ::inherit("scripts/crafting/legend_rune", {
	m = {},
	function create()
	{
		::Nggh_MagicConcept.setupRuneBlueprint(this, ::Legends.Rune.NgGHRshNightVision, "blueprint.rune_night_vision");
		legend_rune.create();
	}

});

