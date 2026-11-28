// changed tooltip
::Const.Perks.PerkDefObjects[::Const.Perks.PerkDefs.LegendHorseLiberty].Tooltip = ::Const.Strings.PerkDescription.LegendHorseLiberty;

if (!::Is_PTR_Exist)
	::Const.Perks.PerkDefObjects[::Const.Perks.PerkDefs.LegendLithe].Tooltip = ::Const.Strings.PerkDescription.LegendLithe;

::Legends.Perks.addPerkDefObjects({
// hexe
	// charm enemy perks
	NggHCharmEnemySpider = {
		ID = "perk.charm_enemy_spider",
		Script = "scripts/skills/perks/perk_nggh_charm_enemy_spider",
		Name = ::Const.Strings.PerkName.NggHCharmEnemySpider,
		Tooltip = ::Const.Strings.PerkDescription.NggHCharmEnemySpider,
		Icon = "ui/perks/nggh_charm_spiders.png",
		IconDisabled = "ui/perks/nggh_charm_spiders_sw.png"
	},
	NggHCharmEnemyDirewolf = {
		ID = "perk.charm_enemy_direwolf",
		Script = "scripts/skills/perks/perk_nggh_charm_enemy_direwolf",
		Name = ::Const.Strings.PerkName.NggHCharmEnemyDirewolf,
		Tooltip = ::Const.Strings.PerkDescription.NggHCharmEnemyDirewolf,
		Icon = "ui/perks/nggh_charm_direwolves.png",
		IconDisabled = "ui/perks/nggh_charm_direwolves_sw.png"
	},
	NggHCharmEnemyAlp = {
		ID = "perk.charm_enemy_alp",
		Script = "scripts/skills/perks/perk_nggh_charm_enemy_alp",
		Name = ::Const.Strings.PerkName.NggHCharmEnemyAlp,
		Tooltip = ::Const.Strings.PerkDescription.NggHCharmEnemyAlp,
		Icon = "ui/perks/nggh_charm_alps.png",
		IconDisabled = "ui/perks/nggh_charm_alps_sw.png"
	},
	NggHCharmEnemyGhoul = {
		ID = "perk.charm_enemy_ghoul",
		Script = "scripts/skills/perks/perk_nggh_charm_enemy_ghoul",
		Name = ::Const.Strings.PerkName.NggHCharmEnemyGhoul,
		Tooltip = ::Const.Strings.PerkDescription.NggHCharmEnemyGhoul,
		Icon = "ui/perks/nggh_charm_ghouls.png",
		IconDisabled = "ui/perks/nggh_charm_ghouls_sw.png"
	},
	NggHCharmEnemyUnhold = {
		ID = "perk.charm_enemy_unhold",
		Script = "scripts/skills/perks/perk_nggh_charm_enemy_unhold",
		Name = ::Const.Strings.PerkName.NggHCharmEnemyUnhold,
		Tooltip = ::Const.Strings.PerkDescription.NggHCharmEnemyUnhold,
		Icon = "ui/perks/nggh_charm_unholds.png",
		IconDisabled = "ui/perks/nggh_charm_unholds_sw.png"
	},
	NggHCharmEnemySchrat = {
		ID = "perk.charm_enemy_schrat",
		Script = "scripts/skills/perks/perk_nggh_charm_enemy_schrat",
		Name = ::Const.Strings.PerkName.NggHCharmEnemySchrat,
		Tooltip = ::Const.Strings.PerkDescription.NggHCharmEnemySchrat,
		Icon = "ui/perks/nggh_charm_schrats.png",
		IconDisabled = "ui/perks/nggh_charm_schrats_sw.png"
	},
	NggHCharmEnemyLindwurm = {
		ID = "perk.charm_enemy_lindwurm",
		Script = "scripts/skills/perks/perk_nggh_charm_enemy_lindwurm",
		Name = ::Const.Strings.PerkName.NggHCharmEnemyLindwurm,
		Tooltip = ::Const.Strings.PerkDescription.NggHCharmEnemyLindwurm,
		Icon = "ui/perks/nggh_charm_lindwurms.png",
		IconDisabled = "ui/perks/nggh_charm_lindwurms_sw.png"
	},
	NggHCharmEnemyBasilisk = {
		ID = "perk.charm_enemy_basilisk",
		Script = "scripts/skills/perks/perk_nggh_charm_enemy_basilisk",
		Name = ::Const.Strings.PerkName.NggHCharmEnemyBasilisk,
		Tooltip = ::Const.Strings.PerkDescription.NggHCharmEnemyBasilisk,
		Icon = "ui/perks/nggh_charm_basilisks.png",
		IconDisabled = "ui/perks/nggh_charm_basilisks_sw.png"
	},
	NggHCharmEnemyOrk = {
		ID = "perk.charm_enemy_ork",
		Script = "scripts/skills/perks/perk_nggh_charm_enemy_ork",
		Name = ::Const.Strings.PerkName.NggHCharmEnemyOrk,
		Tooltip = ::Const.Strings.PerkDescription.NggHCharmEnemyOrk,
		Icon = "ui/perks/nggh_charm_orcs.png",
		IconDisabled = "ui/perks/nggh_charm_orcs_sw.png"
	},
	NggHCharmEnemyGoblin = {
		ID = "perk.charm_enemy_goblin",
		Script = "scripts/skills/perks/perk_nggh_charm_enemy_goblin",
		Name = ::Const.Strings.PerkName.NggHCharmEnemyGoblin,
		Tooltip = ::Const.Strings.PerkDescription.NggHCharmEnemyGoblin,
		Icon = "ui/perks/nggh_charm_goblins.png",
		IconDisabled = "ui/perks/nggh_charm_goblins_sw.png"
	},

	// charm humans and better charm perks
	NggHCharmBasic = {
		ID = "perk.boobas_charm",
		Script = "scripts/skills/perks/perk_nggh_charm_basic",
		Name = ::Const.Strings.PerkName.NggHCharmBasic,
		Tooltip = ::Const.Strings.PerkDescription.NggHCharmBasic,
		Icon = "ui/perks/nggh_perk_basic_charm.png",
		IconDisabled = "ui/perks/nggh_perk_basic_charm_sw.png"
	},
	NggHCharmWords = {
		ID = "perk.words_charm",
		Script = "scripts/skills/perks/perk_nggh_charm_words",
		Name = ::Const.Strings.PerkName.NggHCharmWords,
		Tooltip = ::Const.Strings.PerkDescription.NggHCharmWords,
		Icon = "ui/perks/nggh_perk_words_charm.png",
		IconDisabled = "ui/perks/nggh_perk_words_charm_sw.png"
	},
	NggHCharmAppearance = {
		ID = "perk.appearance_charm",
		Script = "scripts/skills/perks/perk_nggh_charm_apppearance",
		Name = ::Const.Strings.PerkName.NggHCharmAppearance,
		Tooltip = ::Const.Strings.PerkDescription.NggHCharmAppearance,
		Icon = "ui/perks/nggh_perk_apppearance_charm.png",
		IconDisabled = "ui/perks/nggh_perk_apppearance_charm_sw.png"
	},
	NggHCharmSpec = {
		ID = "perk.mastery_charm",
		Script = "scripts/skills/perks/perk_nggh_charm_mastery",
		Name = ::Const.Strings.PerkName.NggHCharmSpec,
		Tooltip = ::Const.Strings.PerkDescription.NggHCharmSpec,
		Icon = "ui/perks/nggh_perk_charm.png",
		IconDisabled = "ui/perks/nggh_perk_charm_sw.png"
	},
	NggHCharmNudist = {
		ID = "perk.charm_nudist",
		Script = "scripts/skills/perks/perk_nggh_charm_nudist",
		Name = ::Const.Strings.PerkName.NggHCharmNudist,
		Tooltip = ::Const.Strings.PerkDescription.NggHCharmNudist,
		Icon = "ui/perks/nggh_perk_charm_nudist.png",
		IconDisabled = "ui/perks/nggh_perk_charm_nudist_sw.png"
	},

	// hex stuffs
	NggHHexHexer = {
		ID = "perk.hex_hexer",
		Script = "scripts/skills/perks/perk_nggh_hex_hexer",
		Name = ::Const.Strings.PerkName.NggHHexHexer,
		Tooltip = ::Const.Strings.PerkDescription.NggHHexHexer,
		Icon = "ui/perks/nggh_perk_hexer.png",
		IconDisabled = "ui/perks/nggh_perk_hexer_sw.png"
	},
	NggHHexMastery = {
		ID = "perk.hex_mastery",
		Script = "scripts/skills/perks/perk_nggh_hex_mastery",
		Name = ::Const.Strings.PerkName.NggHHexMastery,
		Tooltip = ::Const.Strings.PerkDescription.NggHHexMastery,
		Icon = "ui/perks/nggh_perk_hex_mastery.png",
		IconDisabled = "ui/perks/nggh_perk_hex_mastery_sw.png"
	},
	NggHHexSharePain = {
		ID = "perk.hex_share_the_pain",
		Script = "scripts/skills/perks/perk_nggh_hex_share_the_pain",
		Name = ::Const.Strings.PerkName.NggHHexSharePain,
		Tooltip = ::Const.Strings.PerkDescription.NggHHexSharePain,
		Icon = "ui/perks/nggh_perk_share_the_pain.png",
		IconDisabled = "ui/perks/nggh_perk_share_the_pain_sw.png"
	},
	NggHHexSuffering = {
		ID = "perk.hex_suffering",
		Script = "scripts/skills/perks/perk_nggh_hex_suffering",
		Name = ::Const.Strings.PerkName.NggHHexSuffering,
		Tooltip = ::Const.Strings.PerkDescription.NggHHexSuffering,
		Icon = "ui/perks/nggh_perk_hex_cyan.png", ///// cyan
		IconDisabled = "ui/perks/nggh_perk_hex_mastery_sw.png"
	},
	NggHHexWeakening = {
		ID = "perk.hex_weakening",
		Script = "scripts/skills/perks/perk_nggh_hex_weakening",
		Name = ::Const.Strings.PerkName.NggHHexWeakening,
		Tooltip = ::Const.Strings.PerkDescription.NggHHexWeakening,
		Icon = "ui/perks/nggh_perk_hex_yellow.png", ///// yellow
		IconDisabled = "ui/perks/nggh_perk_hex_mastery_sw.png"
	},
	NggHHexVulnerability = {
		ID = "perk.hex_vulnerability",
		Script = "scripts/skills/perks/perk_nggh_hex_vulnerability",
		Name = ::Const.Strings.PerkName.NggHHexVulnerability,
		Tooltip = ::Const.Strings.PerkDescription.NggHHexVulnerability,
		Icon = "ui/perks/nggh_perk_hex_purple.png", ///// purple
		IconDisabled = "ui/perks/nggh_perk_hex_mastery_sw.png"
	},
	NggHHexMisfortune = {
		ID = "perk.hex_misfortune",
		Script = "scripts/skills/perks/perk_nggh_hex_misfortune",
		Name = ::Const.Strings.PerkName.NggHHexMisfortune,
		Tooltip = ::Const.Strings.PerkDescription.NggHHexMisfortune,
		Icon = "ui/perks/nggh_perk_hex_green.png", ///// green
		IconDisabled = "ui/perks/nggh_perk_hex_mastery_sw.png"
	},

// luft
	NggHLuftPattingSpec = {
		ID = "perk.patting",
		Script = "scripts/skills/perks/perk_nggh_luft_patting_mastery",
		Name = ::Const.Strings.PerkName.NggHLuftPattingSpec,
		Tooltip = ::Const.Strings.PerkDescription.NggHLuftPattingSpec,
		Icon = "ui/perks/nggh_perk_patting.png",
		IconDisabled = "ui/perks/nggh_perk_patting_sw.png"
	},
	NggHLuftUnholyFruits = {
		ID = "perk.boobas_charm",
		Script = "scripts/skills/perks/perk_nggh_luft_unholy_fruits",
		Name = ::Const.Strings.PerkName.NggHLuftUnholyFruits,
		Tooltip = ::Const.Strings.PerkDescription.NggHLuftUnholyFruits,
		Icon = "ui/perks/nggh_perk_unholy_fruits.png",
		IconDisabled = "ui/perks/nggh_perk_unholy_fruits_sw.png"
	},
	NggHLuftInnocentLook = {
		ID = "perk.words_charm",
		Script = "scripts/skills/perks/perk_nggh_luft_innocent_look",
		Name = ::Const.Strings.PerkName.NggHLuftInnocentLook,
		Tooltip = ::Const.Strings.PerkDescription.NggHLuftInnocentLook,
		Icon = "ui/perks/nggh_perk_innocent_look.png",
		IconDisabled = "ui/perks/nggh_perk_innocent_look_sw.png"
	},
	NggHLuftGhoulBeauty = {
		ID = "perk.appearance_charm",
		Script = "scripts/skills/perks/perk_nggh_luft_ghoulish_beauty",
		Name = ::Const.Strings.PerkName.NggHLuftGhoulBeauty,
		Tooltip = ::Const.Strings.PerkDescription.NggHLuftGhoulBeauty,
		Icon = "ui/perks/nggh_perk_ghoulish_beauty.png",
		IconDisabled = "ui/perks/nggh_perk_ghoulish_beauty_sw.png"
	},

// eggs
	NggHEggBreedingMachine = {
		ID = "perk.breeding_machine",
		Script = "scripts/skills/perks/perk_nggh_egg_breeding_machine",
		Name = ::Const.Strings.PerkName.NggHEggBreedingMachine,
		Tooltip = ::Const.Strings.PerkDescription.NggHEggBreedingMachine,
		Icon = "ui/perks/nggh_perk_breeding_machine.png",
		IconDisabled = "ui/perks/nggh_perk_breeding_machine_sw.png"
	},
	NggHEggInherit = {
		ID = "perk.inherit",
		Script = "scripts/skills/perks/perk_nggh_egg_inherit",
		Name = ::Const.Strings.PerkName.NggHEggInherit,
		Tooltip = ::Const.Strings.PerkDescription.NggHEggInherit,
		Icon = "ui/perks/nggh_perk_inherit.png",
		IconDisabled = "ui/perks/nggh_perk_inherit_sw.png"
	},
	NggHEggNaturalSelection = {
		ID = "perk.natural_selection",
		Script = "scripts/skills/perks/perk_nggh_egg_natural_selection",
		Name = ::Const.Strings.PerkName.NggHEggNaturalSelection,
		Tooltip = ::Const.Strings.PerkDescription.NggHEggNaturalSelection,
		Icon = "ui/perks/nggh_perk_natural_selection.png",
		IconDisabled = "ui/perks/nggh_perk_natural_selection_sw.png"
	},
	NggHEggAttachSpider = {
		ID = "perk.attach_egg",
		Script = "scripts/skills/perks/perk_nggh_egg_attach",
		Name = ::Const.Strings.PerkName.NggHEggAttachSpider,
		Tooltip = ::Const.Strings.PerkDescription.NggHEggAttachSpider,
		Icon = "ui/perks/nggh_perk_attach_egg.png",
		IconDisabled = "ui/perks/nggh_perk_attach_egg_sw.png"
	},

// spider
	NggH_Spider_Bite = {
		ID = "perk.spider_bite",
		Script = "scripts/skills/perks/perk_nggh_spider_bite",
		Name = ::Const.Strings.PerkName.NggH_Spider_Bite,
		Tooltip = ::Const.Strings.PerkDescription.NggH_Spider_Bite,
		Icon = "ui/perks/nggh_perk_spider_bite.png",
		IconDisabled = "ui/perks/nggh_perk_spider_bite_sw.png"
	},
	NggH_Spider_Venom = {
		ID = "perk.spider_venom",
		Script = "scripts/skills/perks/perk_nggh_spider_venom",
		Name = ::Const.Strings.PerkName.NggH_Spider_Venom,
		Tooltip = ::Const.Strings.PerkDescription.NggH_Spider_Venom,
		Icon = "skills/status_effect_54.png",
		IconDisabled = "ui/perks/nggh_perk_venomous_sw.png"
	},
	// basilisk
	NggH_Basilisk_AimTheHead = {
		ID = "perk.nggh_basilisk_aim_head",
		Script = "scripts/skills/perks/perk_nggh_basilisk_aim_head",
		Name = ::Const.Strings.PerkName.NggH_Basilisk_AimTheHead,
		Tooltip = ::Const.Strings.PerkDescription.NggH_Basilisk_AimTheHead,
		Icon = "ui/perks/nggh_perk_basilisk_aim_for_the_head.png",
		IconDisabled = "ui/perks/nggh_perk_basilisk_aim_for_the_head_sw.png"
	},
	NggH_Basilisk_ParalysingPoison = {
		ID = "perk.nggh_basilisk_paralysing_poison",
		Script = "scripts/skills/perks/perk_nggh_basilisk_paralysing_poison",
		Name = ::Const.Strings.PerkName.NggH_Basilisk_ParalysingPoison,
		Tooltip = ::Const.Strings.PerkDescription.NggH_Basilisk_ParalysingPoison,
		Icon = "ui/perks/nggh_perk_basilisk_paralysing_poison.png",
		IconDisabled = "ui/perks/nggh_perk_basilisk_paralysing_poison_sw.png"
	},
	NggH_Basilisk_Preening = {
		ID = "perk.nggh_basilisk_preening",
		Script = "scripts/skills/perks/perk_nggh_basilisk_preening",
		Name = ::Const.Strings.PerkName.NggH_Basilisk_Preening,
		Tooltip = ::Const.Strings.PerkDescription.NggH_Basilisk_Preening,
		Icon = "ui/perks/nggh_perk_basilisk_preening.png",
		IconDisabled = "ui/perks/nggh_perk_basilisk_preening_sw.png"
	},
	NggH_Basilisk_Stomp = {
		ID = "perk.nggh_basilisk_stomp",
		Script = "scripts/skills/perks/perk_nggh_basilisk_stomp",
		Name = ::Const.Strings.PerkName.NggH_Basilisk_Stomp,
		Tooltip = ::Const.Strings.PerkDescription.NggH_Basilisk_Stomp,
		Icon = "ui/perks/nggh_perk_basilisk_stomp.png",
		IconDisabled = "ui/perks/nggh_perk_basilisk_stomp_sw.png"
	},
	NggH_Spider_Web = {
		ID = "perk.spider_web",
		Script = "scripts/skills/perks/perk_nggh_spider_web",
		Name = ::Const.Strings.PerkName.NggH_Spider_Web,
		Tooltip = ::Const.Strings.PerkDescription.NggH_Spider_Web,
		Icon = "ui/perks/nggh_perk_spider_web.png",
		IconDisabled = "ui/perks/nggh_perk_spider_web_sw.png"
	},

// serpent
	NggHSerpentBite = {
		ID = "perk.serpent_bite",
		Script = "scripts/skills/perks/perk_nggh_serpent_bite",
		Name = ::Const.Strings.PerkName.NggHSerpentBite,
		Tooltip = ::Const.Strings.PerkDescription.NggHSerpentBite,
		Icon = "ui/perks/nggh_perk_serpent_bite.png",
		IconDisabled = "ui/perks/nggh_perk_serpent_bite_sw.png"
	},
	NggHSerpentDrag = {
		ID = "perk.serpent_drag",
		Script = "scripts/skills/perks/perk_nggh_serpent_drag",
		Name = ::Const.Strings.PerkName.NggHSerpentDrag,
		Tooltip = ::Const.Strings.PerkDescription.NggHSerpentDrag,
		Icon = "skills/status_effect_113.png",
		IconDisabled = "ui/perks/nggh_perk_serpent_drag_sw.png"
	},
	NggHSerpentVenom = {
		ID = "perk.serpent_venom",
		Script = "scripts/skills/perks/perk_nggh_serpent_venom",
		Name = ::Const.Strings.PerkName.NggHSerpentVenom,
		Tooltip = ::Const.Strings.PerkDescription.NggHSerpentVenom,
		Icon = "skills/status_effect_54.png",
		IconDisabled = "ui/perks/nggh_perk_venomous_sw.png"
	},
	NggHSerpentGiant = {
		ID = "perk.serpent_giant",
		Script = "scripts/skills/perks/perk_nggh_serpent_giant",
		Name = ::Const.Strings.PerkName.NggHSerpentGiant,
		Tooltip = ::Const.Strings.PerkDescription.NggHSerpentGiant,
		Icon = "ui/perks/nggh_perk_giant_serpent.png",
		IconDisabled = "ui/perks/nggh_perk_giant_serpent_sw.png"
	},

// hyena
	NggHHyenaBite = {
		ID = "perk.hyena_bite",
		Script = "scripts/skills/perks/perk_nggh_hyena_bite",
		Name = ::Const.Strings.PerkName.NggHHyenaBite,
		Tooltip = ::Const.Strings.PerkDescription.NggHHyenaBite,
		Icon = "ui/perks/nggh_perk_hyena_bite.png",
		IconDisabled = "ui/perks/nggh_perk_hyena_bite_sw.png"
	},

// wolf
	NggHWolfBite = {
		ID = "perk.wolf_bite",
		Script = "scripts/skills/perks/perk_nggh_wolf_bite",
		Name = ::Const.Strings.PerkName.NggHWolfBite,
		Tooltip = ::Const.Strings.PerkDescription.NggHWolfBite,
		Icon = "ui/perks/nggh_perk_wolf_bite.png",
		IconDisabled = "ui/perks/nggh_perk_wolf_bite_sw.png"
	},
	NggHWolfThickHide = {
		ID = "perk.thick_hide",
		Script = "scripts/skills/perks/perk_nggh_wolf_thick_hide",
		Name = ::Const.Strings.PerkName.NggHWolfThickHide,
		Tooltip = ::Const.Strings.PerkDescription.NggHWolfThickHide,
		Icon = "ui/perks/nggh_perk_thick_hide.png",
		IconDisabled = "ui/perks/nggh_perk_thick_hide_sw.png"
	},
	NggHWolfEnrage = {
		ID = "perk.enrage_wolf",
		Script = "scripts/skills/perks/perk_nggh_wolf_enrage",
		Name = ::Const.Strings.PerkName.NggHWolfEnrage,
		Tooltip = ::Const.Strings.PerkDescription.NggHWolfEnrage,
		Icon = "skills/status_effect_06.png",
		IconDisabled = "ui/perks/nggh_perk_enrage_wolf_sw.png"
	},
	NggHWolfRabies = {
		ID = "perk.rabies",
		Script = "scripts/skills/perks/perk_nggh_wolf_rabies",
		Name = ::Const.Strings.PerkName.NggHWolfRabies,
		Tooltip = ::Const.Strings.PerkDescription.NggHWolfRabies,
		Icon = "ui/perks/nggh_perk_rabies.png",
		IconDisabled = "ui/perks/nggh_perk_rabies_sw.png"
	},

// alp
	NggHAlpNightmareSpec = {
		ID = "perk.mastery_nightmare",
		Script = "scripts/skills/perks/perk_nggh_alp_nightmare_mastery",
		Name = ::Const.Strings.PerkName.NggHAlpNightmareSpec,
		Tooltip = ::Const.Strings.PerkDescription.NggHAlpNightmareSpec,
		Icon = "ui/perks/nggh_perk_mastery_nightmare.png",
		IconDisabled = "ui/perks/nggh_perk_mastery_nightmare_sw.png"
	},
	NggHAlpSleepSpec = {
		ID = "perk.mastery_sleep",
		Script = "scripts/skills/perks/perk_nggh_alp_sleep_mastery",
		Name = ::Const.Strings.PerkName.NggHAlpSleepSpec,
		Tooltip = ::Const.Strings.PerkDescription.NggHAlpSleepSpec,
		Icon = "ui/perks/nggh_perk_mastery_sleep.png",
		IconDisabled = "ui/perks/nggh_perk_mastery_sleep_sw.png"
	},
	NggHAlpAfterWake = {
		ID = "perk.after_wake",
		Script = "scripts/skills/perks/perk_nggh_alp_after_wake",
		Name = ::Const.Strings.PerkName.NggHAlpAfterWake,
		Tooltip = ::Const.Strings.PerkDescription.NggHAlpAfterWake,
		Icon = "ui/perks/nggh_perk_after_wake.png",
		IconDisabled = "ui/perks/nggh_perk_after_wake_sw.png"
	},
	NggHAlpAfterimage = {
		ID = "perk.afterimage",
		Script = "scripts/skills/perks/perk_nggh_alp_afterimage",
		Name = ::Const.Strings.PerkName.NggHAlpAfterimage,
		Tooltip = ::Const.Strings.PerkDescription.NggHAlpAfterimage,
		Icon = "ui/perks/nggh_perk_afterimage.png",
		IconDisabled = "ui/perks/nggh_perk_afterimage_sw.png"
	},
	NggHAlpLivingNightmare = {
		ID = "perk.alp_living_nightmare",
		Script = "scripts/skills/perks/perk_nggh_alp_living_nightmare",
		Name = ::Const.Strings.PerkName.NggHAlpLivingNightmare,
		Tooltip = ::Const.Strings.PerkDescription.NggHAlpLivingNightmare,
		Icon = "ui/perks/nggh_perk_alp_living_nightmare.png",
		IconDisabled = "ui/perks/nggh_perk_alp_living_nightmare_sw.png"
	},
	NggHAlpMindBreak = {
		ID = "perk.mind_break",
		Script = "scripts/skills/perks/perk_nggh_alp_mind_break",
		Name = ::Const.Strings.PerkName.NggHAlpMindBreak,
		Tooltip = ::Const.Strings.PerkDescription.NggHAlpMindBreak,
		Icon = "skills/status_effect_52.png",
		IconDisabled = "ui/perks/nggh_perk_mind_break_sw.png"
	},

// demon alp
	NggHAlpControlFlame = {
		ID = "perk.control_flame",
		Script = "scripts/skills/perks/perk_nggh_alp_control_flame",
		Name = ::Const.Strings.PerkName.NggHAlpControlFlame,
		Tooltip = ::Const.Strings.PerkDescription.NggHAlpControlFlame,
		Icon = "skills/status_effect_116.png",
		IconDisabled = "ui/perks/nggh_perk_hellish_flame_sw.png"
	},
	NggHAlpFieceFlame = {
		ID = "perk.fiece_flame",
		Script = "scripts/skills/perks/perk_nggh_alp_fiece_flame",
		Name = ::Const.Strings.PerkName.NggHAlpFieceFlame,
		Tooltip = ::Const.Strings.PerkDescription.NggHAlpFieceFlame,
		Icon = "skills/status_effect_116.png",
		IconDisabled = "ui/perks/nggh_perk_hellish_flame_sw.png"
	},
	NggHAlpHellishFlame = {
		ID = "perk.hellish_flame",
		Script = "scripts/skills/perks/perk_nggh_alp_hellish_flame",
		Name = ::Const.Strings.PerkName.NggHAlpHellishFlame,
		Tooltip = ::Const.Strings.PerkDescription.NggHAlpHellishFlame,
		Icon = "skills/status_effect_116.png",
		IconDisabled = "ui/perks/nggh_perk_hellish_flame_sw.png"
	},
	NggHAlpShadowCopy = {
		ID = "perk.shadow_copy",
		Script = "scripts/skills/perks/perk_nggh_alp_shadow_copy",
		Name = ::Const.Strings.PerkName.NggHAlpShadowCopy,
		Tooltip = ::Const.Strings.PerkDescription.NggHAlpShadowCopy,
		Icon = "ui/perks/nggh_perk_afterimage.png",
		IconDisabled = "ui/perks/nggh_perk_afterimage_sw.png"
	},

// nacho
	NggHNacho = {
		ID = "perk.nacho",
		Script = "scripts/skills/perks/perk_nggh_nacho",
		Name = ::Const.Strings.PerkName.NggHNacho,
		Tooltip = ::Const.Strings.PerkDescription.NggHNacho,
		Icon = "ui/perks/nggh_perk_nacho.png",
		IconDisabled = "ui/perks/nggh_perk_nacho_sw.png"
	},
	NggHNachoEat = {
		ID = "perk.nacho_eat",
		Script = "scripts/skills/perks/perk_nggh_nacho_eat",
		Name = ::Const.Strings.PerkName.NggHNachoEat,
		Tooltip = ::Const.Strings.PerkDescription.NggHNachoEat,
		Icon = "ui/perks/nggh_perk_energize_meal.png",
		IconDisabled = "ui/perks/nggh_perk_energize_meal_sw.png"
	},
	NggHNachoFrenzy = {
		ID = "perk.frenzy",
		Script = "scripts/skills/perks/perk_nggh_nacho_frenzy",
		Name = ::Const.Strings.PerkName.NggHNachoFrenzy,
		Tooltip = ::Const.Strings.PerkDescription.NggHNachoFrenzy,
		Icon = "ui/perks/nggh_perk_madden.png",
		IconDisabled = "ui/perks/nggh_perk_madden_sw.png"
	},
	NggHNachoVomit = {
		ID = "perk.nacho_vomit",
		Script = "scripts/skills/perks/perk_nggh_nacho_vomit",
		Name = ::Const.Strings.PerkName.NggHNachoVomit,
		Tooltip = ::Const.Strings.PerkDescription.NggHNachoVomit,
		Icon = "ui/perks/nggh_perk_nacho_vomiting.png",
		IconDisabled = "ui/perks/nggh_perk_nacho_vomiting_sw.png"
	},
	NggHNachoBigTummy = {
		ID = "perk.nacho_big_tummy",
		Script = "scripts/skills/perks/perk_nggh_nacho_big_tummy",
		Name = ::Const.Strings.PerkName.NggHNachoBigTummy,
		Tooltip = ::Const.Strings.PerkDescription.NggHNachoBigTummy,
		Icon = "ui/perks/nggh_perk_nacho_big_tummy.png",
		IconDisabled = "ui/perks/nggh_perk_nacho_big_tummy_sw.png"
	},
	NggHNachoScavenger = {
		ID = "perk.nacho_scavenger",
		Script = "scripts/skills/perks/perk_nggh_nacho_scavenger",
		Name = ::Const.Strings.PerkName.NggHNachoScavenger,
		Tooltip = ::Const.Strings.PerkDescription.NggHNachoScavenger,
		Icon = "ui/perks/nggh_perk_scavenger.png",
		IconDisabled = "ui/perks/nggh_perk_scavenger_sw.png"
	},

// unhold
	NggH_Unhold_UnarmedAttack = {
		ID = "perk.unhold_hand_to_hand",
		Script = "scripts/skills/perks/perk_nggh_unhold_hand_to_hand",
		Name = ::Const.Strings.PerkName.NggH_Unhold_UnarmedAttack,
		Tooltip = ::Const.Strings.PerkDescription.NggH_Unhold_UnarmedAttack,
		Icon = "ui/perks/nggh_perk_unhold_hand_to_hand.png",
		IconDisabled = "ui/perks/nggh_perk_unhold_hand_to_hand_sw.png"
	},
	NggH_Unhold_Fling = {
		ID = "perk.unhold_fling",
		Script = "scripts/skills/perks/perk_nggh_unhold_fling",
		Name = ::Const.Strings.PerkName.NggH_Unhold_Fling,
		Tooltip = ::Const.Strings.PerkDescription.NggH_Unhold_Fling,
		Icon = "ui/perks/nggh_perk_unhold_fling.png",
		IconDisabled = "ui/perks/nggh_perk_unhold_fling_sw.png"
	},

// schrat
	NggHSchratShield = {
		ID = "perk.grow_shield",
		Script = "scripts/skills/perks/perk_nggh_schrat_grow_shield",
		Name = ::Const.Strings.PerkName.NggHSchratShield,
		Tooltip = ::Const.Strings.PerkDescription.NggHSchratShield,
		Icon = "skills/status_effect_86.png",
		IconDisabled = "ui/perks/nggh_perk_grow_shield_sw.png"
	},
	NggHSchratSapling = {
		ID = "perk.sapling",
		Script = "scripts/skills/perks/perk_nggh_schrat_sapling",
		Name = ::Const.Strings.PerkName.NggHSchratSapling,
		Tooltip = ::Const.Strings.PerkDescription.NggHSchratSapling,
		Icon = "ui/perks/nggh_perk_sapling.png",
		IconDisabled = "ui/perks/nggh_perk_sapling_sw.png"
	},
	NggHSchratUproot = {
		ID = "perk.uproot",
		Script = "scripts/skills/perks/perk_nggh_schrat_uproot",
		Name = ::Const.Strings.PerkName.NggHSchratUproot,
		Tooltip = ::Const.Strings.PerkDescription.NggHSchratUproot,
		Icon = "ui/perks/nggh_perk_uproot.png",
		IconDisabled = "ui/perks/nggh_perk_uproot_sw.png"
	},
	NggHSchratUprootAoE = {
		ID = "perk.uproot_aoe",
		Script = "scripts/skills/perks/perk_nggh_schrat_uproot_aoe",
		Name = ::Const.Strings.PerkName.NggHSchratUprootAoE,
		Tooltip = ::Const.Strings.PerkDescription.NggHSchratUprootAoE,
		Icon = "ui/perks/nggh_perk_uproot_aoe.png",
		IconDisabled = "ui/perks/nggh_perk_uproot_aoe_sw.png"
	},

// lindwurm
	NggHLindwurmAcid = {
		ID = "perk.lindwurm_acid",
		Script = "scripts/skills/perks/perk_nggh_lindwurm_acid",
		Name = ::Const.Strings.PerkName.NggHLindwurmAcid,
		Tooltip = ::Const.Strings.PerkDescription.NggHLindwurmAcid,
		Icon = "ui/perks/nggh_perk_lindwurm_acid.png",
		IconDisabled = "ui/perks/nggh_perk_lindwurm_acid_sw.png"
	},
	NggHLindwurmIntimidate = {
		ID = "perk.intimidate",
		Script = "scripts/skills/perks/perk_nggh_lindwurm_intimidate",
		Name = ::Const.Strings.PerkName.NggHLindwurmIntimidate,
		Tooltip = ::Const.Strings.PerkDescription.NggHLindwurmIntimidate,
		Icon = "ui/perks/nggh_perk_intimidate.png",
		IconDisabled = "ui/perks/nggh_perk_intimidate_sw.png"
	},
	NggHLindwurmBody = {
		ID = "perk.lindwurm_body",
		Script = "scripts/skills/perks/perk_nggh_lindwurm_body",
		Name = ::Const.Strings.PerkName.NggHLindwurmBody,
		Tooltip = ::Const.Strings.PerkDescription.NggHLindwurmBody,
		Icon = "ui/perks/nggh_perk_lindwurm_body.png",
		IconDisabled = "ui/perks/nggh_perk_lindwurm_body_sw.png"
	},

// kraken
	NggHKrakenBite = {
		ID = "perk.kraken_bite",
		Script = "scripts/skills/perks/perk_nggh_kraken_bite",
		Name = ::Const.Strings.PerkName.NggHKrakenBite,
		Tooltip = ::Const.Strings.PerkDescription.NggHKrakenBite,
		Icon = "ui/perks/nggh_perk_kraken_bite.png",
		IconDisabled = "ui/perks/nggh_perk_kraken_bite_sw.png"
	},
	NggHKrakenDevour = {
		ID = "perk.kraken_devour",
		Script = "scripts/skills/perks/perk_nggh_kraken_devour",
		Name = ::Const.Strings.PerkName.NggHKrakenDevour,
		Tooltip = ::Const.Strings.PerkDescription.NggHKrakenDevour,
		Icon = "ui/perks/nggh_perk_kraken_devour.png",
		IconDisabled = "ui/perks/nggh_perk_kraken_devour_sw.png"
	},
	NggHKrakenEnsnare = {
		ID = "perk.kraken_ensnare",
		Script = "scripts/skills/perks/perk_nggh_kraken_ensnare",
		Name = ::Const.Strings.PerkName.NggHKrakenEnsnare,
		Tooltip = ::Const.Strings.PerkDescription.NggHKrakenEnsnare,
		Icon = "skills/status_effect_95.png",
		IconDisabled = "ui/perks/nggh_perk_kraken_ensnare_sw.png"
	},
	NggHKrakenMove = {
		ID = "perk.kraken_move",
		Script = "scripts/skills/perks/perk_nggh_kraken_move",
		Name = ::Const.Strings.PerkName.NggHKrakenMove,
		Tooltip = ::Const.Strings.PerkDescription.NggHKrakenMove,
		Icon = "ui/perks/nggh_perk_kraken_move.png",
		IconDisabled = "ui/perks/nggh_perk_kraken_move_sw.png"
	},
	NggHKrakenSwing = {
		ID = "perk.kraken_swing",
		Script = "scripts/skills/perks/perk_nggh_kraken_swing",
		Name = ::Const.Strings.PerkName.NggHKrakenSwing,
		Tooltip = ::Const.Strings.PerkDescription.NggHKrakenSwing,
		Icon = "ui/perks/nggh_perk_kraken_sweep.png",
		IconDisabled = "ui/perks/nggh_perk_kraken_sweep_sw.png"
	},
	NggHKrakenTentacle = {
		ID = "perk.kraken_tentacle",
		Script = "scripts/skills/perks/perk_nggh_kraken_tentacle",
		Name = ::Const.Strings.PerkName.NggHKrakenTentacle,
		Tooltip = ::Const.Strings.PerkDescription.NggHKrakenTentacle,
		Icon = "ui/perks/nggh_perk_kraken_tentacle.png",
		IconDisabled = "ui/perks/nggh_perk_kraken_tentacle_sw.png"
	},

// goblin
	NggHGoblinMountTraining = {
		ID = "perk.mount_training",
		Script = "scripts/skills/perks/perk_nggh_goblin_mount_training",
		Name = ::Const.Strings.PerkName.NggHGoblinMountTraining,
		Tooltip = ::Const.Strings.PerkDescription.NggHGoblinMountTraining,
		Icon = "ui/perks/legend_horse_impulsion.png",
		IconDisabled = "ui/perks/legend_horse_impulsion_bw.png"
	},
	NggHGoblinMountedArchery = {
		ID = "perk.mounted_archery",
		Script = "scripts/skills/perks/perk_nggh_goblin_mounted_archery",
		Name = ::Const.Strings.PerkName.NggHGoblinMountedArchery,
		Tooltip = ::Const.Strings.PerkDescription.NggHGoblinMountedArchery,
		Icon = "ui/perks/legend_horse_parthian_shot.png",
		IconDisabled = "ui/perks/legend_horse_parthian_shot_bw.png"
	},
	NggHGoblinMountedCharge = {
		ID = "perk.mounted_charge",
		Script = "scripts/skills/perks/perk_nggh_goblin_mounted_charge",
		Name = ::Const.Strings.PerkName.NggHGoblinMountedCharge,
		Tooltip = ::Const.Strings.PerkDescription.NggHGoblinMountedCharge,
		Icon = "ui/perks/legend_horse_charge.png",
		IconDisabled = "ui/perks/legend_horse_charge_bw.png"
	},

// ghost
	NggHGhostGhastlyTouch = {
		ID = "perk.ghost_ghastly_touch",
		Script = "scripts/skills/perks/perk_nggh_ghost_ghastly_touch",
		Name = ::Const.Strings.PerkName.NggHGhostGhastlyTouch,
		Tooltip = ::Const.Strings.PerkDescription.NggHGhostGhastlyTouch,
		Icon = "ui/perks/nggh_perk_ghost_ghastly_touch.png",
		IconDisabled = "ui/perks/nggh_perk_ghost_ghastly_touch_sw.png"
	},
	NggHGhostSpectralBody = {
		ID = "perk.ghost_spectral_body",
		Script = "scripts/skills/perks/perk_nggh_ghost_spectral_body",
		Name = ::Const.Strings.PerkName.NggHGhostSpectralBody,
		Tooltip = ::Const.Strings.PerkDescription.NggHGhostSpectralBody,
		Icon = "ui/perks/legend_vala_warden.png",
		IconDisabled = "ui/perks/legend_vala_warden_bw.png"
	},
	NggHGhostVanish = {
		ID = "perk.ghost_vanish",
		Script = "scripts/skills/perks/perk_nggh_ghost_vanish",
		Name = ::Const.Strings.PerkName.NggHGhostVanish,
		Tooltip = ::Const.Strings.PerkDescription.NggHGhostVanish,
		Icon = "ui/perks/nggh_perk_ghost_vanish.png",
		IconDisabled = "ui/perks/nggh_perk_ghost_vanish_sw.png"
	},
	NggHGhostPhase = {
		ID = "perk.ghost_phase",
		Script = "scripts/skills/perks/perk_nggh_ghost_phase_through",
		Name = ::Const.Strings.PerkName.NggHGhostPhase,
		Tooltip = ::Const.Strings.PerkDescription.NggHGhostPhase,
		Icon = "ui/perks/nggh_perk_ghost_phase.png",
		IconDisabled = "ui/perks/PiercingBoltPerk_bw.png"
	},
	NggHGhostSoulEater = {
		ID = "perk.ghost_soul_eater",
		Script = "scripts/skills/perks/perk_nggh_ghost_soul_eater",
		Name = ::Const.Strings.PerkName.NggHGhostSoulEater,
		Tooltip = ::Const.Strings.PerkDescription.NggHGhostSoulEater,
		Icon = "ui/perks/legend_draining_touch.png",
		IconDisabled = "ui/perks/legend_draining_touch_bw.png"
	},

// misc
	NggHMiscLineBreaker = {
		ID = "perk.line_breaker",
		Script = "scripts/skills/perks/perk_nggh_misc_line_breaker",
		Name = ::Const.Strings.PerkName.NggHMiscLineBreaker,
		Tooltip = ::Const.Strings.PerkDescription.NggHMiscLineBreaker,
		Icon = "ui/perks/nggh_perk_line_breaker.png",
		IconDisabled = "ui/perks/nggh_perk_line_breaker_sw.png"
	},
	NggHMiscChampion = {
		ID = "perk.champion",
		Script = "scripts/skills/perks/perk_nggh_misc_champion",
		Name = ::Const.Strings.PerkName.NggHMiscChampion,
		Tooltip = ::Const.Strings.PerkDescription.NggHMiscChampion,
		Icon = "skills/status_effect_108.png",
		IconDisabled = "ui/perks/nggh_perk_champion_sw.png"
	},
	NggHMiscDaytime = {
		ID = "perk.daytime",
		Script = "scripts/skills/perks/perk_nggh_misc_daytime",
		Name = ::Const.Strings.PerkName.NggHMiscDaytime,
		Tooltip = ::Const.Strings.PerkDescription.NggHMiscDaytime,
		Icon = "skills/nggh_status_effect_daytime.png",
		IconDisabled = "ui/perks/nggh_perk_daytime_sw.png"
	},
	NggHMiscNighttime = {
		ID = "perk.nighttime",
		Script = "scripts/skills/perks/perk_nggh_misc_nighttime",
		Name = ::Const.Strings.PerkName.NggHMiscNighttime,
		Tooltip = ::Const.Strings.PerkDescription.NggHMiscNighttime,
		Icon = "skills/status_effect_35.png",
		IconDisabled = "skills/status_effect_35.png"
	},
	NggHMiscFairGame = {
		ID = "perk.fair_game",
		Script = "scripts/skills/perks/perk_nggh_misc_fair_game",
		Name = ::Const.Strings.PerkName.NggHMiscFairGame,
		Tooltip = ::Const.Strings.PerkDescription.NggHMiscFairGame,
		Icon = "ui/perks/nggh_perk_fair_game.png",
		IconDisabled = "ui/perks/nggh_perk_fair_game_sw.png"
	},

// bdsm
	NggH_BDSM_WhipLash = {
		ID = "perk.bdsm_whip_lash",
		Script = "scripts/skills/perks/perk_nggh_bdsm_whip_lash",
		Name = ::Const.Strings.PerkName.NggH_BDSM_WhipLash,
		Tooltip = ::Const.Strings.PerkDescription.NggH_BDSM_WhipLash,
		Icon = "ui/perks/nggh_perk_bdsm_whip.png",
		IconDisabled = "ui/perks/nggh_perk_bdsm_whip_sw.png"
	},
	NggH_BDSM_WhipMastery = {
		ID = "perk.bdsm_whip_mastery",
		Script = "scripts/skills/perks/perk_nggh_bdsm_whip_mastery",
		Name = ::Const.Strings.PerkName.NggH_BDSM_WhipMastery,
		Tooltip = ::Const.Strings.PerkDescription.NggH_BDSM_WhipMastery,
		Icon = "ui/perks/nggh_perk_whip_mastery.png",
		IconDisabled = "ui/perks/nggh_perk_whip_mastery_sw.png"
	},
	NggH_BDSM_MaskOn = {
		ID = "perk.bdsm_mask_on",
		Script = "scripts/skills/perks/perk_nggh_bdsm_mask_on",
		Name = ::Const.Strings.PerkName.NggH_BDSM_MaskOn,
		Tooltip = ::Const.Strings.PerkDescription.NggH_BDSM_MaskOn,
		Icon = "ui/perks/nggh_perk_bdsm_mask_on.png",
		IconDisabled = "ui/perks/nggh_perk_bdsm_mask_on_sw.png"
	},
	NggH_BDSM_Bondage = {
		ID = "perk.bdsm_bondage",
		Script = "scripts/skills/perks/perk_nggh_bdsm_bondage",
		Name = ::Const.Strings.PerkName.NggH_BDSM_Bondage,
		Tooltip = ::Const.Strings.PerkDescription.NggH_BDSM_Bondage,
		Icon = "ui/perks/nggh_perk_bdsm_bondage.png",
		IconDisabled = "ui/perks/nggh_perk_bdsm_bondage_sw.png"
	},
	NggH_BDSM_WhipPunish = {
		ID = "perk.bdsm_whip_punish",
		Script = "scripts/skills/perks/perk_nggh_bdsm_whip_punish",
		Name = ::Const.Strings.PerkName.NggH_BDSM_WhipPunish,
		Tooltip = ::Const.Strings.PerkDescription.NggH_BDSM_WhipPunish,
		Icon = "ui/perks/nggh_perk_bdsm_bad_boy_must_be_punished.png",
		IconDisabled = "ui/perks/nggh_perk_bdsm_bad_boy_must_be_punished_sw.png"
	},
	NggH_BDSM_WhipLove = {
		ID = "perk.bdsm_whip_love",
		Script = "scripts/skills/perks/perk_nggh_bdsm_whip_love",
		Name = ::Const.Strings.PerkName.NggH_BDSM_WhipLove,
		Tooltip = ::Const.Strings.PerkDescription.NggH_BDSM_WhipLove,
		Icon = "ui/perks/nggh_perk_bdsm_love_is_pain.png",
		IconDisabled = "ui/perks/nggh_perk_bdsm_love_is_pain_sw.png"
	},
	NggH_BDSM_DommyMommy = {
		ID = "perk.bdsm_dommy_mommy",
		Script = "scripts/skills/perks/perk_nggh_bdsm_dommy_mommy",
		Name = ::Const.Strings.PerkName.NggH_BDSM_DommyMommy,
		Tooltip = ::Const.Strings.PerkDescription.NggH_BDSM_DommyMommy,
		Icon = "ui/perks/nggh_perk_bdsm_dommy_mommy.png",
		IconDisabled = "ui/perks/nggh_perk_bdsm_dommy_mommy_sw.png"
	},

// simp
	NggH_Simp_NoFoodOnlyLove = {
		ID = "perk.simp_no_food_only_love",
		Script = "scripts/skills/perks/perk_nggh_simp_no_food_only_love",
		Name = ::Const.Strings.PerkName.NggH_Simp_NoFoodOnlyLove,
		Tooltip = ::Const.Strings.PerkDescription.NggH_Simp_NoFoodOnlyLove,
		Icon = "ui/perks/nggh_perk_simp_no_food_only_love.png",
		IconDisabled = "ui/perks/nggh_perk_simp_no_food_only_love_sw.png"
	},
	NggH_Simp_Bodyguard = {
		ID = "perk.simp_bodyguard",
		Script = "scripts/skills/perks/perk_nggh_simp_bodyguard",
		Name = ::Const.Strings.PerkName.NggH_Simp_Bodyguard,
		Tooltip = ::Const.Strings.PerkDescription.NggH_Simp_Bodyguard,
		Icon = "ui/perks/nggh_perk_simp_bodyguard.png",
		IconDisabled = "ui/perks/nggh_perk_simp_bodyguard_sw.png"
	},
	NggH_Simp_UndyingLove = {
		ID = "perk.simp_undying_love",
		Script = "scripts/skills/perks/perk_nggh_simp_undying_love",
		Name = ::Const.Strings.PerkName.NggH_Simp_UndyingLove,
		Tooltip = ::Const.Strings.PerkDescription.NggH_Simp_UndyingLove,
		Icon = "ui/perks/nggh_perk_simp_undying_love.png",
		IconDisabled = "ui/perks/nggh_perk_simp_undying_love_sw.png"
	},
	NggH_Simp_LevelUp = {
		ID = "perk.simp_level_up",
		Script = "scripts/skills/perks/perk_nggh_simp_level_up",
		Name = ::Const.Strings.PerkName.NggH_Simp_LevelUp,
		Tooltip = ::Const.Strings.PerkDescription.NggH_Simp_LevelUp,
		Icon = "ui/perks/nggh_perk_simp_level_up.png",
		IconDisabled = "ui/perks/nggh_perk_simp_level_up_sw.png"
	},

// spider
	NggH_Spider_ToughCarapace = {
		ID = "perk.spider_tough_carapace",
		Script = "scripts/skills/perks/perk_nggh_spider_tough_carapace",
		Name = ::Const.Strings.PerkName.NggH_Spider_ToughCarapace,
		Tooltip = ::Const.Strings.PerkDescription.NggH_Spider_ToughCarapace,
		Icon = "ui/perks/nggh_perk_spider_tough_carapace.png",
		IconDisabled = "ui/perks/nggh_perk_spider_tough_carapace_sw.png"
	},

// unhold
	NggH_Unhold_Grapple = {
		ID = "perk.unhold_grapple",
		Script = "scripts/skills/perks/perk_nggh_unhold_grapple",
		Name = ::Const.Strings.PerkName.NggH_Unhold_Grapple,
		Tooltip = ::Const.Strings.PerkDescription.NggH_Unhold_Grapple,
		Icon = "ui/perks/legend_grappler.png",
		IconDisabled = "ui/perks/legend_grappler_bw.png"
	},
	NggH_Unhold_UnarmedTraining = {
		ID = "perk.unhold_unarmed_training",
		Script = "scripts/skills/perks/perk_nggh_unhold_unarmed_training",
		Name = ::Const.Strings.PerkName.NggH_Unhold_UnarmedTraining,
		Tooltip = ::Const.Strings.PerkDescription.NggH_Unhold_UnarmedTraining,
		Icon = "ui/perks/legend_pummel_into_submission.png",
		IconDisabled = "ui/perks/legend_pummel_into_submission_bw.png"
	},
	NggH_Unhold_SpecFists = {
		ID = "perk.unhold_mastery_fist",
		Script = "scripts/skills/perks/perk_nggh_unhold_mastery_fist",
		Name = ::Const.Strings.PerkName.NggH_Unhold_SpecFists,
		Tooltip = ::Const.Strings.PerkDescription.NggH_Unhold_SpecFists,
		Icon = "ui/perks/legend_mastery_unarmed.png",
		IconDisabled = "ui/perks/legend_mastery_unarmed_bw.png"
	},

});

