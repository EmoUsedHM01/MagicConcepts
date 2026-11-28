this.nggh_mod_named_white_wolf_pelt_legend_upgrade <- ::inherit("scripts/items/legend_armor/legend_named_armor_upgrade", {
	m = {
		DefaultName = ::Nggh_MagicConcept.Strings.nggh_mod_named_white_wolf_pelt_legend_upgrade.DefaultName,
		SpecialValue = 15
	},
	function create()
	{
		this.legend_named_armor_upgrade.create();
		this.m.ID = "legend_named_armor_upgrade.legend_white_wolf_pelt";
		this.m.Type = ::Const.Items.ArmorUpgrades.Cloak;
		this.m.Name = ::Nggh_MagicConcept.Strings.nggh_mod_named_white_wolf_pelt_legend_upgrade.Name1;
		this.m.Description = ::Nggh_MagicConcept.Strings.nggh_mod_named_white_wolf_pelt_legend_upgrade.Description;
		this.m.ArmorDescription = ::Nggh_MagicConcept.Strings.nggh_mod_named_white_wolf_pelt_legend_upgrade.ArmorDescription;
		this.m.Variants = [1];
		this.m.Variant = this.m.Variants[::Math.rand(0, this.m.Variants.len() - 1)];
		this.updateVariant();
		this.m.Value = 6000;
		this.m.Condition = 25;
		this.m.ConditionMax = 25;
		this.m.ConditionModifier = 25;
		this.m.StaminaModifier = -1;
		this.randomizeValues();
	}

	function updateVariant()
	{
		if (this.m.Variants.find(this.m.Variant) == null)
			this.m.Variant = this.m.Variants[0];

		local variant = this.m.Variant > 9 ? this.m.Variant : "0" + this.m.Variant;
		this.m.SpriteBack = "cloak_pelt_wolf_white_" + variant + "_back";
		this.m.SpriteDamagedBack = "cloak_pelt_wolf_white_" + variant + "_back_damaged";
		this.m.SpriteCorpseBack = "cloak_pelt_wolf_white_" + variant + "_back_dead";
		this.m.SpriteFront = "cloak_pelt_wolf_white_" + variant + "_front";
		this.m.SpriteDamagedFront = "cloak_pelt_wolf_white_" + variant + "_front_damaged";
		this.m.SpriteCorpseFront = "cloak_pelt_wolf_white_" + variant + "_front_dead";
		this.m.Icon = "legend_armor/icon_cloak_pelt_wolf_white_" + variant + ".png";
		this.m.IconLarge = "legend_armor/inventory_cloak_pelt_wolf_white_"  + variant + ".png";
		this.m.OverlayIcon = "legend_armor/icon_cloak_pelt_wolf_white_" + variant + ".png";
		this.m.OverlayIconLarge = "legend_armor/inventory_cloak_pelt_wolf_white_"  + variant + ".png";
	}

	function randomizeValues()
	{
		this.m.SpecialValue = ::Math.min(30, ::Math.floor(this.m.SpecialValue * ::Math.rand(120, 150) * 0.01));
		this.m.StaminaModifier = ::Math.min(0, this.m.StaminaModifier + ::Math.rand(0, 2));
		this.m.Condition = ::Math.floor(this.m.Condition * ::Math.rand(115, 133) * 0.01) * 1.0;
		this.m.ConditionMax = this.m.Condition;
	}

	function setName( _prefix = "" )
	{
		if (this.m.DefaultName.len() == 0)
		{
			this.m.Name = _prefix;
			return;
		}

		if (_prefix.len() == 0)
		{
			this.m.Name = this.m.DefaultName;
			return;
		}

		this.m.Name = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_named_white_wolf_pelt_legend_upgrade.Name2, _prefix, this.m.DefaultName);
	}

	function getTooltip()
	{
		local result = this.legend_named_armor_upgrade.getTooltip();
		result.push({
			id = 15,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_named_white_wolf_pelt_legend_upgrade.Tooltip, ::Const.UI.Color.NegativeValue, this.m.SpecialValue)
		});
		return result;
	}

	function onArmorTooltip( _result )
	{
		_result.push({
			id = 15,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_named_white_wolf_pelt_legend_upgrade.Tooltip, ::Const.UI.Color.NegativeValue, this.m.SpecialValue)
		});
	}

	function onUpdateProperties( _properties )
	{
		this.legend_named_armor_upgrade.onUpdateProperties(_properties);
		_properties.Threat += this.m.SpecialValue;
	}

	function onSerialize( _out )
	{
		_out.writeI16(this.m.SpecialValue);
		this.legend_named_armor_upgrade.onSerialize(_out);
	}

	function onDeserialize( _in )
	{
		this.m.SpecialValue = _in.readI16();
		this.legend_named_armor_upgrade.onDeserialize(_in);
	}

});

