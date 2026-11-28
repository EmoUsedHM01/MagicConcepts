this.nggh_mod_named_stollwurm_scales_legend_upgrade <- ::inherit("scripts/items/legend_armor/legend_named_armor_upgrade", {
	m = {
		DefaultName = ::Nggh_MagicConcept.Strings.nggh_mod_named_stollwurm_scales_legend_upgrade.DefaultName
	},
	function create()
	{
		this.legend_named_armor_upgrade.create();
		this.m.ID = "legend_armor_upgrade.legend_stollwurm_scales";
		this.m.Type = ::Const.Items.ArmorUpgrades.Cloak;
		this.m.Name = ::Nggh_MagicConcept.Strings.nggh_mod_named_stollwurm_scales_legend_upgrade.Name1;
		this.m.Description = ::Nggh_MagicConcept.Strings.nggh_mod_named_stollwurm_scales_legend_upgrade.Description;
		this.m.ArmorDescription = ::Nggh_MagicConcept.Strings.nggh_mod_named_stollwurm_scales_legend_upgrade.ArmorDescription;
		this.m.Variants = [1, 2];
		this.m.Variant = this.m.Variants[::Math.rand(0, this.m.Variants.len() - 1)];
		this.updateVariant();
		this.m.Value = 6000;
		this.m.Condition = 50;
		this.m.ConditionMax = 50;
		this.m.ConditionModifier = 50;
		this.m.StaminaModifier = -4;
		this.randomizeValues();
	}

	function updateVariant()
	{
		if (this.m.Variants.find(this.m.Variant) == null)
			this.m.Variant = this.m.Variants[0];

		local variant = this.m.Variant > 9 ? this.m.Variant : "0" + this.m.Variant;
		this.m.SpriteBack = "cloak_stollwurm_" + variant + "";
		this.m.SpriteDamagedBack = "cloak_stollwurm_" + variant + "_damaged";
		this.m.SpriteCorpseBack = "cloak_stollwurm_" + variant + "_dead";
		this.m.Icon = "legend_armor/icon_cloak_stollwurm_" + variant + ".png";
		this.m.IconLarge = "legend_armor/inventory_cloak_stollwurm_"  + variant + ".png";
		this.m.OverlayIcon = "legend_armor/icon_cloak_stollwurm_" + variant + ".png";
		this.m.OverlayIconLarge = "legend_armor/inventory_cloak_stollwurm_"  + variant + ".png";
	}

	function randomizeValues()
	{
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

		this.m.Name = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_named_stollwurm_scales_legend_upgrade.Name2, _prefix, this.m.DefaultName);
	}

	function getTooltip()
	{
		local result = this.legend_named_armor_upgrade.getTooltip();
		result.push({
			id = 15,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Nggh_MagicConcept.Strings.nggh_mod_named_stollwurm_scales_legend_upgrade.Tooltip
		});
		return result;
	}

	function onArmorTooltip( _result )
	{
		_result.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Nggh_MagicConcept.Strings.nggh_mod_named_stollwurm_scales_legend_upgrade.Tooltip
		});
	}

	function onUpdateProperties( _properties )
	{
		this.legend_named_armor_upgrade.onUpdateProperties(_properties);
		_properties.IsImmuneToStun = true;
		_properties.IsImmuneToKnockBackAndGrab = true;
	}

	function onEquip()
	{
		this.legend_named_armor_upgrade.onEquip();
		local c = this.m.Armor.getContainer();

		if (!::MSU.isNull(c) && !::MSU.isNull(c.getActor()))
			c.getActor().getFlags().add("body_immune_to_acid");
	}

	function onUnequip()
	{
		local c = this.m.Armor.getContainer();

		if (!::MSU.isNull(c) && !::MSU.isNull(c.getActor()))
			c.getActor().getFlags().remove("body_immune_to_acid");

		this.legend_named_armor_upgrade.onUnequip();
	}
});
