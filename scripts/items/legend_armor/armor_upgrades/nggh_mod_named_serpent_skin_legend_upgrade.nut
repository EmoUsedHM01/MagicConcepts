this.nggh_mod_named_serpent_skin_legend_upgrade <- ::inherit("scripts/items/legend_armor/legend_named_armor_upgrade", {
	m = {
		DefaultName = ::Nggh_MagicConcept.Strings.nggh_mod_named_serpent_skin_legend_upgrade.DefaultName
	},
	function create()
	{
		this.legend_named_armor_upgrade.create();
		this.m.ID = "legend_named_armor_upgrade.serpent_skin";
		this.m.Type = ::Const.Items.ArmorUpgrades.Cloak;
		this.m.Name = ::Nggh_MagicConcept.Strings.nggh_mod_named_serpent_skin_legend_upgrade.Name1;
		this.m.Description = ::Nggh_MagicConcept.Strings.nggh_mod_named_serpent_skin_legend_upgrade.Description;
		this.m.ArmorDescription = ::Nggh_MagicConcept.Strings.nggh_mod_named_serpent_skin_legend_upgrade.ArmorDescription;
		this.m.Variants = [1];
		this.m.Variant = this.m.Variants[::Math.rand(0, this.m.Variants.len() - 1)];
		this.updateVariant();
		this.m.Value = 600;
		this.m.ConditionModifier = 25;
		this.m.Condition = 25;
		this.m.ConditionMax = 25;
		this.m.StaminaModifier = -1;
		this.randomizeValues();
	}

	function updateVariant()
	{
		if (this.m.Variants.find(this.m.Variant) == null)
			this.m.Variant = this.m.Variants[0];

		local variant = this.m.Variant > 9 ? this.m.Variant : "0" + this.m.Variant;
		this.m.SpriteBack = "cloak_serpent_" + variant + "";
		this.m.SpriteDamagedBack = "cloak_serpent_" + variant + "_damaged";
		this.m.SpriteCorpseBack = "cloak_serpent_" + variant + "_dead";
		this.m.Icon = "legend_armor/icon_cloak_serpent_" + variant + ".png";
		this.m.IconLarge = "legend_armor/inventory_cloak_serpent_"  + variant + ".png";
		this.m.OverlayIcon = "legend_armor/icon_cloak_serpent_" + variant + ".png";
		this.m.OverlayIconLarge = "legend_armor/inventory_cloak_serpent_"  + variant + ".png";
	}

	function randomizeValues()
	{
		this.m.StaminaModifier = ::Math.min(0, this.m.StaminaModifier + ::Math.rand(0, 2));
		this.m.Condition = ::Math.floor(this.m.ConditionMax * ::Math.rand(115, 150) * 0.01) * 1.0;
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

		this.m.Name = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_named_serpent_skin_legend_upgrade.Name2, _prefix, this.m.DefaultName);
	}

	function getTooltip()
	{
		local result = this.legend_named_armor_upgrade.getTooltip();
		result.push({
			id = 15,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_named_serpent_skin_legend_upgrade.Tooltip, ::Const.UI.Color.NegativeValue)
		});
		return result;
	}

	function onArmorTooltip( _result )
	{
		_result.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_named_serpent_skin_legend_upgrade.Tooltip, ::Const.UI.Color.NegativeValue)
		});
	}

	function onEquip()
	{
		this.legend_named_armor_upgrade.onEquip();
		local c = this.m.Armor.getContainer();

		if (!::MSU.isNull(c) && !::MSU.isNull(c.getActor()))
			c.getActor().getSkills().add(::new("scripts/skills/items/firearms_resistance_skill"));
	}

	function onUnequip()
	{
		local c = this.m.Armor.getContainer();

		if (!::MSU.isNull(c) && !::MSU.isNull(c.getActor()))
			c.getActor().getSkills().removeByID("items.firearms_resistance");
		
		this.legend_named_armor_upgrade.onUnequip();
	}
});
