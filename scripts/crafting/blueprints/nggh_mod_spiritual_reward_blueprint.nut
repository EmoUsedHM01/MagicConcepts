this.nggh_mod_spiritual_reward_blueprint <- ::inherit("scripts/crafting/blueprint", {
	m = {},
	function create()
	{
		this.blueprint.create();
		this.m.Category <- ::Legends.Profession.LegendAlchemy;
		this.m.ID = "blueprint.spiritual_reward";
		this.m.PreviewCraftable = ::new("scripts/items/special/spiritual_reward_item");
		this.m.Cost = 1000;
		local ingredients = [
			{
				Script = "scripts/items/misc/potion_of_knowledge_item",
				Num = 1,
			},
			{
				Script = "scripts/items/misc/mysterious_herbs_item",
				Num = 1,
			}
		];
		this.init(ingredients);
		this.initSkillsOneOf([
			::new("scripts/skills/backgrounds/nggh_mod_hexe_commander_background"),
			::Legends.Professions.new(::Legends.Profession.LegendAlchemy),
		]);
	}

	function onCraft( _stash )
	{
		_stash.add(::new("scripts/items/special/spiritual_reward_item"));
	}
	
	// only the Hexe origin knows these
	function isQualified()
	{
		return ::Nggh_MagicConcept.isHexeOrigin();
	}

});

