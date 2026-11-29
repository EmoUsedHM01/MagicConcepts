this.nggh_mod_named_demonalp_trophy_item <- ::inherit("scripts/items/accessory/named/nggh_mod_named_accessory", {
	m = {},
	function create()
	{
		this.m.Initiative = 10;
		this.m.SpecialValue = 10;
		this.nggh_mod_named_accessory.create();
		this.m.ID = "accessory.nggh_named_demonalp_trophy";
		this.m.Name = ::Nggh_MagicConcept.Strings.nggh_mod_named_demonalp_trophy_item.Name;
		this.m.DefaultName = ::Nggh_MagicConcept.Strings.nggh_mod_named_demonalp_trophy_item.DefaultName;
		this.m.Description = ::Nggh_MagicConcept.Strings.nggh_mod_named_demonalp_trophy_item.Description;
		this.m.Icon = "accessory/demonalp_trophy.png";
		this.m.Sprite = "alp_trophy";
		this.m.IsDroppedAsLoot = true;
		this.m.ShowOnCharacter = true;
		this.m.Value = 4000;
	}

	function getTooltip()
	{
		local result = this.nggh_mod_named_accessory.getTooltip();
		local strings = ::Nggh_MagicConcept.Strings.nggh_mod_named_demonalp_trophy_item;
		result.push({
			id = 15,
			type = "text",
			icon = "ui/icons/xp_received.png",
			text = ::Nggh_MagicConcept.text(strings.Tooltip1, this.m.SpecialValue)
		});
		result.push({
			id = 16,
			type = "text",
			icon = "ui/icons/vision.png",
			text = strings.Tooltip2
		});
		result.push({
			id = 17,
			type = "text",
			icon = "ui/icons/special.png",
			text = strings.Tooltip3
		});
		return result;
	}

	function onUpdateProperties( _properties )
	{
		this.nggh_mod_named_accessory.onUpdateProperties(_properties);
		_properties.XPGainMult *= 1.0 + this.m.SpecialValue * 0.01;
		_properties.Vision += 1;
	}

	// same night bonus as the Legends Demon Alp Trophy Necklace
	function onAfterUpdateProperties( _properties )
	{
		this.nggh_mod_named_accessory.onAfterUpdateProperties(_properties);

		if (this.getContainer() == null || this.getContainer().getActor() == null)
			return;

		if (_properties.IsAffectedByNight && ::Legends.Effects.has(this.getContainer().getActor(), ::Legends.Effect.Night))
		{
			_properties.Vision += 1;
			_properties.RangedSkillMult *= 1.214;
			_properties.RangedDefense *= 1.214;
		}
	}
});
