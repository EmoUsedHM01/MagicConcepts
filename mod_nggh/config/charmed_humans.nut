//Necromancer = 0,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Necromancer, {
	StatMod = { Hitpoints = [0, 0], Bravery = [-10, -20], Stamina = [0, 0], MeleeSkill = [0, 0], RangedSkill = [0, 0], MeleeDefense = [0, 0], RangedDefense = [0, 0], Initiative = [0, 0] },
	Skills = [],
	Perks = ["LegendRaiseUndead"],
	Requirements = ["NggHCharmWords"],
	Background = "legend_necromancer_background",
	Difficulty = 33,

	function onBuildPerkTree() {
		addPerkGroup(::Const.Perks[::MSU.Array.rand([("FleshShapingMagicTree" in ::Const.Perks) ? "FleshShapingMagicTree" : "ZombieMagicTree", "SkeletonMagicTree", "VampireMagicTree"])].Tree);
	}

});

//Zombie = 1,

//ZombieYeoman = 2,

//ZombieKnight = 3,

//ZombieBoss = 4,

//SkeletonLight = 5,

//SkeletonMedium = 6,

//SkeletonHeavy = 7,

//SkeletonPriest = 8,

//SkeletonBoss = 9,

//Vampire = 10,

//Ghost = 11,

//Militia = 17,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Militia, {
	StatMod = { Hitpoints = [-2, 2], Bravery = [-2, 2], Stamina = [-2, 2], MeleeSkill = [-2, 2], RangedSkill = [-2, 2], MeleeDefense = [-2, 2], RangedDefense = [-2, 2], Initiative = [-2, 2] },
	Background = "militia_background",
	Difficulty = -5,

});

//MilitiaRanged = 18,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.MilitiaRanged, {
	StatMod = { Hitpoints = [-2, 2], Bravery = [-2, 2], Stamina = [-2, 2], MeleeSkill = [-2, 2], RangedSkill = [-2, 2], MeleeDefense = [-2, 2], RangedDefense = [-2, 2], Initiative = [-2, 2] },
	Background = "poacher_background",
	Difficulty = -5,

});

//MilitiaVeteran = 19,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.MilitiaVeteran, {
	StatMod = { Hitpoints = [-2, 2], Bravery = [-2, 2], Stamina = [-2, 2], MeleeSkill = [-2, 2], RangedSkill = [-2, 2], MeleeDefense = [-2, 2], RangedDefense = [-2, 2], Initiative = [-2, 2] },
	Perks = ["LegendSpecialistMilitia"],
	Background = "retired_soldier_background",
	Difficulty = 0,

});

//MilitiaCaptain = 20,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.MilitiaCaptain, {
	StatMod = { Hitpoints = [-2, 2], Bravery = [-2, 2], Stamina = [-2, 2], MeleeSkill = [-2, 2], RangedSkill = [-2, 2], MeleeDefense = [-2, 2], RangedDefense = [-2, 2], Initiative = [-2, 2] },
	Skills = ["perks/perk_captain"],
	Perks = ["LegendSpecialistMilitia"],
	Background = "retired_soldier_background",
	Difficulty = 10,

});

//BountyHunter = 21,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.BountyHunter, {
	StatMod = { Hitpoints = [-25, -10], Bravery = [-20, -15], Stamina = [-5, -5], MeleeSkill = [-12, -8], RangedSkill = [-5, 0], MeleeDefense = [-8, -5], RangedDefense = [-5, 0], Initiative = [0, 0] },
	Perks = ["Rotation", "Footwork"],
	Requirements = ["NggHCharmWords"],
	Background = "sellsword_background",
	Difficulty = 15,

});

//Peasant = 22,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Peasant, {
	StatMod = { Hitpoints = [-2, 2], Bravery = [-2, 2], Stamina = [-2, 2], MeleeSkill = [-2, 2], RangedSkill = [-2, 2], MeleeDefense = [-2, 2], RangedDefense = [-2, 2], Initiative = [-2, 2] },
	Background = "farmhand_background",
	Difficulty = -25,

});

//CaravanHand = 23,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.CaravanHand, {
	StatMod = { Hitpoints = [-2, 2], Bravery = [-2, 2], Stamina = [-2, 2], MeleeSkill = [-2, 2], RangedSkill = [-2, 2], MeleeDefense = [-2, 2], RangedDefense = [-2, 2], Initiative = [-2, 2] },
	Background = "caravan_hand_background",
	Difficulty = 0,

});

//CaravanGuard = 24,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.CaravanGuard, {
	StatMod = { Hitpoints = [-12, -10], Bravery = [-15, -12], Stamina = [-25, -20], MeleeSkill = [-10, -8], RangedSkill = [0, 0], MeleeDefense = [-2, 0], RangedDefense = [-2, 0], Initiative = [-10, 0] },
	Perks = ["Recover"],
	Background = "sellsword_background",
	Difficulty = 10,
	Custom = {ID = "background.caravan_hand"},

});

//CaravanDonkey = 25,

//Footman = 26,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Footman, {
	StatMod = { Hitpoints = [-7, -15], Bravery = [-10, -10], Stamina = [-10, -10], MeleeSkill = [-8, -8], RangedSkill = [-5, -5], MeleeDefense = [0, -5], RangedDefense = [0, -3], Initiative = [-10, -10] },
	Perks = ["Rotation"],
	Background = "legend_foot_soldier_background",
	Difficulty = 10,

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeDefense] < 2) _talents[::Const.Attributes.MeleeDefense] += 1;
	}

});

//Greatsword = 27,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Greatsword, {
	StatMod = { Hitpoints = [-25, -25], Bravery = [-15, -10], Stamina = [-15, -10], MeleeSkill = [-8, -8], RangedSkill = [0, 0], MeleeDefense = [-10, -5], RangedDefense = [0, 0], Initiative = [-5, 0] },
	Perks = ["Rotation", "LoneWolf"],
	Requirements = ["NggHCharmWords"],
	Background = "legend_house_guard_background",
	Difficulty = 30,

	function onBuildPerkTree() {

		addPerkGroup(::Const.Perks.SwordTree.Tree);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeSkill] < 3) _talents[::Const.Attributes.MeleeSkill] += 1;
	}

});

//Billman = 28,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Billman, {
	StatMod = { Hitpoints = [-15, -15], Bravery = [-10, -10], Stamina = [-10, -10], MeleeSkill = [-8, -8], RangedSkill = [-5, -5], MeleeDefense = [0, -5], RangedDefense = [0, -3], Initiative = [-2, 0] },
	Perks = ["Rotation", "Backstabber"],
	Background = "beast_hunter_background",
	Difficulty = 10,
	Custom = {ID = "background.legend_foot_soldier"},

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeSkill] == 0) _talents[::Const.Attributes.MeleeSkill] += 1;
	}

});

//Arbalester = 29,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Arbalester, {
	StatMod = { Hitpoints = [-12, -7], Bravery = [-10, -10], Stamina = [-10, -10], MeleeSkill = [0, 0], RangedSkill = [0, 0], MeleeDefense = [-2, -1], RangedDefense = [0, 0], Initiative = [0, 0] },
	Perks = ["Rotation"],
	Background = "legend_arbalester_background",
	Difficulty = 10,

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.RangedSkill] < 2) _talents[::Const.Attributes.RangedSkill] += 1;
	}

});

