// rune effects
::Legends.Effects.addEffectDefObjects({
	NgGHRswCorrosion = {
		ID = "special.mod_RSW_corrosion",
		Script = "scripts/skills/rune_sigils/nggh_mod_RSW_corrosion",
		Name = ::Nggh_MagicConcept.Strings.runes.Name1,
		Type = "rune_sigils"
	},
	NgGHRswLucky = {
		ID = "special.mod_RSW_lucky",
		Script = "scripts/skills/rune_sigils/nggh_mod_RSW_lucky",
		Name = ::Nggh_MagicConcept.Strings.runes.Name2,
		Type = "rune_sigils"
	},
	NgGHRswUnstable = {
		ID = "special.mod_RSW_unstable",
		Script = "scripts/skills/rune_sigils/nggh_mod_RSW_unstable",
		Name = ::Nggh_MagicConcept.Strings.runes.Name3,
		Type = "rune_sigils"
	},
	NgGHRshNightVision = {
		ID = "special.mod_RSH_night_vision",
		Script = "scripts/skills/rune_sigils/nggh_mod_RSH_night_vision",
		Name = ::Nggh_MagicConcept.Strings.runes.Name4,
		Type = "rune_sigils"
	},
	NgGHRsaRepulsion = {
		ID = "special.mod_RSA_repulsion",
		Script = "scripts/skills/rune_sigils/nggh_mod_RSA_repulsion",
		Name = ::Nggh_MagicConcept.Strings.runes.Name5,
		Type = "rune_sigils"
	},
	NgGHRshShielding = {
		ID = "special.magic_shield",
		Script = "scripts/skills/rune_sigils/nggh_mod_RSH_shielding",
		Name = ::Nggh_MagicConcept.Strings.runes.Name6,
		Type = "rune_sigils"
	},
	NgGHRsaThorns = {
		ID = "special.mod_RSA_thorns",
		Script = "scripts/skills/rune_sigils/nggh_mod_RSA_thorns",
		Name = ::Nggh_MagicConcept.Strings.runes.Name7,
		Type = "rune_sigils"
	},
	NgGHRssBrimstone = {
		ID = "effects.mod_RSS_brimstone",
		Script = "scripts/skills/rune_sigils/nggh_mod_RSS_brimstone",
		Name = ::Nggh_MagicConcept.Strings.runes.Name8,
		Type = "rune_sigils"
	},
});


// rune defs
::Legends.Rune.NgGHRswCorrosion <- ::Legends.Runes.add({
	ItemType = ::Legends.Runes.Target.Weapon,
	Name = ::Nggh_MagicConcept.Strings.runes.Name9,
	Description = ::Nggh_MagicConcept.Strings.runes.Description1,
	Icon = "rune_sigils/rune_stone_1.png",
	IconLarge = "rune_sigils/rune_stone_1.png",
	Effect = ::Legends.Effect.NgGHRswCorrosion,
	Script = "scripts/items/rune_sigils/legend_vala_inscription_token",
	Tooltip = ::Nggh_MagicConcept.Strings.runes.Tooltip1,
	ShortTooltip = ::Nggh_MagicConcept.Strings.runes.ShortTooltip1,
	RuneTooltip = ::Nggh_MagicConcept.Strings.runes.RuneTooltip1,
	EffectValues = []
});

::Legends.Rune.NgGHRswLucky <- ::Legends.Runes.add({
	ItemType = ::Legends.Runes.Target.Weapon,
	Name = ::Nggh_MagicConcept.Strings.runes.Name10,
	Description = ::Nggh_MagicConcept.Strings.runes.Description1,
	Icon = "rune_sigils/rune_stone_1.png",
	IconLarge = "rune_sigils/rune_stone_1.png",
	Effect = ::Legends.Effect.NgGHRswLucky,
	Script = "scripts/items/rune_sigils/legend_vala_inscription_token",
	Tooltip = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.runes.Tooltip2, ::Const.LuckyRuneChanceModifier),
	ShortTooltip = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.runes.ShortTooltip2, ::Const.LuckyRuneChanceModifier),
	RuneTooltip = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.runes.RuneTooltip2, ::Const.LuckyRuneChanceModifier),
	EffectValues = []
});

::Legends.Rune.NgGHRswUnstable <- ::Legends.Runes.add({
	ItemType = ::Legends.Runes.Target.Weapon,
	Name = ::Nggh_MagicConcept.Strings.runes.Name11,
	Description = ::Nggh_MagicConcept.Strings.runes.Description1,
	Icon = "rune_sigils/rune_stone_1.png",
	IconLarge = "rune_sigils/rune_stone_1.png",
	Effect = ::Legends.Effect.NgGHRswUnstable,
	Script = "scripts/items/rune_sigils/legend_vala_inscription_token",
	Tooltip = ::Nggh_MagicConcept.Strings.runes.Tooltip3,
	ShortTooltip = ::Nggh_MagicConcept.Strings.runes.ShortTooltip3,
	RuneTooltip = ::Nggh_MagicConcept.Strings.runes.RuneTooltip3,
	EffectValues = []
});

::Legends.Rune.NgGHRshNightVision <- ::Legends.Runes.add({
	ItemType = ::Legends.Runes.Target.Helmet,
	Name = ::Nggh_MagicConcept.Strings.runes.Name12,
	Description = ::Nggh_MagicConcept.Strings.runes.Description2,
	Icon = "rune_sigils/rune_stone_2.png",
	IconLarge = "rune_sigils/rune_stone_2.png",
	Effect = ::Legends.Effect.NgGHRshNightVision,
	Script = "scripts/items/legend_helmets/runes/nggh_mod_rune_night_vision",
	Tooltip = ::Nggh_MagicConcept.Strings.runes.Tooltip4,
	ShortTooltip = ::Nggh_MagicConcept.Strings.runes.ShortTooltip4,
	RuneTooltip = ::Nggh_MagicConcept.Strings.runes.RuneTooltip4,
	EffectValues = []
});

