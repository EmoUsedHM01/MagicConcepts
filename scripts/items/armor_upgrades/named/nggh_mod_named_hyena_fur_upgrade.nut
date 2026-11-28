this.nggh_mod_named_hyena_fur_upgrade <- ::inherit("scripts/items/armor_upgrades/named/nggh_mod_named_armor_upgrade", {
	m = {},
	function create()
	{
		this.nggh_mod_named_armor_upgrade.create();
		this.m.ID = "named_armor_upgrade.hyena_fur";
		this.m.DefaultName = ::Nggh_MagicConcept.Strings.nggh_mod_named_hyena_fur_upgrade.DefaultName;
		this.m.Description = ::Nggh_MagicConcept.Strings.nggh_mod_named_hyena_fur_upgrade.Description;
		this.m.ArmorDescription = ::Nggh_MagicConcept.Strings.nggh_mod_named_hyena_fur_upgrade.ArmorDescription;
		this.m.Icon = "armor_upgrades/nggh_named_upgrade_26.png";
		this.m.IconLarge = this.m.Icon;
		this.m.OverlayIcon = "armor_upgrades/nggh_icon_named_upgrade_26.png";
		this.m.OverlayIconLarge = "armor_upgrades/nggh_inventory_named_upgrade_26.png";
		this.m.SpriteFront = "upgrade_26_front";
		this.m.SpriteBack = "upgrade_26_back";
		this.m.SpriteDamagedFront = "upgrade_26_front_damaged";
		this.m.SpriteDamagedBack = "upgrade_26_back";
		this.m.SpriteCorpseFront = "upgrade_26_front_dead";
		this.m.SpriteCorpseBack = "upgrade_26_back_dead";
		this.m.Value = 1000;
		this.m.ConditionModifier = 15;
		this.m.StaminaModifier = 0;
		this.m.SpecialValue = 15;
		this.randomizeValues();
	}

	function randomizeValues()
	{
		this.nggh_mod_named_armor_upgrade.randomizeValues();
		this.m.SpecialValue = ::Math.min(25, ::Math.ceil(this.m.SpecialValue * ::Math.rand(115, 140) * 0.01));
	}

	function getTooltip()
	{
		local result = this.nggh_mod_named_armor_upgrade.getTooltip();
		result.push({
			id = 13,
			type = "text",
			icon = "ui/icons/armor_body.png",
			text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_named_hyena_fur_upgrade.Tooltip1, ::Const.UI.Color.PositiveValue, ::Math.floor(this.m.ConditionModifier))
		});
		result.push({
			id = 15,
			type = "text",
			icon = "ui/icons/initiative.png",
			text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_named_hyena_fur_upgrade.Tooltip2, ::Const.UI.Color.PositiveValue, this.m.SpecialValue)
		});
		return result;
	}

	function onArmorTooltip( _result )
	{
		_result.push({
			id = 15,
			type = "text",
			icon = "ui/icons/initiative.png",
			text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_named_hyena_fur_upgrade.Tooltip2, ::Const.UI.Color.PositiveValue, this.m.SpecialValue)
		});
	}

	function onUpdateProperties( _properties )
	{
		_properties.Initiative += this.m.SpecialValue();
	}

});

