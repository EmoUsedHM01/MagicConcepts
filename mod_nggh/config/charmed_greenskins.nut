//OrcYoung = 13,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.OrcYoung, {
	StatMod = { Hitpoints = [-25, -15], Bravery = [-5, -5], Stamina = [-10, -10], MeleeSkill = [-2, -2], RangedSkill = [0, 0], MeleeDefense = [0, 0], RangedDefense = [0, 0], Initiative = [-10, -10] },
	Skills = ["actives/charge"],
	Requirements = [],
	Script = "nggh_mod_player_orc",
	PerkTree = "OrcYoung", 
	Difficulty = 10,

	Custom =  {
		BgModifiers = {
			Ammo = 13, ArmorParts = 5, Meds = 8, Stash = 10, Healing = 0.0, Injury = 0.0, Repair = 0.05, Salvage = 0.1, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.1, Fletching = 0.0, Scout = 0.0, Gathering = 0.0, Training = 0.05, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.025, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [7],
		Names = "OrcNames",
	},

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		if (::Math.rand(1, 100) <= 15) m.Titles.push(::Nggh_MagicConcept.Strings.charmed_units.Text2);
	}

	function onBuildPerkTree() {
	}

});

//OrcBerserker = 14,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.OrcBerserker, {
	StatMod = { Hitpoints = [-75, -55], Bravery = [-35, -25], Stamina = [-40, -40], MeleeSkill = [-10, -10], RangedSkill = [5, -5], MeleeDefense = [-5, -5], RangedDefense = [-5, -5], Initiative = [-25, -15] },
	Skills = ["effects/berserker_rage_effect", "actives/charge"],
	Perks = [],
	Requirements = ["NggHCharmEnemyOrk"],
	Script = "nggh_mod_player_orc",
	PerkTree = "OrcBerserker", 
	Difficulty = 35,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 10, Meds = 5, Stash = 15, Healing = 0.05, Injury = 0.05, Repair = 0.0, Salvage = 0.1, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.1, Fletching = 0.0, Scout = 0.0, Gathering = 0.0, Training = 0.1, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.025, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [5,7],
		Names = "OrcNames",
	},

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		m.Titles.extend(::Const.Strings.BarbarianTitles);
	}

	function onBuildPerkTree() {

		addPerkGroup(::Const.Perks.ViciousTree.Tree);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeSkill] == 0) _talents[::Const.Attributes.MeleeSkill] = 1;
	}

});

//OrcWarrior = 15,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.OrcWarrior, {
	StatMod = { Hitpoints = [-50, -50], Bravery = [-15, -10], Stamina = [-80, -80], MeleeSkill = [-10, -10], RangedSkill = [0, 0], MeleeDefense = [-3, -3], RangedDefense = [-5, -5], Initiative = [-15, -10] },
	Skills = ["actives/line_breaker"],
	Perks = ["Stalwart", "ShieldBash"],
	Requirements = ["NggHCharmEnemyOrk"],
	Script = "nggh_mod_player_orc",
	PerkTree = "OrcWarrior", 
	Difficulty = 25,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 10, Meds = 8, Stash = 15, Healing = 0.0, Injury = 0.0, Repair = 0.05, Salvage = 0.1, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.1, Fletching = 0.0, Scout = 0.0, Gathering = 0.0, Training = 0.1, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [3,5,7],
		Names = "OrcNames",
	},
	
	function onBuildPerkTree() {

		addPerkGroup(::Const.Perks.IndestructibleTree.Tree);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeDefense] < 3) _talents[::Const.Attributes.MeleeDefense] += 1;
	}

});

