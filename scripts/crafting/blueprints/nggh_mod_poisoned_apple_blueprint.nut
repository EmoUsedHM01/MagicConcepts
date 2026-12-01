this.nggh_mod_poisoned_apple_blueprint <- ::inherit("scripts/crafting/blueprint", {
	m = {},
	function create()
	{
		this.blueprint.create();
		this.m.Category <- ::Legends.Profession.LegendAlchemy;
		this.m.ID = "blueprint.poisoned_apple";
		this.m.PreviewCraftable = ::new("scripts/items/misc/poisoned_apple_item");
		this.m.Cost = 100;
		local ingredients = [
			{
				Script = "scripts/items/supplies/legend_fresh_fruit_item",
				Num = 1,
			},
			{
				Script = "scripts/items/accessory/spider_poison_item",
				Num = 1,
			}
		];
		this.init(ingredients);
		this.initSkillsOneOf([
			::new("scripts/skills/hexe/nggh_mod_hex_spell"),
		]);
	}

	function onCraft( _stash )
	{
		_stash.add(::new("scripts/items/misc/poisoned_apple_item"));
	}

	// only the Hexe origin knows these
	function isQualified()
	{
		return ::Nggh_MagicConcept.isHexeOrigin();
	}

});

