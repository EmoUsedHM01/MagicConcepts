this.nggh_mod_named_redback_cloak_upgrade <- ::inherit("scripts/items/armor_upgrades/named/nggh_mod_named_armor_upgrade", {
	m = {},
	function create()
	{
		this.nggh_mod_named_armor_upgrade.create();
		this.m.ID = "named_armor_upgrade.legend_redback_cloak";
		this.m.DefaultName = ::Nggh_MagicConcept.Strings.nggh_mod_named_redback_cloak_upgrade.DefaultName;
		this.m.Description = ::Nggh_MagicConcept.Strings.nggh_mod_named_redback_cloak_upgrade.Description;
		this.m.ArmorDescription = ::Nggh_MagicConcept.Strings.nggh_mod_named_redback_cloak_upgrade.ArmorDescription;
		this.m.Icon = "armor_upgrades/nggh_named_upgrade_cloak_black.png";
		this.m.IconLarge = this.m.Icon;
		this.m.OverlayIcon = "armor_upgrades/nggh_icon_named_upgrade_cloak_black.png";
		this.m.OverlayIconLarge = "armor_upgrades/nggh_inventory_named_upgrade_cloak_black.png";
		this.m.SpriteFront = null;
		this.m.SpriteBack = "cloak_redback_01";
		this.m.SpriteDamagedFront = null;
		this.m.SpriteDamagedBack = "cloak_redback_01_damaged";
		this.m.SpriteCorpseFront = null;
		this.m.SpriteCorpseBack = "cloak_redback_01_dead";
		this.m.Value = 5000;
		this.m.ConditionModifier = 10;
		this.m.SpecialValue = 50;
		this.randomizeValues();
	}

	function randomizeValues()
	{
		this.nggh_mod_named_armor_upgrade.randomizeValues();
		this.m.SpecialValue = ::Math.min(60, ::Math.ceil(this.m.SpecialValue * ::Math.rand(105, 120) * 0.01));
	}

	function getTooltip()
	{
		local result = this.nggh_mod_named_armor_upgrade.getTooltip();
		result.extend([
			{
				id = 13,
				type = "text",
				icon = "ui/icons/armor_body.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_named_redback_cloak_upgrade.Tooltip1, ::Const.UI.Color.PositiveValue, ::Math.floor(this.m.ConditionModifier))
			},
			{
				id = 7,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_named_redback_cloak_upgrade.Tooltip2, ::Const.UI.Color.NegativeValue, this.m.SpecialValue)
			}
		]);
		return result;
	}

	function onArmorTooltip( _result )
	{
		_result.push({
			id = 7,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_named_redback_cloak_upgrade.Tooltip2, ::Const.UI.Color.NegativeValue, this.m.SpecialValue)
		});
	}

	function onBeforeDamageReceived( _attacker, _skill, _hitInfo, _properties )
	{
		if (_hitInfo.BodyPart != ::Const.BodyPart.Body)
		{
			return;
		}

		_properties.DamageReceivedRangedMult *= 1.0 - this.m.SpecialValue * 0.01;
	}

});