//OrcWarlord = 16,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.OrcWarlord, {
	StatMod = { Hitpoints = [-90, -65], Bravery = [-35, -25], Stamina = [-110, -110], MeleeSkill = [-15, -9], RangedSkill = [0, 0], MeleeDefense = [0, 0], RangedDefense = [0, 0], Initiative = [-5, -5] },
	Skills = ["actives/warcry", "actives/line_breaker", "perks/perk_captain"],
	Perks = ["Stalwart", "ShieldBash"],
	Requirements = ["NggHCharmEnemyOrk", "NggHCharmSpec"],
	Script = "nggh_mod_player_orc",
	PerkTree = "OrcWarlord", 
	Difficulty = 25,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 15, Meds = 10, Stash = 20, Healing = 0.05, Injury = 0.0, Repair = 0.0, Salvage = 0.2, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.2, Fletching = 0.0, Scout = 0.0, Gathering = 0.0, Training = 0.1, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [3,5,7],
		Names = "OrcWarlordNames",
	},

	function onBuildPerkTree() {
		addPerkGroup(::Const.Perks.InspirationalTree.Tree);
		addPerkGroup(::Const.Perks.IndestructibleTree.Tree);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.Bravery] < 3) _talents[::Const.Attributes.Bravery] += 1;
		if (_talents[::Const.Attributes.MeleeSkill] == 0) _talents[::Const.Attributes.MeleeSkill] += 1;
		if (_talents[::Const.Attributes.MeleeDefense] == 0) _talents[::Const.Attributes.MeleeDefense] += 1;
	}

});

//GoblinAmbusher = 39,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.GoblinAmbusher, {
	StatMod = { Hitpoints = [0, 0], Bravery = [-11, -10], Stamina = [-10, 0], MeleeSkill = [-7, -5], RangedSkill = [-12, -9], MeleeDefense = [-5, -3], RangedDefense = [-10, -5], Initiative = [-32, -29] },
	Skills = ["racial/goblin_ambusher_racial"],
	Perks = ["QuickHands"],
	Requirements = [],
	Script = "nggh_mod_player_goblin",
	PerkTree = "GoblinAmbusher",
	Difficulty = 10,

	Custom = {
		BgModifiers = {
			Ammo = 20, ArmorParts = 3, Meds = 5, Stash = 0, Healing = 0.0, Injury = 0.0, Repair = 0.0, Salvage = 0.0, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.2, Fletching = 0.1, Scout = 0.2, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.0, 0.0, 0.0, 0.05, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [0,1],
		ID = "background.hunter",
		Names = "GoblinNames",
	},

	function onBuildPerkTree() {
		if (::Math.rand(1, 100) <= 50) addPerk(::Const.Perks.PerkDefs.LegendBigGameHunter, 6);
		if (::Math.rand(1, 100) <= 25) addPerkGroup(::Const.Perks.NggH_GoblinMountTree.Tree);
	}

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		if (::Math.rand(1, 100) <= 40) m.Titles.extend(::Const.Strings.GoblinTitles);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.RangedSkill] < 3) _talents[::Const.Attributes.RangedSkill] += 1;
	}

});

//GoblinFighter = 40,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.GoblinFighter, {
	StatMod = { Hitpoints = [0, 0], Bravery = [-14, -15], Stamina = [-5, -5], MeleeSkill = [-12, -15], RangedSkill = [-12, -5], MeleeDefense = [-5, -5], RangedDefense = [-5, -5], Initiative = [-32, -29] },
	Perks = ["Backstabber"],
	Requirements = [],
	Script = "nggh_mod_player_goblin",
	PerkTree = "GoblinFighter",
	Difficulty = 10,

	Custom = {
		BgModifiers = {
			Ammo = 10, ArmorParts = 5, Meds = 5, Stash = 3, Healing = 0.0, Injury = 0.0, Repair = 0.1, Salvage = 0.0, Crafting = 0.075, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.1, Fletching = 0.0, Scout = 0.2, Gathering = 0.05, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.05, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.05, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [0,1,2],
		ID = "background.raider",
		Names = "GoblinNames",
	},

	function onBuildPerkTree() {
		if (::Math.rand(1, 100) <= 33) addPerk(::Const.Perks.PerkDefs.LegendBigGameHunter, 6);
		if (::Math.rand(1, 100) <= 33) addPerkGroup(::Const.Perks.NggH_GoblinMountTree.Tree);
	}

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		if (::Math.rand(1, 100) <= 40) m.Titles.extend(::Const.Strings.GoblinTitles);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeSkill] < 3 && _talents[::Const.Attributes.MeleeSkill] > 0) _talents[::Const.Attributes.MeleeSkill] += 1;
	}

});