//StandardBearer = 30,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.StandardBearer, {
	StatMod = { Hitpoints = [-20, -15], Bravery = [-12, -10], Stamina = [-30, -15], MeleeSkill = [-5, -5], RangedSkill = [0, 0], MeleeDefense = [0, 0], RangedDefense = [0, 0], Initiative = [-5, -5] },
	Skills = ["perks/perk_captain"],
	Perks = ["Rotation", "InspiringPresence"],
	Requirements = ["NggHCharmWords"],
	Background = "legend_man_at_arms_background",
	Difficulty = 35,
	Custom = {ID = "background.legend_man_at_arms"},

	function onBuildPerkTree() {
		addPerkGroup(::Const.Perks.InspirationalTree.Tree);
	}

	function onfillTalentsValues( _talents ) {
		_talents[::Const.Attributes.Bravery] = 3;
	}

});

//Sergeant = 31,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Sergeant, {
	StatMod = { Hitpoints = [-30, -30], Bravery = [-20, -10], Stamina = [-15, -10], MeleeSkill = [-15, -10], RangedSkill = [0, 0], MeleeDefense = [-10, -7], RangedDefense = [0, 0], Initiative = [-15, -10] },
	Perks = ["Rotation", "Duelist", "RallyTheTroops"],
	Requirements = ["NggHCharmWords"],
	Background = "adventurous_noble_background",
	Difficulty = 45,

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		_playerEntity.setTitle(::Nggh_MagicConcept.Strings.charmed_units.Text3);
	}

	function onBuildPerkTree() {
		addPerkGroup(::Const.Perks.InspirationalTree.Tree);
		addPerkGroup(::Const.Perks.IndestructibleTree.Tree);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeSkill] < 2) _talents[::Const.Attributes.MeleeSkill] += 1;
		if (_talents[::Const.Attributes.Bravery] < 2) _talents[::Const.Attributes.Bravery] += 1;
	}

});

//Knight = 32,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Knight, {
	StatMod = { Hitpoints = [-35, -35], Bravery = [-25, -15], Stamina = [-20, -15], MeleeSkill = [-20, -20], RangedSkill = [0, 0], MeleeDefense = [-10, -7], RangedDefense = [0, 5], Initiative = [0, 5] },
	Skills = ["perks/perk_captain"],
	Perks = ["Rotation", "Brawny"],
	Requirements = ["NggHCharmWords"],
	Background = "hedge_knight_background",
	Difficulty = 45,

	function onBuildPerkTree() {
		addPerkGroup(::Const.Perks.InspirationalTree.Tree);
		addPerkGroup(::Const.Perks.MartyrTree.Tree);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeSkill] < 3) _talents[::Const.Attributes.MeleeSkill] += 1;
		if (_talents[::Const.Attributes.MeleeDefense] < 3) _talents[::Const.Attributes.MeleeDefense] += 1;
	}

});

//MilitaryDonkey = 33,

//BanditThug = 34,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.BanditThug, {
	StatMod = { Hitpoints = [-2, 2], Bravery = [-2, 2], Stamina = [-2, 2], MeleeSkill = [-2, 2], RangedSkill = [-2, 2], MeleeDefense = [-2, 2], RangedDefense = [-2, 2], Initiative = [-2, 2] },
	Background = "beggar_background",
	Difficulty = -2,
});

//BanditPoacher = 35,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.BanditPoacher, {
	StatMod = { Hitpoints = [-2, 2], Bravery = [-2, 2], Stamina = [-2, 2], MeleeSkill = [-2, 2], RangedSkill = [-2, 2], MeleeDefense = [-2, 2], RangedDefense = [-2, 2], Initiative = [-2, 2] },
	Background = "poacher_background",
	Difficulty = -3,
});

//BanditMarksman = 36,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.BanditMarksman, {
	StatMod = { Hitpoints = [-5, -5], Bravery = [-5, -5], Stamina = [-5, 0], MeleeSkill = [-2, 2], RangedSkill = [-5, 2], MeleeDefense = [0, 0], RangedDefense = [-2, 2], Initiative = [0, 0] },
	Background = "hunter_background",
	Difficulty = 5,
});

//BanditRaider = 37,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.BanditRaider, {
	StatMod = { Hitpoints = [-15, -15], Bravery = [-20, -15], Stamina = [-25, -15], MeleeSkill = [-8, -5], RangedSkill = [-5, -5], MeleeDefense = [-5, -5], RangedDefense = [-5, -5], Initiative = [-15, -5] },
	Background = "raider_background",
	Difficulty = 5,

	function onBuildPerkTree() {
	}

});

//BanditLeader = 38,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.BanditLeader, {
	StatMod = { Hitpoints = [-30, -30], Bravery = [-30, -30], Stamina = [-30, -25], MeleeSkill = [-13, -10], RangedSkill = [-10, -8], MeleeDefense = [-15, -8], RangedDefense = [-8, -5], Initiative = [-20, -15] },
	Skills = ["perks/perk_captain"],
	Perks = ["NineLives"],
	Requirements = ["NggHCharmWords"],
	Background = "orc_slayer_background",
	Difficulty = 15,
	Custom = {ID = "background.raider"},

	function onBuildPerkTree() {
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeSkill] < 3) _talents[::Const.Attributes.MeleeSkill] += 1;
	}

});

//Wolf = 44,

//Wardog = 45,

//ArmoredWardog = 46,

//Mercenary = 47,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Mercenary, {
	StatMod = { Hitpoints = [-35, -25], Bravery = [-20, -10], Stamina = [-25, -20], MeleeSkill = [-13, -8], RangedSkill = [-10, -5], MeleeDefense = [-8, -5], RangedDefense = [-10, 0], Initiative = [-20, -10] },
	Perks = ["Overwhelm"],
	Requirements = ["NggHCharmWords"],
	Background = "sellsword_background",
	Difficulty = 10,

	function onfillTalentsValues( _talents ) {
		if (::Math.rand(1, 100) <= 50) {
			if (_talents[::Const.Attributes.MeleeSkill] < 2) _talents[::Const.Attributes.MeleeSkill] += 1;
		}
		else {
			if (_talents[::Const.Attributes.MeleeDefense] < 2) _talents[::Const.Attributes.MeleeDefense] += 1;
		}
	}

});

//MercenaryRanged = 48,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.MercenaryRanged, {
	StatMod = { Hitpoints = [-10, -10], Bravery = [-20, -10], Stamina = [-20, -20], MeleeSkill = [-10, -10], RangedSkill = [0, 0], MeleeDefense = [-2, 0], RangedDefense = [0, 0], Initiative = [0, 0] },
	Perks = ["Overwhelm", "Footwork"],
	Requirements = ["NggHCharmWords"],
	Background = "sellsword_background",
	Difficulty = 12,
	Custom =  {ExcludedTalents = [4, 6]}

	function onBuildPerkTree() {

		addPerkGroup(::Const.Perks.CrossbowTree.Tree);
		addPerkGroup(::Const.Perks.BowTree.Tree);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.RangedSkill] < 2) _talents[::Const.Attributes.RangedSkill] += 1;
	}

});

