//Ghoul = 12,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Ghoul, {
	StatMod = { Hitpoints = [0, 0], Bravery = [-10, -5], Stamina = [0, 0], MeleeSkill = [-5, -5], RangedSkill = [0, 0], MeleeDefense = [-5, -5], RangedDefense = [-5, -5], Initiative = [-25, -25] },
	Skills = ["actives/ghoul_claws", "actives/swallow_whole_skill"],
	Requirements = ["NggHCharmEnemyGhoul"],
	Script = "player_beast/nggh_mod_ghoul_player",
	PerkTree = "NachoTree", 
	Difficulty = 15,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 8, Stash = 9, Healing = 0.0, Injury = 0.0, Repair = 0.1, Salvage = 0.1, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.1, Fletching = 0.0, Scout = 0.1, Gathering = 0.2, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.025, 0.0, 0.0, 0.025, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [5,7],
		Names = "NachoNames",
	},

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		_playerEntity.setVariant(_enemyEntity.m.Head);
		_playerEntity.getFlags().set("has_eaten", true);
		_playerEntity.getFlags().set("Type", m.CharmID);
		for (local i = 0; i < ::Math.max(0, _enemyEntity.getSize() - 1); ++i) {
			_playerEntity.grow(true);
		}
	}

	function onSetup() {
		if (!::Tactical.isActive() && m.TempData != null && m.TempData.IsMiniboss)
			grow(true); // UwU champion nacho is always a big bear boi
	}

	function addTooltip( _tooltips ) {
		if (getContainer().getActor().getSize() > 1) {
			_tooltips.push({
				id = 10,
				type = "text",
				icon = "ui/icons/asset_food.png",
				text = ::Nggh_MagicConcept.Strings.charmed_units.Tooltip1
			})
		}
	}

});

//Direwolf = 54,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Direwolf, {
	StatMod = { Hitpoints = [-30, 0], Bravery = [-5, -5], Stamina = [-30, 0], MeleeSkill = [0, 0], RangedSkill = [0, 0], MeleeDefense = [4, 6], RangedDefense = [1, 2], Initiative = [-15, 0] },
	Requirements = ["NggHCharmEnemyDirewolf"],
	Script = "player_beast/nggh_mod_direwolf_player",
	PerkTree = "WolfTree", 
	Difficulty = 25,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 3, Meds = 0, Stash = 6, Healing = 0.0, Injury = 0.0, Repair = 0.0, Salvage = 0.0, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.3, Fletching = 0.0, Scout = 0.3, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.025, 0.0, 0.0, 0.025, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.025, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [2, 5],
		Names = "WolfNames",
	},

	function onBuildPerkTree() {
		if (::Math.rand(1, 100) <= 50) addPerk(::Const.Perks.PerkDefs.Dodge, 1);

		addPerk(::Const.Perks.PerkDefs.Nimble, 4);
	}

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		if (_enemyEntity.getSprite("head_frenzy").HasBrush) {
			_playerEntity.getSprite("head_frenzy").setBrush(_playerEntity.getSprite("head").getBrush().Name + "_frenzy");
			_playerEntity.getFlags().add("frenzy");
			return;
		}
		
		addPerk(::Const.Perks.PerkDefs.NggHWolfRabies, 6);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeSkill] < 2) _talents[::Const.Attributes.MeleeSkill] += 1;
	}

	function onUpdate( _properties ) {
		_properties.MovementFatigueCostMult *= 0.67;
	}

	function addTooltip( _tooltips ) {
		_tooltips.push({
			id = 11,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Nggh_MagicConcept.Strings.charmed_units.Tooltip2
		});
	}

});

//Lindwurm = 55,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Lindwurm, {
	StatMod = { Hitpoints = [-300, -300], Bravery = [-50, -50], Stamina = [-225, -200], MeleeSkill = [-10, -5], RangedSkill = [5, -5], MeleeDefense = [-3, -3], RangedDefense = [-3, -3], Initiative = [-10, -5] },
	Requirements = ["NggHCharmEnemyLindwurm"],
	Script = "player_beast/nggh_mod_lindwurm_player",
	PerkTree = "LindwurmTree", 
	Difficulty = 10,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 0, Stash = 15, Healing = 0.0, Injury = 0.0, Repair = 0.0, Salvage = 0.2, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.2, Fletching = 0.0, Scout = 0.0, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.0, 0.05, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [3,5,7],
		Names = "LindwurmNames",
	},

	function onBuildAttributes( _properties ) {
		// a bit bias for the green scalie, especially the alpha one OwO
		if (m.TempData != null && m.TempData.IsMiniboss && _properties.ActionPoints < 8) _properties.ActionPoints += 1; 
	}

	function onSetup() {
		if (m.TempData != null && m.TempData.IsMiniboss) getContainer().add(::new("scripts/skills/traits/fearless_trait"));
	}

});

