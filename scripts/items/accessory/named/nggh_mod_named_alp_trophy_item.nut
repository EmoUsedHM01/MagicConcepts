this.nggh_mod_named_alp_trophy_item <- ::inherit("scripts/items/accessory/named/nggh_mod_named_accessory", {
	m = {},
	function create()
	{
		this.m.Bravery = 5;
		this.m.Initiative = 10;
		this.m.SpecialValue = 15;
		this.nggh_mod_named_accessory.create();
		this.m.ID = "accessory.named_alp_trophy";
		this.m.Name = ::Nggh_MagicConcept.Strings.nggh_mod_named_alp_trophy_item.Name;
		this.m.DefaultName = ::Nggh_MagicConcept.Strings.nggh_mod_named_alp_trophy_item.DefaultName;
		this.m.Description = ::Nggh_MagicConcept.Strings.nggh_mod_named_alp_trophy_item.Description;
		this.m.Icon = "accessory/nggh_named_alp_trophy.png";
		this.m.Sprite = "alp_trophy";
		this.m.IsDroppedAsLoot = true;
		this.m.ShowOnCharacter = true;
		this.m.Value = 2500;
	}

	function getTooltip()
	{
		local result = this.nggh_mod_named_accessory.getTooltip();
		result.push({
			id = 15,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_named_alp_trophy_item.Tooltip, ::Const.UI.Color.PositiveValue, this.m.SpecialValue)
		});
		return result;
	}

	function onUpdateProperties( _properties )
	{
		this.nggh_mod_named_accessory.onUpdateProperties(_properties);
		_properties.MoraleCheckBravery[::Const.MoraleCheckType.MentalAttack] += this.m.SpecialValue;
	}

});