//Swordmaster = 49,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Swordmaster, {
	StatMod = { Hitpoints = [-30, -20], Bravery = [-30, -20], Stamina = [-15, -15], MeleeSkill = [-25, -15], RangedSkill = [-10, -10], MeleeDefense = [-35, -30], RangedDefense = [-15, -10], Initiative = [-5, -5] },
	Perks = ["Duelist", "SpecSword"],
	Requirements = ["NggHCharmAppearance"],
	Background = "swordmaster_background",
	Difficulty = 75,
	Custom =  {ExcludedTalents = [0,5,7]}

	function onBuildPerkTree() {
	}

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		m.Titles = [];
		m.Titles.extend(::Const.Strings.SwordmasterTitles);
	}

	function onfillTalentsValues( _talents ) {
		_talents[::Const.Attributes.MeleeSkill] = 3;
	}
});

//HedgeKnight = 50,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.HedgeKnight, {
	StatMod = { Hitpoints = [-50, -30], Bravery = [-30, -20], Stamina = [-15, -15], MeleeSkill = [-25, -25], RangedSkill = [0, 0], MeleeDefense = [-15, -10], RangedDefense = [-12, -8], Initiative = [-15, -5] },
	Perks = ["DevastatingStrikes", "SteelBrow", "Brawny"],
	Requirements = ["NggHCharmAppearance"],
	Background = "hedge_knight_background",
	Difficulty = 60,
	Custom =  {ExcludedTalents = [3,5,7]},

	function onBuildPerkTree() {
		
		addPerkGroup(::Const.Perks.IndestructibleTree.Tree);
	}

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		m.Titles = [];
		m.Titles.extend(::Const.Strings.HedgeKnightTitles);
	}

	function onfillTalentsValues( _talents ) {
		_talents[::Const.Attributes.Hitpoints] = 3;
	}

});

//MasterArcher = 51,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.MasterArcher, {
	StatMod = { Hitpoints = [-20, -15], Bravery = [-10, 0], Stamina = [-15, -15], MeleeSkill = [-5, -5], RangedSkill = [-15, -5], MeleeDefense = [-5, -5], RangedDefense = [0, 0], Initiative = [-25, -10] },
	Perks = ["Bullseye", "QuickHands", "SpecCrossbow", "SpecBow"],
	Requirements = ["NggHCharmAppearance"],
	Background = "legend_master_archer_background",
	Difficulty = 70,
	Custom =  {ExcludedTalents = [3,4]},

	function onBuildPerkTree() {
		
		addPerkGroup(::Const.Perks.FastTree.Tree);
		addPerk(::Const.Perks.PerkDefs.LegendBigGameHunter, 6);
	}

	function onfillTalentsValues( _talents ) {
		_talents[::Const.Attributes.RangedSkill] = 3;
	}

});

//Cultist = 53,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Cultist, {
	StatMod = { Hitpoints = [0, 0], Bravery = [0, 0], Stamina = [0, 0], MeleeSkill = [0, 0], RangedSkill = [0, 0], MeleeDefense = [0, 0], RangedDefense = [0, 0], Initiative = [0, 0] },
	Perks = ["Nimble", "Backstabber"],
	Background = "cultist_background",
	Difficulty = 33,
});

//SpiderEggs = 60,

//Hexe = 62,

//Wildman = 65,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Wildman, {
	StatMod = { Hitpoints = [-2, 2], Bravery = [-2, 2], Stamina = [-2, 2], MeleeSkill = [-2, 2], RangedSkill = [-2, 2], MeleeDefense = [-2, 2], RangedDefense = [-2, 2], Initiative = [-2, 2] },
	Background = "wildman_background",
	Difficulty = 0,
});

//KrakenTentacle = 67,

//ZombieBetrayer = 68,

//AlpShadow = 69,

//BarbarianThrall = 70,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.BarbarianThrall, {
	StatMod = { Hitpoints = [-10, -5], Bravery = [-2, 2], Stamina = [-2, 2], MeleeSkill = [-2, 2], RangedSkill = [-2, 2], MeleeDefense = [0, 0], RangedDefense = [0, 0], Initiative = [-2, 2] },
	Skills = ["actives/barbarian_fury_skill"],
	Background = "barbarian_background",
	Difficulty = 0,

	function onBuildPerkTree() {
	}

});

//BarbarianMarauder = 71,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.BarbarianMarauder, {
	StatMod = { Hitpoints = [-40, -40], Bravery = [-20, -15], Stamina = [-10, -10], MeleeSkill = [-5, -5], RangedSkill = [-7, -5], MeleeDefense = [-5, -5], RangedDefense = [-3, -3], Initiative = [-15, -5] },
	Skills = ["actives/barbarian_fury_skill"],
	Background = "barbarian_background",
	Difficulty = 5,

	function onBuildPerkTree() {
	}

});

//BarbarianChampion = 72,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.BarbarianChampion, {
	StatMod = { Hitpoints = [-50, -50], Bravery = [-20, -20], Stamina = [-25, -25], MeleeSkill = [-15, -10], RangedSkill = [-8, -8], MeleeDefense = [-10, -5], RangedDefense = [0, 0], Initiative = [-15, -5] },
	Skills = ["actives/barbarian_fury_skill"],
	Perks = ["Brawny", "DevastatingStrikes"],
	Requirements = ["NggHCharmWords"],
	Background = "barbarian_background",
	Difficulty = 42,

	function onBuildPerkTree() {
	}

});

//BarbarianDrummer = 73,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.BarbarianDrummer, {
	StatMod = { Hitpoints = [-20, -20], Bravery = [-30, -20], Stamina = [-20, -10], MeleeSkill = [-5, -5], RangedSkill = [0, 0], MeleeDefense = [-5, -5], RangedDefense = [0, 0], Initiative = [-5, -5] },
	Skills = ["actives/barbarian_fury_skill"],
	Background = "minstrel_background",
	Difficulty = 0,
	Custom = {ID = "background.barbarian"},

	function onBuildPerkTree() {
	}

});

//BarbarianBeastmaster = 74,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.BarbarianBeastmaster, {
	StatMod = { Hitpoints = [-20, -20], Bravery = [-30, -20], Stamina = [-20, -10], MeleeSkill = [-5, -5], RangedSkill = [0, 0], MeleeDefense = [-5, -5], RangedDefense = [0, 0], Initiative = [-5, -5] },
	Skills = ["actives/barbarian_fury_skill", "actives/crack_the_whip_skill"],
	Requirements = ["NggHCharmWords"],
	Background = "cultist_background",
	Difficulty = 10,
	Custom = {ID = "background.houndmaster"},

	function onBuildPerkTree() {
	}

});

