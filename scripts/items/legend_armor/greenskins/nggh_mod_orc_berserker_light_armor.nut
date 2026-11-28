this.nggh_mod_orc_berserker_light_armor <- ::inherit("scripts/items/legend_armor/legend_armor", {
	m = {},
	function create()
	{
		this.legend_armor.create();
		this.m.Variants = [1];
		this.m.Variant = 1;
		this.updateVariant();
		this.m.ID = "armor.body.orc_berserker_light_armor";
		this.m.Name = ::Nggh_MagicConcept.Strings.nggh_mod_orc_berserker_light_armor.Name;
		this.m.Description = ::Nggh_MagicConcept.Strings.nggh_mod_orc_berserker_light_armor.Description;
		this.m.SlotType = ::Const.ItemSlot.Body;
		this.m.ShowOnCharacter = true;
		this.m.ImpactSound = ["sounds/enemies/skeleton_hurt_03.wav"];
		this.m.InventorySound = this.m.ImpactSound;
		this.m.Condition = 75;
		this.m.ConditionMax = 75;
		this.m.StaminaModifier = -5;

		this.m.Blocked[::Const.Items.ArmorUpgrades.Chain] = true;
		this.m.Blocked[::Const.Items.ArmorUpgrades.Plate] = true;
	}

	function updateVariant()
	{
		this.m.Sprite = "bust_orc_02_armor_01";
		this.m.SpriteDamaged = "bust_orc_02_armor_01_damaged";
		this.m.SpriteCorpse = "bust_orc_02_armor_01_dead";
		this.m.Icon = "armor/nggh_icon_orc_02_armor_01.png";
		this.m.IconLarge = "armor/nggh_inventory_goblin_body_armor.png";
	}

	function onEquip()
	{
		this.legend_armor.onEquip();
		this.m.IsDroppedAsLoot = ::Nggh_MagicConcept.isHexeOrigin();
		local c = this.getContainer();

		if (c != null && c.getActor() != null && !c.getActor().isNull())
			c.getActor().getFlags().add("berserker_armor");
	}

	function onUnequip()
	{
		local c = this.getContainer();

		if (c != null && c.getActor() != null && !c.getActor().isNull())
			c.getActor().getFlags().remove("berserker_armor");

		this.legend_armor.onUnequip();
	}

	function getTooltip()
	{
		local result = this.legend_armor.getTooltip();
		result.extend([
			{
				id = 10,
				type = "text",
				icon = "ui/icons/morale.png",
				text = ::Nggh_MagicConcept.Strings.nggh_mod_orc_berserker_light_armor.Tooltip1
			},
			/*
			{
				id = 10,
				type = "text",
				icon = "ui/icons/morale.png",
				text = "Does not protect from effects that target morale directly, like Fearsome"
			}
			*/
		]);

		local c = this.getContainer();

		if (c == null || c.getActor() == null || c.getActor().isNull())
			return result;

		if (c.getActor().getFlags().has("berserker_helmet"))
			result.extend([
				{
					id = 11,
					type = "text",
					text = ::Nggh_MagicConcept.Strings.nggh_mod_orc_berserker_light_armor.Tooltip2
				},
				{
					id = 12,
					type = "text",
					icon = "ui/icons/special.png",
					text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_orc_berserker_light_armor.Tooltip3, ::Const.UI.Color.NegativeValue, ::Const.MoraleStateName[::Const.Orc.BerserkerArmorMoraleThreshold - 1], ::Const.UI.Color.PositiveValue, ::Const.MoraleStateName[::Const.Orc.BerserkerArmorMoraleThreshold])
				}
			]);

		return result;
	}

	function onUpdateProperties( _properties )
	{
		this.legend_armor.onUpdateProperties(_properties);
		//_properties.IsAffectedByLosingHitpoints = false;
		_properties.IsAffectedByDyingAllies = false;
		_properties.IsAffectedByFleeingAllies = false;
	}

});