//Unhold = 56,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Unhold, {
	StatMod = { Hitpoints = [-100, -100], Bravery = [-50, -50], Stamina = [-200, -200], MeleeSkill = [-8, -5], RangedSkill = [5, -5], MeleeDefense = [-5, -5], RangedDefense = [-5, -5], Initiative = [0, 0] },
	Skills = ["racial/unhold_racial", "actives/sweep_skill", "actives/sweep_zoc_skill", "actives/fling_back_skill"],
	Requirements = ["NggHCharmEnemyUnhold"],
	Script = "player_beast/nggh_mod_unhold_player",
	PerkTree = "UnholdTree", 
	Difficulty = 10,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 0, Stash = 20, Healing = 0.0, Injury = 0.0, Repair = 0.0, Salvage = 0.3, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.2, Fletching = 0.0, Scout = 0.0, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.0, 0.0, 0.025, 0.0, 0.0, 0.0, 0.0, 0.025, 0.0, 0.0, 0.0, 0.0, 0.025, 0.025, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [5, 7],
		Names = "UnholdNames",
	},

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		_playerEntity.setVariant(2);
	}

});

//UnholdFrost = 57,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.UnholdFrost, {
	StatMod = { Hitpoints = [-150, -150], Bravery = [-50, -50], Stamina = [-200, -200], MeleeSkill = [-8, -5], RangedSkill = [5, -5], MeleeDefense = [-5, -5], RangedDefense = [-5, -5], Initiative = [0, 0] },
	Skills = ["racial/unhold_racial", "actives/sweep_skill", "actives/sweep_zoc_skill", "actives/fling_back_skill"],
	Requirements = ["NggHCharmEnemyUnhold"],
	Script = "player_beast/nggh_mod_unhold_player",
	PerkTree = "UnholdTree", 
	Difficulty = 0,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 0, Stash = 20, Healing = 0.0, Injury = 0.0, Repair = 0.0, Salvage = 0.3, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.2, Fletching = 0.0, Scout = 0.0, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.0, 0.0, 0.025, 0.0, 0.0, 0.0, 0.0, 0.025, 0.0, 0.0, 0.05, 0.0, 0.025, 0.025, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [5, 7],
		Names = "UnholdNames",
	},

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		_playerEntity.getFlags().add("regen_armor");
		_playerEntity.setVariant(1);
	}

});

//UnholdBog = 58,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.UnholdBog, {
	StatMod = { Hitpoints = [-100, -100], Bravery = [-50, -50], Stamina = [-200, -200], MeleeSkill = [-8, -5], RangedSkill = [5, -5], MeleeDefense = [-5, -5], RangedDefense = [-5, -5], Initiative = [0, 0] },
	Skills = ["racial/legend_bog_unhold_racial", "actives/sweep_skill", "actives/sweep_zoc_skill", "actives/fling_back_skill"],
	Requirements = ["NggHCharmEnemyUnhold"],
	Script = "player_beast/nggh_mod_unhold_player",
	PerkTree = "UnholdTree", 
	Difficulty = 15,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 0, Stash = 20, Healing = 0.0, Injury = 0.0, Repair = 0.0, Salvage = 0.3, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.2, Fletching = 0.0, Scout = 0.0, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.0, 0.05, 0.025, 0.0, 0.0, 0.0, 0.0, 0.025, 0.0, 0.0, 0.0, 0.0, 0.025, 0.025, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [5, 7],
		Names = "UnholdNames",
	},

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		_playerEntity.setVariant(3);
	}

});

//Spider = 59,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Spider, {
	StatMod = { Hitpoints = [0, 0], Bravery = [0, 0], Stamina = [0, 0], MeleeSkill = [0, 0], RangedSkill = [0, 0], MeleeDefense = [-2, 2], RangedDefense = [-3, 0], Initiative = [-22, -12] },
	Skills = ["actives/spider_bite_skill", "racial/spider_racial"],
	Requirements = ["NggHCharmEnemySpider"],
	Script = "player_beast/nggh_mod_spider_player",
	PerkTree = "SpiderTree", 
	Difficulty = -5,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 0, Stash = 5, Healing = 0.0, Injury = 0.0, Repair = 0.0, Salvage = 0.0, Crafting = 0.1, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.1, Fletching = 0.0, Scout = 0.3, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.01, 0.01, 0.01, 0.05, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01],
		},
		ExcludedTalents = [1, 5],
		Names = "SpiderNames",
	},

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		_playerEntity.setSize(_enemyEntity.m.Size);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeDefense] < 2) _talents[::Const.Attributes.MeleeDefense] += 1;
	}

	function onBuildAttributes( _properties ) {
		if (m.TempData != null && m.TempData.IsMiniboss && _properties.ActionPoints < 12) _properties.ActionPoints += 1; 
	}

});