//BarbarianChosen = 77,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.BarbarianChosen, {
	StatMod = { Hitpoints = [-50, -50], Bravery = [-20, -15], Stamina = [-25, -25], MeleeSkill = [-10, -10], RangedSkill = [-8, -8], MeleeDefense = [-10, 0], RangedDefense = [0, 0], Initiative = [-15, -5] },
	Skills = ["actives/barbarian_fury_skill"],
	Perks = ["DevastatingStrikes", "Brawny", "SteelBrow"],
	Requirements = ["NggHCharmAppearance"],
	Background = "orc_slayer_background",
	Difficulty = 40,
	Custom = {ID = "background.barbarian"},

	function onBuildPerkTree() {
		
		addPerkGroup(::Const.Perks.ViciousTree.Tree);
	},

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeSkill] < 2) _talents[::Const.Attributes.MeleeSkill] = 2;
		if (_talents[::Const.Attributes.MeleeDefense] < 2) _talents[::Const.Attributes.MeleeDefense] = 2;
	}

});

//Warhound = 78,

//BarbarianMadman = 80,

//SandGolem = 82,

//Conscript = 84,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Conscript, {
	StatMod = { Hitpoints = [-7, -10], Bravery = [-10, -10], Stamina = [-10, -10], MeleeSkill = [-8, -8], RangedSkill = [-5, -5], MeleeDefense = [0, -5], RangedDefense = [0, -3], Initiative = [-10, -10] },
	Perks = ["Rotation"],
	Background = "legend_conscript_background",
	Difficulty = 10,

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		m.Names.extend(::Const.Strings.SouthernNames);
		m.LastNames.extend(::Const.Strings.SouthernNamesLast);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeDefense] < 2) _talents[::Const.Attributes.MeleeDefense] += 1;
	}

});

//Gunner = 85,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Gunner, {
	StatMod = { Hitpoints = [-10, -10], Bravery = [-15, -10], Stamina = [-10, -10], MeleeSkill = [-5, -5], RangedSkill = [-8, -5], MeleeDefense = [-2, -1], RangedDefense = [-2, 0], Initiative = [0, 0] },
	Perks = ["Rotation", "SpecCrossbow"],
	Background = "legend_conscript_ranged_background",
	Difficulty = 10,

	function onBuildPerkTree() {
		addPerkGroup(::Const.Perks.CrossbowTree.Tree);
	}

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		m.Names.extend(::Const.Strings.SouthernNames);
		m.LastNames.extend(::Const.Strings.SouthernNamesLast);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.RangedSkill] < 2) _talents[::Const.Attributes.RangedSkill] += 1;
	}

});

//Officer = 86,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Officer, {
	StatMod = { Hitpoints = [-35, -30], Bravery = [-20, -10], Stamina = [-17, -12], MeleeSkill = [-17, -12], RangedSkill = [0, 0], MeleeDefense = [-10, -7], RangedDefense = [0, 0], Initiative = [-15, -10] },
	Skills = ["perks/perk_captain"],
	Perks = ["QuickHands", "Rotation", "Duelist", "RallyTheTroops"],
	Requirements = ["NggHCharmWords"],
	Background = "adventurous_noble_background",
	Difficulty = 45,

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		m.Names.extend(::Const.Strings.SouthernNames);
		m.LastNames.extend(::Const.Strings.SouthernNamesLast);
		m.Titles.extend(::Const.Strings.SouthernOfficerTitles);
	}

	function onBuildPerkTree() {
		addPerkGroup(::Const.Perks.InspirationalTree.Tree);
		addPerkGroup(::Const.Perks.MartyrTree.Tree);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeSkill] < 2) _talents[::Const.Attributes.MeleeSkill] += 1;
		if (_talents[::Const.Attributes.Bravery] < 2) _talents[::Const.Attributes.Bravery] += 1;
	}

});

//Engineer = 87,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Engineer, {
	StatMod = { Hitpoints = [-10, -10], Bravery = [-15, -15], Stamina = [-20, -10], MeleeSkill = [0, 0], RangedSkill = [0, 0], MeleeDefense = [0, 0], RangedDefense = [0, 0], Initiative = [0, 0] },
	Perks = ["Rotation"],
	Requirements = ["NggHCharmWords"],
	Background = "legend_arbalester_background",
	Difficulty = 30,
	Custom = {ID = "background.legend_inventor"},

	function onBuildPerkTree() {
		addPerkGroup(::Const.Perks.InventorClassTree.Tree);
	}
	
	function onSetAppearance( _playerEntity, _enemyEntity ) {
		m.Names.extend(::Const.Strings.SouthernNames);
		m.LastNames.extend(::Const.Strings.SouthernNamesLast);
	}

});

//Assassin = 88,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Assassin, {
	StatMod = { Hitpoints = [-15, -10], Bravery = [-20, -10], Stamina = [-30, -10], MeleeSkill = [-10, -7], RangedSkill = [-5, -5], MeleeDefense = [0, 2], RangedDefense = [0, 0], Initiative = [-10, -5] },
	Perks = ["QuickHands", "Backstabber", "SpecDagger"],
	Requirements = ["NggHCharmWords"],
	Background = "assassin_southern_background",
	Difficulty = 45,

	function onBuildPerkTree() {
		
		addPerkGroup(::Const.Perks.DaggerTree.Tree);
		addPerkGroup(::Const.Perks.ThrowingTree.Tree);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeSkill] < 2) _talents[::Const.Attributes.MeleeSkill] += 1;
		if (_talents[::Const.Attributes.Initiative] < 3) _talents[::Const.Attributes.Initiative] += 1;
	}

});

//Slave = 89,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Slave, {
	StatMod = { Hitpoints = [-2, 2], Bravery = [-2, 2], Stamina = [-2, 2], MeleeSkill = [-2, 2], RangedSkill = [-2, 2], MeleeDefense = [-2, 2], RangedDefense = [-2, 2], Initiative = [-2, 2] },
	Background = "slave_background",
	Difficulty = -25,

});

//Gladiator = 90,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Gladiator, {
	StatMod = { Hitpoints = [-40, -28], Bravery = [-30, -30], Stamina = [-15, -10], MeleeSkill = [-8, -8], RangedSkill = [-3, -3], MeleeDefense = [-10, -8], RangedDefense = [0, 0], Initiative = [-15, -15] },
	Perks = ["Footwork", "Underdog"],
	Background = "gladiator_background",
	Requirements = ["NggHCharmWords"],
	Difficulty = 15,

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		m.Names.extend(::Const.Strings.SouthernNames);
		m.LastNames.extend(::Const.Strings.SouthernNamesLast);
		m.Titles.extend(::Const.Strings.GladiatorTitles);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeDefense] < 2) _talents[::Const.Attributes.MeleeDefense] = 2;
	}

});

//Mortar = 91,

//NomadCutthroat = 92,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.NomadCutthroat, {
	StatMod = { Hitpoints = [-2, 2], Bravery = [-2, 2], Stamina = [-2, 2], MeleeSkill = [-2, 2], RangedSkill = [-2, 2], MeleeDefense = [-2, 2], RangedDefense = [-2, 2], Initiative = [-2, 2] },
	Skills = ["actives/throw_dirt_skill"],
	Background = "nomad_background",
	Difficulty = 0,

	function onBuildPerkTree() {
	}

});

