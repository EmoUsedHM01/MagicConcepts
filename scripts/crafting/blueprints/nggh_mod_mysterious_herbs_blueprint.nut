this.nggh_mod_mysterious_herbs_blueprint <- ::inherit("scripts/crafting/blueprint", {
	m = {},
	function create()
	{
		this.blueprint.create();
		this.m.Category <- ::Legends.Profession.LegendHerbcraft;
		this.m.ID = "blueprint.mysterious_herbs";
		this.m.PreviewCraftable = ::new("scripts/items/misc/mysterious_herbs_item");
		this.m.Cost = 100;
		local ingredients = [
			{
				Script = "scripts/items/supplies/roots_and_berries_item",
				Num = 1
			},
			{
				Script = "scripts/items/misc/legend_mistletoe_item",
				Num = 1
			}
		];
		this.init(ingredients);
		this.initSkillsOneOf([
			::new("scripts/skills/hexe/nggh_mod_hex_spell"),
			::Legends.Professions.new(::Legends.Profession.LegendHerbcraft),
		]);
	}

	function onCraft( _stash )
	{
		_stash.add(::new("scripts/items/misc/mysterious_herbs_item"));
	}
	
	// only the Hexe origin knows these
	function isQualified()
	{
		return ::Nggh_MagicConcept.isHexeOrigin();
	}

});