//Alp = 61,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Alp, {
	StatMod = { Hitpoints = [0, 0], Bravery = [-25, -15], Stamina = [0, 0], MeleeSkill = [-5, 5], RangedSkill = [-5, 5], MeleeDefense = [-2, 0], RangedDefense = [-2, 0], Initiative = [0, 0] },
	Skills = ["actives/sleep_skill", "actives/nightmare_skill", "actives/alp_teleport_skill"],
	Perks = ["Underdog"],
	Requirements = ["NggHCharmEnemyAlp"],
	Script = "player_beast/nggh_mod_alp_player",
	PerkTree = "AlpTree", 
	Difficulty = 12,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 5, Stash = 3, Healing = 0.1, Injury = 0.0, Repair = 0.0, Salvage = 0.0, Crafting = 0.1, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.0, Fletching = 0.0, Scout = 0.2, Gathering = 0.1, Training = 0.0, Enchanting = 0.1,
			Terrain = [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [2],
		Names = "GoblinNames",
	}

});

//Schrat = 63,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Schrat, {
	StatMod = { Hitpoints = [-200, -200], Bravery = [0, 0], Stamina = [-100, -100], MeleeSkill = [-10, -5], RangedSkill = [5, -5], MeleeDefense = [-3, -3], RangedDefense = [-3, -3], Initiative = [-5, 0] },
	Skills = ["racial/schrat_racial", "actives/grow_shield_skill"],
	Requirements = ["NggHCharmEnemySchrat"],
	Script = "player_beast/nggh_mod_schrat_player",
	PerkTree = "SchratTree", 
	Difficulty = 25,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 10, Stash = 12, Healing = 0.2, Injury = 0.0, Repair = 0.0, Salvage = 0.0, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.0, Fletching = 0.0, Scout = 0.1, Gathering = 0.3, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.0, 0.0, 0.0, 0.05, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.05],
		},
		ExcludedTalents = [3, 5],
		Names = "SchratNames",
	}

});

//SchratSmall = 64,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.SchratSmall, {
	StatMod = { Hitpoints = [0, 0], Bravery = [0, 0], Stamina = [0, 0], MeleeSkill = [-10, -8], RangedSkill = [0, 0], MeleeDefense = [-3, 0], RangedDefense = [-3, 0], Initiative = [0, 0] },
	Requirements = [],
	Script = "player_beast/nggh_mod_schrat_small_player",
	PerkTree = "SmallSchratTree", 
	Difficulty = -50,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 4, Stash = 5, Healing = 0.2, Injury = 0.0, Repair = 0.0, Salvage = 0.0, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.0, Fletching = 0.0, Scout = 0.1, Gathering = 0.2, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.0, 0.0, 0.0, 0.025, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.025],
		},
		ExcludedTalents = [0, 5],
		Names = "SchratNames",
	}

});

//Kraken = 66,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Kraken, {
	StatMod = { Hitpoints = [0, 0], Bravery = [0, 0], Stamina = [0, 0], MeleeSkill = [0, 0], RangedSkill = [0, 0], MeleeDefense = [0, 0], RangedDefense = [0, 0], Initiative = [0, 0] },
	Requirements = ["NggHCharmSpec"],
	Script = "player_beast/nggh_mod_kraken_player",
	PerkTree = "KrakenTree", 
	Difficulty = -689,

	Custom =  {
		BgModifiers = {
			Ammo = 100, ArmorParts = 100, Meds = 100, Stash = 300, Healing = 0.1, Injury = 0.1, Repair = 0.1, Salvage = 0.1, Crafting = 0.1, Barter = 0.1, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 1.0, Fletching = 0.1, Scout = 0.1, Gathering = 1.0, Training = 0.1, Enchanting = 50.0,
			Terrain = [0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5],
		},
		ExcludedTalents = [0,1,2,3,4,5,6,7],
		Names = "KrakenNamesOnly",
	},
});

//BarbarianUnhold = 75,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.BarbarianUnhold, {
	StatMod = { Hitpoints = [-100, -100], Bravery = [-50, -50], Stamina = [-200, -200], MeleeSkill = [-8, -5], RangedSkill = [5, -5], MeleeDefense = [-5, -5], RangedDefense = [-5, -5], Initiative = [0, 0] },
	Skills = ["racial/unhold_racial", "actives/sweep_skill", "actives/sweep_zoc_skill", "actives/fling_back_skill"],
	Requirements = ["NggHCharmEnemyUnhold"],
	Script = "player_beast/nggh_mod_unhold_player",
	PerkTree = "UnholdTree", 
	Difficulty = 10,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 0, Stash = 20, Healing = 0.0, Injury = 0.0, Repair = 0.0, Salvage = 0.3, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.2, Fletching = 0.0, Scout = 0.0, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.0, 0.0, 0.025, 0.0, 0.0, 0.0, 0.0, 0.025, 0.0, 0.0, 0.0, 0.0, 0.025, 0.025, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [5, 7],
		Names = "UnholdNames",
	},

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		_playerEntity.setVariant(2);
	}

});