//NomadOutlaw = 93,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.NomadOutlaw, {
	StatMod = { Hitpoints = [-15, -15], Bravery = [-20, -15], Stamina = [-25, -15], MeleeSkill = [-8, -5], RangedSkill = [-5, -5], MeleeDefense = [-5, -5], RangedDefense = [-5, -5], Initiative = [-15, -5] },
	Skills = ["actives/throw_dirt_skill"],
	Background = "nomad_background",
	Difficulty = 10,

	function onBuildPerkTree() {
	}

});

//NomadSlinger = 94,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.NomadSlinger, {
	StatMod = { Hitpoints = [-5, -5], Bravery = [-5, -5], Stamina = [-5, 0], MeleeSkill = [-5, 2], RangedSkill = [-10, -8], MeleeDefense = [0, 0], RangedDefense = [-2, 2], Initiative = [0, 0] },
	Skills = ["actives/throw_dirt_skill"],
	Background = "nomad_ranged_background",
	Difficulty = 5,

	function onBuildPerkTree() {
	}

});

//NomadArcher = 95,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.NomadArcher, {
	StatMod = { Hitpoints = [-5, -5], Bravery = [-5, -5], Stamina = [-5, 0], MeleeSkill = [-5, 2], RangedSkill = [-10, -8], MeleeDefense = [0, 0], RangedDefense = [-2, 2], Initiative = [0, 0] },
	Skills = ["actives/throw_dirt_skill"],
	Background = "nomad_ranged_background",
	Difficulty = 10,

	function onBuildPerkTree() {
	}

});

//NomadLeader = 96,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.NomadLeader, {
	StatMod = { Hitpoints = [-30, -20], Bravery = [-20, -20], Stamina = [-25, -15], MeleeSkill = [-13, -8], RangedSkill = [-8, -8], MeleeDefense = [-13, -8], RangedDefense = [-8, -5], Initiative = [-20, -15] },
	Skills = ["actives/throw_dirt_skill", "perks/perk_captain"],
	Perks = ["NineLives"],
	Background = "orc_slayer_background",
	Requirements = ["NggHCharmWords"],
	Difficulty = 15,
	Custom = {ID = "background.nomad"}

	function onBuildPerkTree() {
	}

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		m.Names.extend(::Const.Strings.SouthernNames);
		m.LastNames.extend(::Const.Strings.SouthernNamesLast);
		m.Titles.extend(::Const.Strings.NomadChampionTitles);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeSkill] < 3) _talents[::Const.Attributes.MeleeSkill] += 1;
	}

});

//DesertStalker = 97,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.DesertStalker, {
	StatMod = { Hitpoints = [-20, -15], Bravery = [-10, 0], Stamina = [-15, -15], MeleeSkill = [-5, -5], RangedSkill = [-15, -10], MeleeDefense = [-5, -5], RangedDefense = [0, 0], Initiative = [-25, -10] },
	Skills = ["actives/throw_dirt_skill"],
	Perks = ["Bullseye", "QuickHands", "SpecCrossbow", "SpecBow"],
	Requirements = ["NggHCharmAppearance"],
	Background = "legend_master_archer_background",
	Difficulty = 70,
	Custom =  {ExcludedTalents = [4, 6]}

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		m.Names.extend(::Const.Strings.SouthernNames);
		m.LastNames.extend(::Const.Strings.SouthernNamesLast);
		m.Titles.extend(::Const.Strings.DesertStalkerChampionTitles);
	}

	function onBuildPerkTree() {

		addPerkGroup(::Const.Perks.FastTree.Tree);
		addPerk(::Const.Perks.PerkDefs.LegendBigGameHunter, 6);
	}

	function onfillTalentsValues( _talents ) {
		_talents[::Const.Attributes.RangedSkill] = 3;
	}

});

//Executioner = 98,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Executioner, {
	StatMod = { Hitpoints = [-50, -25], Bravery = [-20, -15], Stamina = [-10, -10], MeleeSkill = [-15, -5], RangedSkill = [0, 0], MeleeDefense = [-5, 0], RangedDefense = [-12, -8], Initiative = [-15, -5] },
	Skills = ["actives/throw_dirt_skill"],
	Perks = ["DevastatingStrikes", "SteelBrow", "Brawny"],
	Requirements = ["NggHCharmAppearance"],
	Background = "hedge_knight_background",
	Difficulty = 50,
	Custom =  {ExcludedTalents = [3, 7]}

	function onBuildPerkTree() {
		
		addPerkGroup(::Const.Perks.IndestructibleTree.Tree);
	}

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		m.Names.extend(::Const.Strings.SouthernNames);
		m.LastNames.extend(::Const.Strings.SouthernNamesLast);
		m.Titles.extend([::Nggh_MagicConcept.Strings.charmed_units.Text6,::Nggh_MagicConcept.Strings.charmed_units.Text7,::Nggh_MagicConcept.Strings.charmed_units.Text8,::Nggh_MagicConcept.Strings.charmed_units.Text9,::Nggh_MagicConcept.Strings.charmed_units.Text10,::Nggh_MagicConcept.Strings.charmed_units.Text11,::Nggh_MagicConcept.Strings.charmed_units.Text12,::Nggh_MagicConcept.Strings.charmed_units.Text13,::Nggh_MagicConcept.Strings.charmed_units.Text14,::Nggh_MagicConcept.Strings.charmed_units.Text15,::Nggh_MagicConcept.Strings.charmed_units.Text16,::Nggh_MagicConcept.Strings.charmed_units.Text17,::Nggh_MagicConcept.Strings.charmed_units.Text18,::Nggh_MagicConcept.Strings.charmed_units.Text19,::Nggh_MagicConcept.Strings.charmed_units.Text20,::Nggh_MagicConcept.Strings.charmed_units.Text21,::Nggh_MagicConcept.Strings.charmed_units.Text22,::Nggh_MagicConcept.Strings.charmed_units.Text23,::Nggh_MagicConcept.Strings.charmed_units.Text24,::Nggh_MagicConcept.Strings.charmed_units.Text25]);
	}

	function onfillTalentsValues( _talents ) {
		_talents[::Const.Attributes.Hitpoints] = 3;
	}

});