//GoblinLeader = 41,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.GoblinLeader, {
	StatMod = { Hitpoints = [0, 0], Bravery = [-5, 0], Stamina = [-20, -20], MeleeSkill = [-17, -15], RangedSkill = [-15, -14], MeleeDefense = [-5, -5], RangedDefense = [-10, -10], Initiative = [-25, -23] },
	Skills = ["perks/perk_captain", "actives/goblin_whip"],
	Perks = ["LegendBackToBasics"],
	Requirements = ["NggHCharmEnemyGoblin"],
	Script = "nggh_mod_player_goblin",
	PerkTree = "GoblinLeader",
	Difficulty = 30,

	Custom =  {
		BgModifiers = {
			Ammo = 25, ArmorParts = 8, Meds = 10, Stash = 3, Healing = 0.0, Injury = 0.0, Repair = 0.0, Salvage = 0.0, Crafting = 0.1, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.1, Fletching = 0.0, Scout = 0.0, Gathering = 0.0, Training = 0.2, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [2],
		Names = "GoblinNames",
	},

	function onBuildPerkTree() {
		if (::Math.rand(1, 100) <= 25) addPerkGroup(::Const.Perks.NggH_GoblinMountTree.Tree);
	}

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		m.Titles.extend(::Const.Strings.GoblinTitles);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeSkill] < 3) _talents[::Const.Attributes.MeleeSkill] += 1;
		if (_talents[::Const.Attributes.RangedSkill] < 3) _talents[::Const.Attributes.RangedSkill] += 1;
	}

});

//GoblinShaman = 42,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.GoblinShaman, {
	StatMod = { Hitpoints = [0, 0], Bravery = [0, 0], Stamina = [0, 0], MeleeSkill = [-2, 0], RangedSkill = [-2, 0], MeleeDefense = [-5, -5], RangedDefense = [-10, -10], Initiative = [-25, -20] },
	Skills = ["racial/goblin_shaman_racial", "actives/root_skill", "actives/insects_skill", "actives/grant_night_vision_skill"],
	Requirements = ["NggHCharmEnemyGoblin"],
	Script = "nggh_mod_player_goblin",
	PerkTree = "GoblinShaman",
	Difficulty = 45,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 25, Stash = 0, Healing = 0.25, Injury = 0.25, Repair = 0.0, Salvage = 0.0, Crafting = 0.1, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.0, Fletching = 0.0, Scout = 0.0, Gathering = 0.1, Training = 0.0, Enchanting = 0.4,
			Terrain = [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [2,6,7],
		Names = "GoblinNames",
	},

	function onBuildPerkTree() {
		if (::Math.rand(1, 100) <= 20) addPerkGroup(::Const.Perks.NggH_GoblinMountTree.Tree);
	}

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		if (::Math.rand(1, 100) <= 50) this.m.Titles.push([::Nggh_MagicConcept.Strings.charmed_units.Text4, ::Nggh_MagicConcept.Strings.charmed_units.Text5]);
	}

});

//GoblinWolfrider = 43,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.GoblinWolfrider, {
	StatMod = { Hitpoints = [-20, -20], Bravery = [-15, -15], Stamina = [-55, -55], MeleeSkill = [-13, -13], RangedSkill = [-1, 1], MeleeDefense = [0, 0], RangedDefense = [-5, -5], Initiative = [-23, -27] },
	Perks = ["NggHGoblinMountTraining", "QuickHands"],
	Requirements = [],
	Script = "nggh_mod_player_goblin",
	PerkTree = "GoblinWolfrider",
	Difficulty = 12,

	Custom = {
		BgModifiers = {
			Ammo = 10, ArmorParts = 15, Meds = 0, Stash = 3, Healing = 0.0, Injury = 0.0, Repair = 0.15, Salvage = 0.0, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.2, Fletching = 0.0, Scout = 0.3, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.05, 0.0, 0.0, 0.05, 0.0, 0.0, 0.0, 0.0, 0.0, 0.05, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [1,7],
		ID = "background.raider",
		Names = "GoblinNames",
	},

	function onBuildAttributes( _properties ) {
		_properties.ActionPoints = 9;
	}

	function onBuildPerkTree() {
		if (::Math.rand(1, 100) <= 25) addPerk(::Const.Perks.PerkDefs.LegendBigGameHunter, 6);
		
		addPerkGroup(::Const.Perks.NggH_GoblinMountTree.Tree);
	}

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		if (::Math.rand(1, 100) <= 50) m.Titles.extend(::Const.Strings.GoblinTitles);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeDefense] < 3 && _talents[::Const.Attributes.MeleeDefense] > 0 && _talents[::Const.Attributes.MeleeSkill] < 3) _talents[::Const.Attributes.MeleeSkill] += 1;
	}

	function onAddEquipment() {
		getContainer().getActor().getItems().equip(::new("scripts/items/accessory/wolf_item"));
	}

});