//BarbarianUnholdFrost = 76,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.BarbarianUnholdFrost, {
	StatMod = { Hitpoints = [-150, -150], Bravery = [-50, -50], Stamina = [-200, -200], MeleeSkill = [-8, -5], RangedSkill = [5, -5], MeleeDefense = [-5, -5], RangedDefense = [-5, -5], Initiative = [0, 0] },
	Skills = ["racial/unhold_racial", "actives/sweep_skill", "actives/sweep_zoc_skill", "actives/fling_back_skill"],
	Requirements = ["NggHCharmEnemyUnhold"],
	Script = "player_beast/nggh_mod_unhold_player",
	PerkTree = "UnholdTree", 
	Difficulty = 0,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 0, Stash = 20, Healing = 0.0, Injury = 0.0, Repair = 0.0, Salvage = 0.3, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.2, Fletching = 0.0, Scout = 0.0, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.0, 0.0, 0.025, 0.0, 0.0, 0.0, 0.0, 0.025, 0.0, 0.0, 0.05, 0.0, 0.025, 0.025, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [5, 7],
		Names = "UnholdNames",
	},

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		_playerEntity.getFlags().add("regen_armor");
		_playerEntity.setVariant(1);
	}

});

//TricksterGod = 79,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.TricksterGod, {
	StatMod = { Hitpoints = [5, -5], Bravery = [5, -5], Stamina = [5, -5], MeleeSkill = [5, -5], RangedSkill = [5, -5], MeleeDefense = [3, -3], RangedDefense = [3, -3], Initiative = [10, -10] },
	Requirements = ["NggHCharmSpec"],
	Script = "player_beast/nggh_mod_trickster_god_player",
	PerkTree = "UnholdTree",
	Difficulty = -799,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 0, Stash = 50, Healing = 0.0, Injury = 0.0, Repair = 0.0, Salvage = 0.5, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.5, Fletching = 0.0, Scout = 0.0, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.05, 0.05, 0.05, 0.05, 0.05, 0.05, 0.05, 0.05, 0.05, 0.05, 0.05, 0.05, 0.05, 0.05, 0.05, 0.05, 0.05],
		},
		ExcludedTalents = [5,7],
	}

});

//Serpent = 81,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Serpent, {
	StatMod = { Hitpoints = [-10, -10], Bravery = [-15, -10], Stamina = [0, 0], MeleeSkill = [0, 0], RangedSkill = [0, 0], MeleeDefense = [0, 0], RangedDefense = [0, 0], Initiative = [25, 25] },
	Requirements = ["NggHCharmEnemyLindwurm"],
	Script = "player_beast/nggh_mod_serpent_player",
	PerkTree = "SerpentTree", 
	Difficulty = -15,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 0, Stash = 5, Healing = 0.0, Injury = 0.0, Repair = 0.0, Salvage = 0.0, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.3, Fletching = 0.0, Scout = 0.2, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.025, 0.0, 0.0, 0.025, 0.025],
		},
		ExcludedTalents = [2,5],
		Names = "SerpentNames",
	},
	
	function onBuildPerkTree() {
		addPerk(::Const.Perks.PerkDefs.Dodge, 1);
		addPerk(::Const.Perks.PerkDefs.Nimble, 4);
	}

	function onBuildAttributes( _properties ) {
		// i like scalie. ok? ok? ok!
		if (m.TempData != null && m.TempData.IsMiniboss && _properties.ActionPoints < 10) _properties.ActionPoints += 1; 
	}

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		_playerEntity.setVariant(_enemyEntity.m.Variant);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.RangedDefense] < 3) _talents[::Const.Attributes.RangedDefense] += 1;
	}

});