//DesertDevil = 99,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.DesertDevil, {
	StatMod = { Hitpoints = [-20, -20], Bravery = [-20, -15], Stamina = [-15, -15], MeleeSkill = [-25, -25], RangedSkill = [-10, -10], MeleeDefense = [-15, -10], RangedDefense = [-10, -10], Initiative = [-5, -5] },
	Perks = ["Duelist", "SpecSword"],
	Skill = ["actives/throw_dirt_skill"],
	Requirements = ["NggHCharmAppearance"],
	Background = "swordmaster_background",
	Difficulty = 50,
	Custom =  {ExcludedTalents = [0, 5]}

	function onBuildPerkTree() {
	}

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		m.Names.extend(::Const.Strings.SouthernNames);
		m.LastNames.extend(::Const.Strings.SouthernNamesLast);
		m.Titles.extend([::Nggh_MagicConcept.Strings.charmed_units.Text26,::Nggh_MagicConcept.Strings.charmed_units.Text27,::Nggh_MagicConcept.Strings.charmed_units.Text28,::Nggh_MagicConcept.Strings.charmed_units.Text29,::Nggh_MagicConcept.Strings.charmed_units.Text30,::Nggh_MagicConcept.Strings.charmed_units.Text31,::Nggh_MagicConcept.Strings.charmed_units.Text32,::Nggh_MagicConcept.Strings.charmed_units.Text33,::Nggh_MagicConcept.Strings.charmed_units.Text34,::Nggh_MagicConcept.Strings.charmed_units.Text35,::Nggh_MagicConcept.Strings.charmed_units.Text36,::Nggh_MagicConcept.Strings.charmed_units.Text37,::Nggh_MagicConcept.Strings.charmed_units.Text38,::Nggh_MagicConcept.Strings.charmed_units.Text39,::Nggh_MagicConcept.Strings.charmed_units.Text40,::Nggh_MagicConcept.Strings.charmed_units.Text41,::Nggh_MagicConcept.Strings.charmed_units.Text42,::Nggh_MagicConcept.Strings.charmed_units.Text43,::Nggh_MagicConcept.Strings.charmed_units.Text44,::Nggh_MagicConcept.Strings.charmed_units.Text45,::Nggh_MagicConcept.Strings.charmed_units.Text46,::Nggh_MagicConcept.Strings.charmed_units.Text47]);
	}

	function onfillTalentsValues( _talents ) {
		_talents[::Const.Attributes.MeleeSkill] = 3;
	}

});

//PeasantSouthern = 100,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.PeasantSouthern, {
	StatMod = { Hitpoints = [-2, 2], Bravery = [-2, 2], Stamina = [-2, 2], MeleeSkill = [-2, 2], RangedSkill = [-2, 2], MeleeDefense = [-2, 2], RangedDefense = [-2, 2], Initiative = [-2, 2] },
	Background = "farmhand_background",
	Difficulty = -25,

});

//SkeletonLich = 101,

//SkeletonLichMirrorImage = 102,

//SkeletonPhylactery = 103,

//ZombieTreasureHunter = 104,

//FlyingSkull = 105,

//Oathbringer = 106,
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.Oathbringer, {
	StatMod = { Hitpoints = [-50, -30], Bravery = [-30, -20], Stamina = [-15, -15], MeleeSkill = [-25, -25], RangedSkill = [0, 0], MeleeDefense = [-15, -10], RangedDefense = [-12, -8], Initiative = [-15, -5] },
	Perks = ["DevastatingStrikes", "SteelBrow", "Brawny"],
	Requirements = ["NggHCharmAppearance"],
	Background = "paladin_background",
	Difficulty = 70,
	Custom =  {ExcludedTalents = [3,5,7]},

	function onBuildPerkTree() {
		
		addPerkGroup(::Const.Perks.IndestructibleTree.Tree);
	}

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		m.Titles = [];
		m.Titles.extend(::Const.Strings.HedgeKnightTitles);
	}

	function onfillTalentsValues( _talents ) {
		_talents[::Const.Attributes.Hitpoints] = 3;
	}

});

//BanditRabble
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.BanditRabble, {
	StatMod = { Hitpoints = [-2, 2], Bravery = [-2, 2], Stamina = [-2, 2], MeleeSkill = [-2, 2], RangedSkill = [-2, 2], MeleeDefense = [-2, 2], RangedDefense = [-2, 2], Initiative = [-2, 2] },
	Background = "beggar_background",
	Difficulty = -10,

});

//BanditRabblePoacher
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.BanditRabblePoacher, {
	StatMod = { Hitpoints = [0, 0], Bravery = [0, 0], Stamina = [0, 0], MeleeSkill = [0, 0], RangedSkill = [0, 0], MeleeDefense = [0, 0], RangedDefense = [0, 0], Initiative = [0, 0] },
	Background = "poacher_background",
	Difficulty = -15,
	Custom = {ID = "background.beggar"}

});

//LegendBanditExecutioner (BanditVeteran was removed in 19.5)

::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendBanditExecutioner, {
	StatMod = { Hitpoints = [-28, -20], Bravery = [-15, -10], Stamina = [-18, -10], MeleeSkill = [-8, -8], RangedSkill = [-5, -5], MeleeDefense = [-10, -5], RangedDefense = [-5, -5], Initiative = [-15, -15] },
	Perks = ["Brawny", "Relentless"],
	Requirements = ["NggHCharmWords"],
	Background = "raider_background",
	Difficulty = 55,

	function onBuildPerkTree() {
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeSkill] < 3) _talents[::Const.Attributes.MeleeSkill] += 1;
	}

});

//LegendBanditExecutionerHigh
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendBanditExecutionerHigh, {
	StatMod = { Hitpoints = [-150, -135], Bravery = [-120, -110], Stamina = [-70, -60], MeleeSkill = [-55, -50], RangedSkill = [-10, -10], MeleeDefense = [-30, -25], RangedDefense = [-18, -15], Initiative = [-75, -60] },
	Perks = ["NineLives", "Brawny"],
	Requirements = ["NggHCharmAppearance"],
	Background = "raider_background",
	Difficulty = -10,

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeSkill] < 3) _talents[::Const.Attributes.MeleeSkill] += 1;
	}

});

//BanditMarauder
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.BanditMarauder, {
	StatMod = { Hitpoints = [-45, -35], Bravery = [-20, -15], Stamina = [-25, -15], MeleeSkill = [-12, -10], RangedSkill = [-5, -5], MeleeDefense = [-10, -7], RangedDefense = [-5, -5], Initiative = [-15, -10] },
	Perks = ["Brawny", "Relentless"],
	Requirements = ["NggHCharmWords"],
	Background = "raider_background",
	Difficulty = 50,

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeSkill] < 3) _talents[::Const.Attributes.MeleeSkill] += 1;
	}

});

//ManAtArms
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.ManAtArms, {
	StatMod = { Hitpoints = [-10, -5], Bravery = [-20, -15], Stamina = [-15, -10], MeleeSkill = [-8, -5], RangedSkill = [0, 0], MeleeDefense = [-5, -5], RangedDefense = [0, 0], Initiative = [-10, -5] },
	Perks = ["Rotation", "ShieldExpert"],
	Requirements = ["NggHCharmWords"],
	Background = "legend_man_at_arms_background",
	Difficulty = 40,
});

//LegendBarbarianBloodletter
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendBarbarianBloodletter, {
	StatMod = { Hitpoints = [-40, -30], Bravery = [-30, -25], Stamina = [-30, -20], MeleeSkill = [-8, -5], RangedSkill = [-5, -5], MeleeDefense = [-5, -3], RangedDefense = [-15, -12], Initiative = [-20, -15] },
	Skills = ["actives/barbarian_fury_skill"],
	Perks = ["Brawny", "Berserk"],
	Requirements = ["NggHCharmWords"],
	Background = "barbarian_background",
	Difficulty = 40,
});

//LegendEscapedGladiator
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendEscapedGladiator, {
	StatMod = { Hitpoints = [-40, -28], Bravery = [-30, -30], Stamina = [-15, -10], MeleeSkill = [-8, -8], RangedSkill = [-3, -3], MeleeDefense = [-10, -8], RangedDefense = [0, 0], Initiative = [-15, -15] },
	Perks = ["Footwork", "Underdog"],
	Requirements = ["NggHCharmWords"],
	Background = "gladiator_background",
	Difficulty = 15,

	function onSetAppearance( _playerEntity, _enemyEntity ) {
		m.Titles.extend(::Const.Strings.GladiatorTitles);
	}

});