//LegendOrcElite
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendOrcElite, {
	StatMod = { Hitpoints = [-100, -70], Bravery = [-35, -35], Stamina = [-120, -120], MeleeSkill = [-17, -9], RangedSkill = [-5, -2], MeleeDefense = [-5, -5], RangedDefense = [-5, -5], Initiative = [-25, -20] },
	Skills = ["actives/line_breaker"],
	Perks = ["Stalwart", "ShieldBash"],
	Requirements = ["NggHCharmEnemyOrk"],
	Script = "nggh_mod_player_orc",
	PerkTree = "LegendOrcElite", 
	Difficulty = 55,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 10, Meds = 10, Stash = 15, Healing = 0.0, Injury = 0.1, Repair = 0.0, Salvage = 0.30, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.15, Fletching = 0.0, Scout = 0.0, Gathering = 0.0, Training = 0.1, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [3,5,7],
		Names = "OrcNames",
	}
	
	function onBuildPerkTree() {

		addPerkGroup(::Const.Perks.IndestructibleTree.Tree);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeSkill] < 3) _talents[::Const.Attributes.MeleeSkill] += 1;
	}

});

// the stat changes of the new greenskins below are the ones of the unit they are based on, scaled by the difference in their stats

//LegendOrcTyrant
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendOrcTyrant, {
	StatMod = { Hitpoints = [-156, -113], Bravery = [-58, -42], Stamina = [-110, -110], MeleeSkill = [-19, -11], RangedSkill = [0, 0], MeleeDefense = [0, 0], RangedDefense = [0, 0], Initiative = [-6, -6] },
	Skills = ["actives/warcry", "actives/line_breaker", "perks/perk_captain"],
	Perks = ["Stalwart", "ShieldBash", "Brawny"],
	Requirements = ["NggHCharmEnemyOrk", "NggHCharmSpec"],
	Script = "nggh_mod_player_orc",
	PerkTree = "OrcWarlord",
	Difficulty = 42,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 15, Meds = 10, Stash = 20, Healing = 0.05, Injury = 0.0, Repair = 0.0, Salvage = 0.2, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.2, Fletching = 0.0, Scout = 0.0, Gathering = 0.0, Training = 0.1, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [3,5,7],
		Names = "OrcWarlordNames",
	},

	function onBuildPerkTree() {
		addPerkGroup(::Const.Perks.InspirationalTree.Tree);
		addPerkGroup(::Const.Perks.IndestructibleTree.Tree);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.Bravery] < 3) _talents[::Const.Attributes.Bravery] += 1;
		if (_talents[::Const.Attributes.MeleeSkill] == 0) _talents[::Const.Attributes.MeleeSkill] += 1;
		if (_talents[::Const.Attributes.MeleeDefense] == 0) _talents[::Const.Attributes.MeleeDefense] += 1;
	}

});

//LegendOrcMadBerserker
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendOrcMadBerserker, {
	StatMod = { Hitpoints = [-94, -69], Bravery = [-47, -33], Stamina = [-65, -65], MeleeSkill = [-12, -12], RangedSkill = [5, -5], MeleeDefense = [-5, -5], RangedDefense = [-5, -5], Initiative = [-38, -23] },
	Skills = ["effects/berserker_rage_effect", "actives/charge"],
	Perks = ["Adrenaline"],
	Requirements = ["NggHCharmEnemyOrk"],
	Script = "nggh_mod_player_orc",
	PerkTree = "OrcBerserker",
	Difficulty = 60,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 10, Meds = 5, Stash = 15, Healing = 0.05, Injury = 0.05, Repair = 0.0, Salvage = 0.1, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.1, Fletching = 0.0, Scout = 0.0, Gathering = 0.0, Training = 0.1, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.025, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [5,7],
		Names = "OrcNames",
	},

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		m.Titles.extend(::Const.Strings.BarbarianTitles);
	}

	function onBuildPerkTree() {

		addPerkGroup(::Const.Perks.ViciousTree.Tree);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeSkill] == 0) _talents[::Const.Attributes.MeleeSkill] = 1;
	}

});

