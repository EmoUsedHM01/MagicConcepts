this.nggh_mod_rune_thorns <- ::inherit("scripts/items/legend_armor/legend_armor_upgrade", {
	m = {},
	function create()
	{
		this.legend_armor_upgrade.create();
		this.m.ID = "legend_armor_upgrade.legend_rune_thorns";
		this.m.Type = ::Const.Items.ArmorUpgrades.Rune;
		this.m.Name = ::Nggh_MagicConcept.Strings.nggh_mod_rune_thorns.Name;
		this.m.Description = ::Nggh_MagicConcept.Strings.nggh_mod_rune_thorns.Description;
		this.m.ArmorDescription = ::Nggh_MagicConcept.Strings.nggh_mod_rune_thorns.ArmorDescription;
		this.m.Icon = "rune_sigils/rune_stone_3.png";
		this.m.IconLarge = this.m.Icon;
		this.m.OverlayIcon = "layers/glow_runed_icon.png";
		this.m.OverlayIconLarge = "layers/glow_runed_inventory.png";
		this.m.SpriteFront = "";
		this.m.SpriteBack = "";
		this.m.SpriteDamagedFront = "";
		this.m.SpriteDamagedBack = "";
		this.m.SpriteCorpseFront = "";
		this.m.SpriteCorpseBack = "";
		this.setRuneVariant(::Legends.Rune.NgGHRsaThorns);
		this.setRuneBonus(false);
		this.m.Value = 1200;
	}

	function getTooltip()
	{
		local result = this.legend_armor_upgrade.getTooltip();
		result.push({
			id = 7,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_rune_thorns.Tooltip, ::Const.UI.Color.PositiveValue, ::Const.UI.Color.PositiveValue, ::Const.UI.Color.PositiveValue)
		});
		return result;
	}

	function onArmorTooltip( _result )
	{
		_result.push({
			id = 7,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_rune_thorns.Tooltip, ::Const.UI.Color.PositiveValue, ::Const.UI.Color.PositiveValue, ::Const.UI.Color.PositiveValue)
		});
	}

	function onEquip()
	{
		this.legend_armor_upgrade.onEquip();
		this.addSkill(::new("scripts/skills/rune_sigils/nggh_mod_RSA_thorns"));
	}

});