//Hyena = 83,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Hyena, {
	StatMod = { Hitpoints = [-20, 0], Bravery = [-5, -5], Stamina = [-30, 0], MeleeSkill = [0, 0], RangedSkill = [0, 0], MeleeDefense = [4, 6], RangedDefense = [0, 0], Initiative = [0, 5] },
	Requirements = ["NggHCharmEnemyDirewolf"],
	Script = "player_beast/nggh_mod_hyena_player",
	PerkTree = "HyenaTree", 
	Difficulty = 5,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 3, Meds = 0, Stash = 5, Healing = 0.0, Injury = 0.0, Repair = 0.0, Salvage = 0.0, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.3, Fletching = 0.0, Scout = 0.3, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.025, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.025, 0.0, 0.0, 0.025, 0.025],
		},
		ExcludedTalents = [2, 5],
		Names = "WolfNames",
	},

	function onBuildAttributes( _properties ) {
		if (m.TempData != null && m.TempData.IsMiniboss && _properties.ActionPoints < 16) _properties.ActionPoints += 2; 
	}

	function onBuildPerkTree() {
		if (::Math.rand(1, 100) <= 67) addPerk(::Const.Perks.PerkDefs.Dodge, 1);

		addPerk(::Const.Perks.PerkDefs.Nimble, 4);
	}

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		if (_enemyEntity.m.IsHigh) _playerEntity.getFlags().add("frenzy");
		else addPerk(::Const.Perks.PerkDefs.NggHWolfRabies, 6);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeDefense] < 2) _talents[::Const.Attributes.MeleeDefense] += 1;
	}

	function onUpdate( _properties ) {
		_properties.MovementFatigueCostMult *= 0.67;
	}

	function addTooltip( _tooltips ) {
		_tooltips.push({
			id = 11,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Nggh_MagicConcept.Strings.charmed_units.Tooltip2
		});
	}

});

//LegendEnragedHyena
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendEnragedHyena, {
	StatMod = { Hitpoints = [-40, 0], Bravery = [-8, -8], Stamina = [-33, 0], MeleeSkill = [0, 0], RangedSkill = [0, 0], MeleeDefense = [4, 6], RangedDefense = [0, 0], Initiative = [0, 9] },
	Perks = ["Berserk"],
	Requirements = ["NggHCharmEnemyDirewolf"],
	Script = "player_beast/nggh_mod_hyena_player",
	PerkTree = "HyenaTree",
	Difficulty = 10,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 3, Meds = 0, Stash = 5, Healing = 0.0, Injury = 0.0, Repair = 0.0, Salvage = 0.0, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.3, Fletching = 0.0, Scout = 0.3, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.025, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.025, 0.0, 0.0, 0.025, 0.025],
		},
		ExcludedTalents = [2, 5],
		Names = "WolfNames",
	},

	function onBuildAttributes( _properties ) {
		if (m.TempData != null && m.TempData.IsMiniboss && _properties.ActionPoints < 16) _properties.ActionPoints += 2;
	}

	function onBuildPerkTree() {
		if (::Math.rand(1, 100) <= 67) addPerk(::Const.Perks.PerkDefs.Dodge, 1);

		addPerk(::Const.Perks.PerkDefs.Nimble, 4);
	}

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		_playerEntity.getFlags().add("frenzy");
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeDefense] < 2) _talents[::Const.Attributes.MeleeDefense] += 1;
	}

	function onUpdate( _properties ) {
		_properties.MovementFatigueCostMult *= 0.67;
	}

	function addTooltip( _tooltips ) {
		_tooltips.push({
			id = 11,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Nggh_MagicConcept.Strings.charmed_units.Tooltip2
		});
	}

});

//LegendBear
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendBear, {
	StatMod = { Hitpoints = [-125, -125], Bravery = [0, 0], Stamina = [-150, -150], MeleeSkill = [0, 0], RangedSkill = [0, 0], MeleeDefense = [0, 0], RangedDefense = [0, 0], Initiative = [0, 0] },
	Skills = ["actives/legend_bear_bite_skill", "actives/legend_bear_claws_skill", "actives/unstoppable_charge_skill"],
	Perks = ["Stalwart"],
	Requirements = ["NggHCharmEnemyDirewolf"],
	Script = "player_beast/nggh_mod_unhold_player",
	PerkTree = "BearTree", 
	Difficulty = 50,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 0, Stash = 20, Healing = 0.0, Injury = 0.0, Repair = 0.0, Salvage = 0.3, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.2, Fletching = 0.0, Scout = 0.0, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.0, 0.0, 0.025, 0.025, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [5, 7],
		Names = "BearNames",
	}

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		_playerEntity.getFlags().add("regen_armor")
		_playerEntity.setVariant(5);
	}

});

//LegendWhiteDirewolf
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendWhiteDirewolf, {
	StatMod = { Hitpoints = [-200, -150], Bravery = [-40, -25], Stamina = [-80, -40], MeleeSkill = [-12, -10], RangedSkill = [0, 0], MeleeDefense = [-8, -8], RangedDefense = [-8, -8], Initiative = [-45, -35] },
	Skills = ["racial/legend_werewolf_racial", "actives/legend_white_wolf_bite_skill", "actives/legend_white_wolf_howl_skill"],
	Perks = ["Footwork", "Rotation"],
	Requirements = ["NggHCharmEnemyDirewolf", "NggHCharmSpec"],
	Script = "player_beast/nggh_mod_direwolf_player",
	PerkTree = "WhiteWolfTree", 
	Difficulty = 25,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 3, Meds = 0, Stash = 5, Healing = 0.0, Injury = 0.0, Repair = 0.0, Salvage = 0.0, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.3, Fletching = 0.0, Scout = 0.3, Gathering = 0.1, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.03, 0.0, 0.0, 0.03, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.03, 0.03, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [2, 5],
		Names = "WolfNames",
	},

	function onBuildPerkTree() {
		if (::Math.rand(1, 100) <= 67) addPerk(::Const.Perks.PerkDefs.Dodge, 1);

		addPerk(::Const.Perks.PerkDefs.Nimble, 4);
	}

	function onfillTalentsValues( _talents ) {
		_talents[::Const.Attributes.MeleeSkill] = 3;
		if (_talents[::Const.Attributes.Initiative] < 3) _talents[::Const.Attributes.Initiative] += 1;
	}

	function onUpdate( _properties ) {
		_properties.MovementFatigueCostMult *= 0.6;
	}

	function addTooltip( _tooltips ) {
		_tooltips.push({
			id = 11,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Nggh_MagicConcept.Strings.charmed_units.Tooltip3
		});
	}

});