::Legends.Rune.NgGHRshShielding <- ::Legends.Runes.add({
	ItemType = ::Legends.Runes.Target.Helmet,
	Name = ::Nggh_MagicConcept.Strings.runes.Name13,
	Description = ::Nggh_MagicConcept.Strings.runes.Description2,
	Icon = "rune_sigils/rune_stone_2.png",
	IconLarge = "rune_sigils/rune_stone_2.png",
	Effect = ::Legends.Effect.NgGHRshShielding,
	Script = "scripts/items/legend_helmets/runes/nggh_mod_rune_shielding",
	Tooltip = ::Nggh_MagicConcept.Strings.runes.Tooltip5,
	ShortTooltip = ::Nggh_MagicConcept.Strings.runes.ShortTooltip5,
	RuneTooltip = ::Nggh_MagicConcept.Strings.runes.RuneTooltip5,
	EffectValues = [
		[1, 2]
	]
});

::Legends.Rune.NgGHRsaRepulsion <- ::Legends.Runes.add({
	ItemType = ::Legends.Runes.Target.Armor,
	Name = ::Nggh_MagicConcept.Strings.runes.Name14,
	Description = ::Nggh_MagicConcept.Strings.runes.Description3,
	Icon = "rune_sigils/rune_stone_3.png",
	IconLarge = "rune_sigils/rune_stone_3.png",
	Effect = ::Legends.Effect.NgGHRsaRepulsion,
	Script = "scripts/items/legend_armor/runes/nggh_mod_rune_repulsion",
	Tooltip = ::Nggh_MagicConcept.Strings.runes.Tooltip6,
	ShortTooltip = ::Nggh_MagicConcept.Strings.runes.ShortTooltip6,
	RuneTooltip = ::Nggh_MagicConcept.Strings.runes.RuneTooltip6,
	EffectValues = []
});

::Legends.Rune.NgGHRsaThorns <- ::Legends.Runes.add({
	ItemType = ::Legends.Runes.Target.Armor,
	Name = ::Nggh_MagicConcept.Strings.runes.Name15,
	Description = ::Nggh_MagicConcept.Strings.runes.Description3,
	Icon = "rune_sigils/rune_stone_3.png",
	IconLarge = "rune_sigils/rune_stone_3.png",
	Effect = ::Legends.Effect.NgGHRsaThorns,
	Script = "scripts/items/legend_armor/runes/nggh_mod_rune_thorns",
	Tooltip = ::Nggh_MagicConcept.Strings.runes.Tooltip7,
	ShortTooltip = ::Nggh_MagicConcept.Strings.runes.ShortTooltip7,
	RuneTooltip = ::Nggh_MagicConcept.Strings.runes.RuneTooltip7,
	EffectValues = []
});

::Legends.Rune.NgGHRssBrimstone <- ::Legends.Runes.add({
	ItemType = ::Legends.Runes.Target.Shield,
	Name = ::Nggh_MagicConcept.Strings.runes.Name16,
	Description = ::Nggh_MagicConcept.Strings.runes.Description4,
	Icon = "rune_sigils/rune_stone_4.png",
	IconLarge = "rune_sigils/rune_stone_4.png",
	Effect = ::Legends.Effect.NgGHRssBrimstone,
	Script = "scripts/items/rune_sigils/legend_vala_inscription_token",
	Tooltip = ::Nggh_MagicConcept.Strings.runes.Tooltip8,
	ShortTooltip = ::Nggh_MagicConcept.Strings.runes.ShortTooltip8,
	RuneTooltip = ::Nggh_MagicConcept.Strings.runes.RuneTooltip8,
	EffectValues = []
});

::Nggh_MagicConcept.setupRuneBlueprint <- function( _blueprint, _rune, _id )
{
	_blueprint.m.ID = _id;
	_blueprint.m.Rune <- _rune;
	_blueprint.m.BlueprintType = "Enchanting";
	_blueprint.m.ItemScript <- "scripts/items/rune_sigils/legend_vala_inscription_token";
	_blueprint.m.Ingredients <- [
		{
			Script = "scripts/items/trade/uncut_gems_item",
			Num = 1
		}
	];
	_blueprint.m.Cost = 1200;
	_blueprint.m.Category <- 0;
	_blueprint.m.ProfessionRequired <- false;
	_blueprint.m.AlternativeRequirements <- [
		[::Legends.Background.LegendVala, ::Legends.Backgrounds]
	];
	_blueprint.m.RequireAll <- false;
	_blueprint.m.Crafts <- 1;
}

if ("Runechosen" in ::Legends.Runes)
{
	::Legends.Runes.Runechosen.Weapon.extend([
		::Legends.Rune.NgGHRswCorrosion,
		::Legends.Rune.NgGHRswUnstable
	]);
	::Legends.Runes.Runechosen.Body.extend([
		::Legends.Rune.NgGHRsaRepulsion,
		::Legends.Rune.NgGHRsaThorns
	]);
	::Legends.Runes.Runechosen.Head.extend([
		::Legends.Rune.NgGHRshNightVision,
		::Legends.Rune.NgGHRshShielding
	]);
}