//BanditWarlord (renamed to LegendRobberBaron in 19.3)

::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendRobberBaron, {
	StatMod = { Hitpoints = [-60, -60], Bravery = [-70, -60], Stamina = [-50, -50], MeleeSkill = [-30, -30], RangedSkill = [-25, -15], MeleeDefense = [-18, -15], RangedDefense = [-25, -20], Initiative = [-50, -30] },
	Skills = ["perks/perk_captain"],
	Perks = ["NineLives", "SunderingStrikes"],
	Requirements = ["NggHCharmAppearance"],
	Background = "orc_slayer_background",
	Difficulty = -10,
	Custom = {ID = "background.raider"},

	function onBuildPerkTree() {
	},

	function onfillTalentsValues( _talents ) {
		if (::Math.rand(1, 100) <= 50) _talents[::Const.Attributes.MeleeSkill] = 3;
		else _talents[::Const.Attributes.MeleeDefense] = 3;
	}

});

//LegendCat


//LegendWhiteWarwolf

//LegendBanshee

//LegendDemonHound

//LegendVampireLord

//LegendPeasantButcher
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendPeasantButcher, {
	StatMod = { Hitpoints = [0, 0], Bravery = [0, 0], Stamina = [0, 0], MeleeSkill = [0, 0], RangedSkill = [0, 0], MeleeDefense = [0, 0], RangedDefense = [0, 0], Initiative = [0, 0] },
	Perks = ["LegendSpecialistButcher"],
	Background = "butcher_background",
	Difficulty = 0,

});

//LegendPeasantBlacksmith
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendPeasantBlacksmith, {
	StatMod = { Hitpoints = [-20, -10], Bravery = [-5, 0], Stamina = [-40, -25], MeleeSkill = [-20, -10], RangedSkill = [10, 10], MeleeDefense = [-10, -10], RangedDefense = [-10, -5], Initiative = [-5, 0] },
	Perks = ["LegendSpecialistBlacksmith"],
	Background = "legend_blacksmith_background",
	Difficulty = 0,

});

//LegendPeasantMonk
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendPeasantMonk, {
	StatMod = { Hitpoints = [-5, 0], Bravery = [-35, -10], Stamina = [-5, -5], MeleeSkill = [0, 0], RangedSkill = [0, 0], MeleeDefense = [-12, -10], RangedDefense = [-10, 0], Initiative = [0, 0] },
	Perks = [],
	Background = "monk_background",
	Difficulty = 24,

});

//LegendPeasantFarmhand
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendPeasantFarmhand, {
	StatMod = { Hitpoints = [-5, -5], Bravery = [0, 0], Stamina = [0, 0], MeleeSkill = [0, 0], RangedSkill = [0, 0], MeleeDefense = [-5, 0], RangedDefense = [0, 0], Initiative = [0, 0] },
	Perks = ["LegendSpecialistFarmhand"],
	Background = "farmhand_background",
	Difficulty = 10,

});

//LegendPeasantMinstrel
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendPeasantMinstrel, {
	StatMod = { Hitpoints = [0, 0], Bravery = [0, 0], Stamina = [0, 0], MeleeSkill = [0, 0], RangedSkill = [0, 0], MeleeDefense = [0, 0], RangedDefense = [0, 0], Initiative = [0, 0] },
	Perks = ["LegendCheerOn", "LegendSpecialistMusician"],
	Background = "minstrel_background",
	Difficulty = 25,

});

//LegendPeasantPoacher
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendPeasantPoacher, {
	StatMod = { Hitpoints = [0, 0], Bravery = [0, 0], Stamina = [0, 0], MeleeSkill = [0, 0], RangedSkill = [0, 0], MeleeDefense = [0, 0], RangedDefense = [0, 0], Initiative = [0, 0] },
	Perks = ["LegendSpecialistPoacher"],
	Background = "poacher_background",
	Difficulty = 0,

});

//LegendPeasantWoodsman
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendPeasantWoodsman, {
	StatMod = { Hitpoints = [-40, -30], Bravery = [0, 0], Stamina = [0, 0], MeleeSkill = [0, 0], RangedSkill = [0, 0], MeleeDefense = [0, 0], RangedDefense = [0, 0], Initiative = [0, 0] },
	Perks = ["LegendSpecialistWoodsman"],
	Background = "lumberjack_background",
	Difficulty = 22,

});

//LegendPeasantMiner
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendPeasantMiner, {
	StatMod = { Hitpoints = [0, 0], Bravery = [0, 0], Stamina = [0, 0], MeleeSkill = [0, 0], RangedSkill = [0, 0], MeleeDefense = [0, 0], RangedDefense = [0, 0], Initiative = [0, 0] },
	Perks = ["LegendSpecialistMiner"],
	Background = "miner_background",
	Difficulty = 13,

});

//LegendPeasantSquire
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendPeasantSquire, {
	StatMod = { Hitpoints = [-30, -10], Bravery = [-25, -15], Stamina = [0, 0], MeleeSkill = [-20, -15], RangedSkill = [0, 0], MeleeDefense = [-15, -10], RangedDefense = [-10, -5], Initiative = [-20, -20] },
	Perks = ["LegendBackToBasics"],
	Requirements = ["NggHCharmWords"],
	Background = "squire_background",
	Difficulty = 21,

});

//LegendPeasantWitchHunter
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendPeasantWitchHunter, {
	StatMod = { Hitpoints = [-25, -10], Bravery = [-15, -10], Stamina = [-5, -5], MeleeSkill = [-2, 0], RangedSkill = [-10, -5], MeleeDefense = [-10, -10], RangedDefense = [-10, -5], Initiative = [-10, -10] },
	Perks = ["LegendBallistics"],
	Requirements = ["NggHCharmAppearance"],
	Background = "witchhunter_background",
	Difficulty = 27,

	function onBeforeBuildPerkTree() {
		if (m.TempData.Entity == null || m.TempData.Entity == null || !m.TempData.Entity.m.IsMeleeWitchHunter) return;

		m.PerkTreeDynamic.Class = [::Const.Perks.BeastClassTree];
		m.PerkTreeDynamic.Weapon = [::Const.Perks.SpearTree, ::Const.Perks.ThrowingTree, ::Const.Perks.SwordTree, ::Const.Perks.PolearmTree];
	},

	function onBuildPerkTree() {
		if (m.TempData == null || m.TempData.Entity == null || !m.TempData.Entity.getFlags().get("WitchHunters")) return;

		if (m.TempData.Entity.m.IsMeleeWitchHunter) {
			::World.Assets.getOrigin().addScenarioPerk(this, ::Const.Perks.PerkDefs.LegendNetCasting, 2);
			::World.Assets.getOrigin().addScenarioPerk(this, ::Const.Perks.PerkDefs.QuickHands, 2);
		}
		else {
			::World.Assets.getOrigin().addScenarioPerk(this, ::Const.Perks.PerkDefs.LegendBigGameHunter, 6);
			::World.Assets.getOrigin().addScenarioPerk(this, ::Const.Perks.PerkDefs.Footwork, 4);
		}
	}

	function onBuildAttributes( _properties ) {
		if (m.TempData == null || m.TempData.Entity == null || !m.TempData.Entity.m.IsMeleeWitchHunter) return;

		_properties.MeleeSkill -= ::Math.rand(5, 8);
		_properties.RangedSkill += ::Math.rand(1, 3);
		_properties.MeleeDefense += ::Math.rand(1, 8);
		_properties.RangedDefense -= ::Math.rand(8, 12);
	}

	function onUpdate( _properties ) {
		_properties.MoraleCheckBravery[::Const.MoraleCheckType.MentalAttack] += 20;
	}

	function addTooltip( _tooltips ) {
		_tooltips.puss({
			id = 10,
			type = "text",
			icon = "ui/icons/bravery.png",
			text = ::Nggh_MagicConcept.Strings.charmed_units.Tooltip5
		});
	}

});