//LegendSkinGhoul
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendSkinGhoul, {
	StatMod = { Hitpoints = [-80, -60], Bravery = [-30, -15], Stamina = [-10, -10], MeleeSkill = [-20, -15], RangedSkill = [0, 0], MeleeDefense = [-12, -10], RangedDefense = [-7, -7], Initiative = [-25, -25] },
	Skills = ["actives/legend_skin_ghoul_claws_skill", "actives/legend_skin_ghoul_swallow_whole_skill", "traits/fearless_trait"],
	Requirements = ["NggHCharmEnemyGhoul", "NggHCharmSpec"],
	Script = "player_beast/nggh_mod_ghoul_player",
	PerkTree = "NachoTree", 
	Difficulty = 20,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 8, Stash = 9, Healing = 0.0, Injury = 0.0, Repair = 0.1, Salvage = 0.1, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.1, Fletching = 0.0, Scout = 0.1, Gathering = 0.2, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.025, 0.0, 0.0, 0.025, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [5,7],
		Names = "NachoNames",
	},

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		_playerEntity.setVariant(_enemyEntity.m.Head);
		_playerEntity.getFlags().set("has_eaten", true);
		_playerEntity.getFlags().set("Type", this.m.CharmID);
		for (local i = 0; i < ::Math.max(0, _enemyEntity.getSize() - 1); ++i) {
			_playerEntity.grow(true);
		}
	}

	function onSetup() {
		if (!::Tactical.isActive() && m.TempData != null && m.TempData.IsMiniboss)
			grow(true); // UwU champion nacho is always a big bear boi
	}

	function addTooltip( _tooltips ) {
		if (getContainer().getActor().getSize() > 1)
			_tooltips.push({
				id = 10,
				type = "text",
				icon = "ui/icons/asset_food.png",
				text = ::Nggh_MagicConcept.Strings.charmed_units.Tooltip1
			});
	}

});

//LegendStollwurm 
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendStollwurm, {
	StatMod = { Hitpoints = [-750, -550], Bravery = [-80, -50], Stamina = [-225, -200], MeleeSkill = [-10, -10], RangedSkill = [0, 0], MeleeDefense = [-10, -10], RangedDefense = [-5, -5], Initiative = [0, 0] },
	Skills = ["actives/legend_stollwurm_move_skill"],
	Perks = ["LegendMuscularity"],
	Requirements = ["NggHCharmEnemyLindwurm", "NggHCharmSpec"],
	Script = "player_beast/nggh_mod_lindwurm_player",
	PerkTree = "LindwurmTree", 
	Difficulty = 75,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 0, Stash = 15, Healing = 0.0, Injury = 0.0, Repair = 0.0, Salvage = 0.2, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.2, Fletching = 0.0, Scout = 0.1, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.0, 0.05, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [3,5,7],
		Names = "LindwurmNames",
	},

	function onSetup() {
		if (m.TempData != null && m.TempData.IsMiniboss) getContainer().add(::new("scripts/skills/traits/fearless_trait"));
	}

});

//LegendRockUnhold
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendRockUnhold, {
	StatMod = { Hitpoints = [-500, -500], Bravery = [-100, -100], Stamina = [-200, -200], MeleeSkill = [-10, -10], RangedSkill = [0, 0], MeleeDefense = [-5, -5], RangedDefense = [-5, -5], Initiative = [-5, -5] },
	Skills = ["racial/unhold_racial", "racial/legend_rock_unhold_racial", "actives/sweep_skill", "actives/sweep_zoc_skill", "actives/fling_back_skill"],
	Requirements = ["NggHCharmEnemyUnhold", "NggHCharmSpec"],
	Script = "player_beast/nggh_mod_unhold_player",
	PerkTree = "UnholdTree", 
	Difficulty = -60,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 0, Stash = 20, Healing = 0.0, Injury = 0.0, Repair = 0.0, Salvage = 0.3, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.2, Fletching = 0.0, Scout = 0.0, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.0, 0.0, 0.025, 0.0, 0.0, 0.0, 0.0, 0.025, 0.0, 0.0, 0.0, 0.0, 0.025, 0.025, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [5, 7],
		Names = "UnholdNames",
	},

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		_playerEntity.getFlags().add("regen_armor")
		_playerEntity.setVariant(4);
	}

});