//LegendGoblinFiend
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendGoblinFiend, {
	StatMod = { Hitpoints = [0, 0], Bravery = [-27, -29], Stamina = [-7, -7], MeleeSkill = [-13, -16], RangedSkill = [-12, -5], MeleeDefense = [-5, -5], RangedDefense = [-5, -5], Initiative = [-32, -29] },
	Perks = ["Backstabber", "CripplingStrikes"],
	Requirements = [],
	Script = "nggh_mod_player_goblin",
	PerkTree = "GoblinFighter",
	Difficulty = 30,

	Custom = {
		BgModifiers = {
			Ammo = 10, ArmorParts = 5, Meds = 5, Stash = 3, Healing = 0.0, Injury = 0.0, Repair = 0.1, Salvage = 0.0, Crafting = 0.075, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.1, Fletching = 0.0, Scout = 0.2, Gathering = 0.05, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.05, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.05, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [0,1,2],
		ID = "background.raider",
		Names = "GoblinNames",
	},

	function onBuildPerkTree() {
		if (::Math.rand(1, 100) <= 33) addPerk(::Const.Perks.PerkDefs.LegendBigGameHunter, 6);
		if (::Math.rand(1, 100) <= 33) addPerkGroup(::Const.Perks.NggH_GoblinMountTree.Tree);
	}

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		if (::Math.rand(1, 100) <= 40) m.Titles.extend(::Const.Strings.GoblinTitles);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeSkill] < 3 && _talents[::Const.Attributes.MeleeSkill] > 0) _talents[::Const.Attributes.MeleeSkill] += 1;
	}

});

//LegendGoblinHarrier
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendGoblinHarrier, {
	StatMod = { Hitpoints = [0, 0], Bravery = [-14, -15], Stamina = [-7, -7], MeleeSkill = [-14, -18], RangedSkill = [-12, -5], MeleeDefense = [-5, -5], RangedDefense = [-5, -5], Initiative = [-37, -33] },
	Perks = ["Backstabber", "Overwhelm"],
	Requirements = [],
	Script = "nggh_mod_player_goblin",
	PerkTree = "GoblinFighter",
	Difficulty = 20,

	Custom = {
		BgModifiers = {
			Ammo = 10, ArmorParts = 5, Meds = 5, Stash = 3, Healing = 0.0, Injury = 0.0, Repair = 0.1, Salvage = 0.0, Crafting = 0.075, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.1, Fletching = 0.0, Scout = 0.2, Gathering = 0.05, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.05, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.05, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [0,1,2],
		ID = "background.raider",
		Names = "GoblinNames",
	},

	function onBuildPerkTree() {
		if (::Math.rand(1, 100) <= 33) addPerk(::Const.Perks.PerkDefs.LegendBigGameHunter, 6);
		if (::Math.rand(1, 100) <= 33) addPerkGroup(::Const.Perks.NggH_GoblinMountTree.Tree);
	}

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		if (::Math.rand(1, 100) <= 40) m.Titles.extend(::Const.Strings.GoblinTitles);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeSkill] < 3 && _talents[::Const.Attributes.MeleeSkill] > 0) _talents[::Const.Attributes.MeleeSkill] += 1;
	}

});