//LegendHalberdier
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendHalberdier, {
	StatMod = { Hitpoints = [-23, -20], Bravery = [-25, -18], Stamina = [-10, -10], MeleeSkill = [-20, -15], RangedSkill = [0, 0], MeleeDefense = [-10, -10], RangedDefense = [-5, -5], Initiative = [-10, 0] },
	Perks = ["Rotation", "Backstabber"],
	Requirements = ["NggHCharmWords"],
	Background = "legend_house_guard_background",
	Difficulty = 42,

	function onBuildPerkTree() {

		addPerkGroup(::Const.Perks.PolearmTree.Tree);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeSkill] < 3) _talents[::Const.Attributes.MeleeSkill] += 1;
	}

});

//LegendSlinger
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendSlinger, {
	StatMod = { Hitpoints = [-12, -12], Bravery = [-5, 0], Stamina = [-20, -15], MeleeSkill = [0, 0], RangedSkill = [-3, 1], MeleeDefense = [-2, -1], RangedDefense = [0, 0], Initiative = [0, 0] },
	Perks = ["Rotation", "LegendMasterySlings"],
	Background = "nomad_background",
	Difficulty = 27,
	Custom = {ID = "background.legend_arbalester"},

	function onBuildPerkTree() {
		if (::Math.rand(1, 100) <= 50) addPerk(::Const.Perks.PerkDefs.LegendBigGameHunter, 6);
	}
	
	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.RangedSkill] < 2) _talents[::Const.Attributes.RangedSkill] += 1;
	}

});

//LegendFencer
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendFencer, {
	StatMod = { Hitpoints = [-35, -25], Bravery = [-25, -15], Stamina = [-15, -15], MeleeSkill = [-15, -10], RangedSkill = [0, 0], MeleeDefense = [-20, -15], RangedDefense = [-8, -5], Initiative = [-25, -20] },
	Perks = ["Rotation", "LegendFeint", "Duelist"],
	Requirements = ["NggHCharmWords"],
	Background = "adventurous_noble_background",
	Difficulty = 53,

	function onBuildPerkTree() {

		addPerkGroup(::Const.Perks.SwordTree.Tree);
		addPerkGroup(::Const.Perks.SwordTree.Tree);
	},

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeDefense] < 3 && _talents[::Const.Attributes.MeleeSkill] < 3) _talents[::Const.Attributes.MeleeSkill] += 1;
	}
});

//LegendNobleGuard
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendNobleGuard, {
	StatMod = { Hitpoints = [-75, -100], Bravery = [-15, -15], Stamina = [-10, -15], MeleeSkill = [-10, -12], RangedSkill = [-10, -10], MeleeDefense = [-15, -25], RangedDefense = [-15, -25], Initiative = [-5, -10] },
	Perks = ["Rotation", "LegendBackToBasics"],
	Requirements = ["NggHCharmWords"],
	Background = "legend_foot_soldier_background",
	Difficulty = 35,

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeDefense] < 2) _talents[::Const.Attributes.MeleeDefense] += 1;
	}

});

//LegendManAtArms
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendManAtArms, {
	StatMod = { Hitpoints = [-75, -100], Bravery = [-25, -35], Stamina = [-20, -30], MeleeSkill = [-10, -12], RangedSkill = [-10, -10], MeleeDefense = [-15, -25], RangedDefense = [-15, -25], Initiative = [-10, -10] },
	Perks = ["Rotation", "ShieldExpert", "LegendBackToBasics"],
	Requirements = ["NggHCharmWords"],
	Background = "legend_man_at_arms_background",
	Difficulty = 45,

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeDefense] < 2) _talents[::Const.Attributes.MeleeDefense] += 1;
	}

});

//NobleEliteFootman
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.NobleEliteFootman, {
	StatMod = { Hitpoints = [-7, -15], Bravery = [-10, -10], Stamina = [-10, -10], MeleeSkill = [-8, -8], RangedSkill = [-5, -5], MeleeDefense = [0, -5], RangedDefense = [0, -3], Initiative = [-10, -10] },
	Perks = ["Rotation"],
	Background = "legend_foot_soldier_background",
	Difficulty = 10,

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeDefense] < 2) _talents[::Const.Attributes.MeleeDefense] += 1;
	}

});

//NoblePollax
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.NoblePollax, {
	StatMod = { Hitpoints = [-23, -20], Bravery = [-25, -18], Stamina = [-10, -10], MeleeSkill = [-20, -15], RangedSkill = [0, 0], MeleeDefense = [-10, -10], RangedDefense = [-5, -5], Initiative = [-10, 0] },
	Perks = ["Rotation", "Backstabber"],
	Requirements = ["NggHCharmWords"],
	Background = "legend_house_guard_background",
	Difficulty = 42,

	function onBuildPerkTree() {

		addPerkGroup(::Const.Perks.PolearmTree.Tree);
	}

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.MeleeSkill] < 3) _talents[::Const.Attributes.MeleeSkill] += 1;
	}

});

//NobleSureshot
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.NobleSureshot, {
	StatMod = { Hitpoints = [-12, -7], Bravery = [-10, -10], Stamina = [-10, -10], MeleeSkill = [0, 0], RangedSkill = [0, 0], MeleeDefense = [-2, -1], RangedDefense = [0, 0], Initiative = [0, 0] },
	Perks = ["Rotation"],
	Background = "legend_arbalester_background",
	Difficulty = 10,

	function onfillTalentsValues( _talents ) {
		if (_talents[::Const.Attributes.RangedSkill] < 2) _talents[::Const.Attributes.RangedSkill] += 1;
	}

});

//LegendCaravanPolearm
::Const.CharmedUnits.addDefaultEntry(::Const.EntityType.LegendCaravanPolearm, {
	StatMod = { Hitpoints = [-12, -10], Bravery = [-15, -12], Stamina = [-25, -20], MeleeSkill = [-10, -8], RangedSkill = [0, 0], MeleeDefense = [-2, 0], RangedDefense = [-2, 0], Initiative = [-10, 0] },
	Perks = ["Recover"],
	Background = "sellsword_background",
	Difficulty = 10,
	Custom = {ID = "background.caravan_hand"},

});