//LegendRedbackSpider
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendRedbackSpider, {
	StatMod = { Hitpoints = [-50, -50], Bravery = [-20, -20], Stamina = [-30, -20], MeleeSkill = [-20, -10], RangedSkill = [0, 0], MeleeDefense = [-10, -10], RangedDefense = [-10, -10], Initiative = [-45, -35] },
	Skills = ["actives/legend_redback_spider_bite_skill", "racial/legend_redback_spider_racial"],
	Perks = ["BattleForged"],
	Requirements = ["NggHCharmEnemySpider", "NggHCharmSpec"],
	Script = "player_beast/nggh_mod_spider_player",
	PerkTree = "SpiderTree", 
	Difficulty = 25,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 0, Stash = 5, Healing = 0.0, Injury = 0.0, Repair = 0.0, Salvage = 0.0, Crafting = 0.1, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.2, Fletching = 0.0, Scout = 0.3, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.015, 0.015, 0.015, 0.05, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015],
		},
		ExcludedTalents = [1, 5],
		Names = "SpiderNames",
	},

	function onBuildAttributes( _properties ) {
		if (!::Nggh_MagicConcept.Mod.ModSettings.getSetting("balance_mode").getValue()) return;
		
		_properties.ArmorMax[0] = 120;
		_properties.ArmorMax[1] = 120;
		_properties.Armor[0] = ::Math.floor(_properties.Armor[0] / 2);
		_properties.Armor[1] = ::Math.floor(_properties.Armor[1] / 2);
	}

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		_playerEntity.setSize(_enemyEntity.m.Size);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeDefense] < 2) _talents[::Const.Attributes.MeleeDefense] = 2;
		if (_talents[::Const.Attributes.RangedDefense] < 2) _talents[::Const.Attributes.RangedDefense] += 1;
	}

	function onUpdate( _properties ) {
		_properties.MovementFatigueCostMult *= 0.75;
	}

	function addTooltip( _tooltips ) {
		_tooltips.push({
			id = 11,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Nggh_MagicConcept.Strings.charmed_units.Tooltip4
		});
	}

});

/* disable for now
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendDemonAlp, {
	StatMod = { Hitpoints = [0, 0], Bravery = [-50, -50], Stamina = [-50, -25], MeleeSkill = [-5, 5], RangedSkill = [-5, 5], MeleeDefense = [-5, -5], RangedDefense = [-5, -5], Initiative = [0, 0] },
	Skills = ["actives/nggh_mod_alp_hellfire_skill", "actives/horrific_scream"],
	Perks = ["Footwork"],
	Requirements = ["NggHCharmEnemyAlp", "NggHCharmSpec"],
	Script = "player_beast/nggh_mod_alp_player",
	PerkTree = "DemonAlpTree", 
	Difficulty = 0,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 5, Stash = 3, Healing = 0.1, Injury = 0.0, Repair = 0.0, Salvage = 0.0, Crafting = 0.1, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.0, Fletching = 0.0, Scout = 0.2, Gathering = 0.1, Training = 0.0, Enchanting = 0.5,
			Terrain = [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [2],
		Names = "GoblinNames",
	}

}); */

//LegendHexeLeader

//LegendGreenwoodSchrat
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendGreenwoodSchrat, {
	StatMod = { Hitpoints = [-300, -300], Bravery = [0, 0], Stamina = [-200, -150], MeleeSkill = [-15, -15], RangedSkill = [0, 0], MeleeDefense = [-5, -5], RangedDefense = [-5, -5], Initiative = [-10, 0] },
	Skills = ["racial/legend_greenwood_schrat_racial", "actives/legend_grow_greenwood_shield_skill"],
	Perks = ["SteelBrow"],
	Requirements = ["NggHCharmEnemySchrat", "NggHCharmSpec"],
	Script = "player_beast/nggh_mod_schrat_player",
	PerkTree = "SchratTree", 
	Difficulty = -10,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 10, Stash = 12, Healing = 0.2, Injury = 0.0, Repair = 0.0, Salvage = 0.0, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.0, Fletching = 0.0, Scout = 0.1, Gathering = 0.3, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.0, 0.0, 0.0, 0.075, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.05],
		},
		ExcludedTalents = [3, 5],
		Names = "SchratNames",
	}

});