//LegendGoblinTribeDefender
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendGoblinTribeDefender, {
	StatMod = { Hitpoints = [0, 0], Bravery = [-13, -12], Stamina = [-12, 0], MeleeSkill = [-7, -5], RangedSkill = [-12, -9], MeleeDefense = [-5, -3], RangedDefense = [-10, -5], Initiative = [-16, -15] },
	Perks = ["LegendBallistics"],
	Requirements = [],
	Script = "nggh_mod_player_goblin",
	PerkTree = "GoblinAmbusher",
	Difficulty = 16,

	Custom = {
		BgModifiers = {
			Ammo = 20, ArmorParts = 3, Meds = 5, Stash = 0, Healing = 0.0, Injury = 0.0, Repair = 0.0, Salvage = 0.0, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.2, Fletching = 0.1, Scout = 0.2, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.0, 0.0, 0.0, 0.05, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [0,1],
		ID = "background.hunter",
		Names = "GoblinNames",
	},

	function onBuildPerkTree() {
		if (::Math.rand(1, 100) <= 50) addPerk(::Const.Perks.PerkDefs.LegendBigGameHunter, 6);
		if (::Math.rand(1, 100) <= 25) addPerkGroup(::Const.Perks.NggH_GoblinMountTree.Tree);
	}

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		if (::Math.rand(1, 100) <= 40) m.Titles.extend(::Const.Strings.GoblinTitles);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.RangedSkill] < 3) _talents[::Const.Attributes.RangedSkill] += 1;
	}

});

//LegendGoblinWitchDoctor
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendGoblinWitchDoctor, {
	StatMod = { Hitpoints = [0, 0], Bravery = [0, 0], Stamina = [0, 0], MeleeSkill = [-3, 0], RangedSkill = [-2, 0], MeleeDefense = [-5, -5], RangedDefense = [-10, -10], Initiative = [-30, -24] },
	Skills = ["racial/goblin_shaman_racial", "actives/root_skill", "actives/insects_skill", "actives/grant_night_vision_skill"],
	Perks = ["LegendTrueBeliever"],
	Requirements = ["NggHCharmEnemyGoblin"],
	Script = "nggh_mod_player_goblin",
	PerkTree = "GoblinShaman",
	Difficulty = 60,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 0, Meds = 25, Stash = 0, Healing = 0.25, Injury = 0.25, Repair = 0.0, Salvage = 0.0, Crafting = 0.1, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.0, Fletching = 0.0, Scout = 0.0, Gathering = 0.1, Training = 0.0, Enchanting = 0.4,
			Terrain = [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [2,6,7],
		Names = "GoblinNames",
	},

	function onBuildPerkTree() {
		if (::Math.rand(1, 100) <= 20) addPerkGroup(::Const.Perks.NggH_GoblinMountTree.Tree);
	}

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		if (::Math.rand(1, 100) <= 50) this.m.Titles.push([::Nggh_MagicConcept.Strings.charmed_units.Text4, ::Nggh_MagicConcept.Strings.charmed_units.Text5]);
	}

});

// riders keep the hitpoints, stamina and initiative of a goblin, the rest of their stats belong to the mount

//LegendGoblinDirewolfRider
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendGoblinDirewolfRider, {
	StatMod = { Hitpoints = [-120, -120], Bravery = [-20, -20], Stamina = [-45, -45], MeleeSkill = [-13, -13], RangedSkill = [-1, 1], MeleeDefense = [0, 0], RangedDefense = [-5, -5], Initiative = [-43, -47] },
	Perks = ["NggHGoblinMountTraining", "QuickHands", "CripplingStrikes"],
	Requirements = [],
	Script = "nggh_mod_player_goblin",
	PerkTree = "GoblinWolfrider",
	Difficulty = 20,

	Custom = {
		BgModifiers = {
			Ammo = 10, ArmorParts = 15, Meds = 0, Stash = 3, Healing = 0.0, Injury = 0.0, Repair = 0.15, Salvage = 0.0, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.2, Fletching = 0.0, Scout = 0.3, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.05, 0.0, 0.0, 0.05, 0.0, 0.0, 0.0, 0.0, 0.0, 0.05, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [1,7],
		ID = "background.raider",
		Names = "GoblinNames",
	},

	function onBuildAttributes( _properties ) {
		_properties.ActionPoints = 9;
	}

	function onBuildPerkTree() {
		if (::Math.rand(1, 100) <= 25) addPerk(::Const.Perks.PerkDefs.LegendBigGameHunter, 6);

		addPerkGroup(::Const.Perks.NggH_GoblinMountTree.Tree);
	}

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		if (::Math.rand(1, 100) <= 50) m.Titles.extend(::Const.Strings.GoblinTitles);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeDefense] < 3 && _talents[::Const.Attributes.MeleeDefense] > 0 && _talents[::Const.Attributes.MeleeSkill] < 3) _talents[::Const.Attributes.MeleeSkill] += 1;
	}

	function onAddEquipment() {
		local mount;

		if (::Is_AccessoryCompanions_Exist) {
			mount = ::new("scripts/items/accessory/wardog_item");
			mount.setType(::Const.Companions.TypeList.Direwolf);
		}
		else {
			mount = ::new("scripts/items/accessory/wolf_item");
		}

		getContainer().getActor().getItems().equip(mount);
	}

});