//LegendGreenwoodSchratSmall
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendGreenwoodSchratSmall, {
	StatMod = { Hitpoints = [-25, -25], Bravery = [-25, -25], Stamina = [-100, -100], MeleeSkill = [-10, -10], RangedSkill = [0, 0], MeleeDefense = [-5, -5], RangedDefense = [-5, -5], Initiative = [-5, 5] },
	Skills = ["racial/schrat_racial"],
	Requirements = [],
	Script = "player_beast/nggh_mod_schrat_small_player",
	PerkTree = "SmallSchratTree", 
	Difficulty = -50,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 4, Stash = 5, Healing = 0.2, Injury = 0.0, Repair = 0.0, Salvage = 0.0, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.0, Fletching = 0.0, Scout = 0.1, Gathering = 0.2, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.0, 0.0, 0.0, 0.05, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.05],
		},
		ExcludedTalents = [0, 5],
		Names = "SchratNames",
	}

});

//LegendBasiliskDrone
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendBasiliskDrone, {
	StatMod = { Hitpoints = [-60, -40], Bravery = [-20, -10], Stamina = [-40, -30], MeleeSkill = [-10, -5], RangedSkill = [0, 0], MeleeDefense = [-2, 0], RangedDefense = [-2, 0], Initiative = [-15, -10] },
	Skills = ["actives/legend_basilisk_peck_skill"],
	Perks = ["CripplingStrikes"],
	Requirements = ["NggHCharmEnemyBasilisk"],
	Script = "player_beast/nggh_mod_basilisk_player",
	PerkTree = "BasiliskTree",
	Difficulty = 20,

	Custom = {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 0, Stash = 10, Healing = 0.0, Injury = 0.0, Repair = 0.0, Salvage = 0.1, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.2, Fletching = 0.0, Scout = 0.1, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015],
		},
		ExcludedTalents = [5],
		Names = "SerpentNames",
	},

});

//LegendBasiliskDroneLow
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendBasiliskDroneLow, {
	StatMod = { Hitpoints = [-45, -30], Bravery = [-15, -10], Stamina = [-30, -20], MeleeSkill = [-8, -4], RangedSkill = [0, 0], MeleeDefense = [-2, 0], RangedDefense = [-2, 0], Initiative = [-10, -5] },
	Skills = ["actives/legend_basilisk_peck_skill"],
	Requirements = ["NggHCharmEnemyBasilisk"],
	Script = "player_beast/nggh_mod_basilisk_player",
	PerkTree = "BasiliskTree",
	Difficulty = 10,

	Custom = {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 0, Stash = 10, Healing = 0.0, Injury = 0.0, Repair = 0.0, Salvage = 0.1, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.2, Fletching = 0.0, Scout = 0.1, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015],
		},
		ExcludedTalents = [5],
		Names = "SerpentNames",
	},

});

//LegendBasiliskSentry
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendBasiliskSentry, {
	StatMod = { Hitpoints = [-45, -30], Bravery = [-20, -10], Stamina = [-40, -30], MeleeSkill = [-10, -5], RangedSkill = [0, 0], MeleeDefense = [-2, 0], RangedDefense = [-5, -2], Initiative = [-15, -10] },
	Skills = ["actives/legend_basilisk_sentry_inject_skill", "actives/legend_basilisk_sentry_fowleye_skill"],
	Perks = ["ReachAdvantage"],
	Requirements = ["NggHCharmEnemyBasilisk", "NggHCharmSpec"],
	Script = "player_beast/nggh_mod_basilisk_player",
	PerkTree = "BasiliskSentryTree",
	Difficulty = 25,

	Custom = {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 0, Stash = 10, Healing = 0.0, Injury = 0.0, Repair = 0.0, Salvage = 0.1, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.2, Fletching = 0.0, Scout = 0.2, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015],
		},
		ExcludedTalents = [5],
		Names = "SerpentNames",
	},

});

//LegendSpiderCluster
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendSpiderCluster, {
	StatMod = { Hitpoints = [-20, -10], Bravery = [-10, -5], Stamina = [-20, -10], MeleeSkill = [-5, 0], RangedSkill = [0, 0], MeleeDefense = [0, 0], RangedDefense = [-5, -2], Initiative = [-40, -30] },
	Skills = ["actives/spider_bite_skill", "racial/legend_cluster_spider_racial"],
	Perks = ["Underdog"],
	Requirements = ["NggHCharmEnemySpider"],
	Script = "player_beast/nggh_mod_spider_cluster_player",
	PerkTree = "SpiderClusterTree",
	Difficulty = -10,

	Custom = {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 0, Stash = 0, Healing = 0.0, Injury = 0.0, Repair = 0.0, Salvage = 0.0, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.1, Fletching = 0.0, Scout = 0.2, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.015, 0.015, 0.015, 0.05, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015, 0.015],
		},
		ExcludedTalents = [1, 5],
		Names = "SpiderNames",
	},

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		_playerEntity.setSize(_enemyEntity.m.Size);
	}

});