//LegendGoblinWhiteDirewolfRider
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendGoblinWhiteDirewolfRider, {
	StatMod = { Hitpoints = [-160, -160], Bravery = [-25, -25], Stamina = [-55, -55], MeleeSkill = [-16, -16], RangedSkill = [-1, 1], MeleeDefense = [0, 0], RangedDefense = [-5, -5], Initiative = [-53, -57] },
	Perks = ["NggHGoblinMountTraining", "QuickHands", "CripplingStrikes"],
	Requirements = ["NggHCharmEnemyGoblin"],
	Script = "nggh_mod_player_goblin",
	PerkTree = "GoblinWolfrider",
	Difficulty = 32,

	Custom = {
		BgModifiers = {
			Ammo = 10, ArmorParts = 15, Meds = 0, Stash = 3, Healing = 0.0, Injury = 0.0, Repair = 0.15, Salvage = 0.0, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.2, Fletching = 0.0, Scout = 0.3, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.05, 0.0, 0.0, 0.05, 0.0, 0.0, 0.0, 0.0, 0.0, 0.05, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [1,7],
		ID = "background.raider",
		Names = "GoblinNames",
	},

	function onBuildAttributes( _properties ) {
		_properties.ActionPoints = 9;
	}

	function onBuildPerkTree() {
		if (::Math.rand(1, 100) <= 25) addPerk(::Const.Perks.PerkDefs.LegendBigGameHunter, 6);

		addPerkGroup(::Const.Perks.NggH_GoblinMountTree.Tree);
	}

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		if (::Math.rand(1, 100) <= 50) m.Titles.extend(::Const.Strings.GoblinTitles);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeDefense] < 3 && _talents[::Const.Attributes.MeleeDefense] > 0 && _talents[::Const.Attributes.MeleeSkill] < 3) _talents[::Const.Attributes.MeleeSkill] += 1;
	}

	function onAddEquipment() {
		getContainer().getActor().getItems().equip(::new("scripts/items/accessory/legend_white_wolf_item"));
	}

});

//LegendOrcBehemoth
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendOrcBehemoth, {
	StatMod = { Hitpoints = [-420, -400], Bravery = [-20, -15], Stamina = [-200, -200], MeleeSkill = [-12, -10], RangedSkill = [0, 0], MeleeDefense = [-7, -5], RangedDefense = [-5, -5], Initiative = [-7, 1] },
	Skills = ["actives/line_breaker", "effects/legend_taste_the_pain_effect"],
	Perks = ["Stalwart"]
	Requirements = ["NggHCharmEnemyOrk", "NggHCharmSpec"],
	Script = "nggh_mod_player_orc",
	PerkTree = "LegendOrcBehemoth", 
	Difficulty = 105,

	Custom =  {
		BgModifiers = {
			Ammo = 0, ArmorParts = 20, Meds = 0, Stash = 30, Healing = 0.0, Injury = 0.0, Repair = 0.0, Salvage = 0.3, Crafting = 0.0, Barter = 0.0, ToolConsumption = 0.0, MedConsumption = 0.0, Hunting = 0.2, Fletching = 0.0, Scout = 0.0, Gathering = 0.0, Training = 0.0, Enchanting = 0.0,
			Terrain = [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
		},
		ExcludedTalents = [5,7],
		Names = "OrcNames",
	},
	
	function onBuildPerkTree() {

		addPerkGroup(::Const.Perks.LargeTree.Tree);
	}

});
