this.nggh_mod_named_basilisk_trophy_item <- ::inherit("scripts/items/accessory/named/nggh_mod_named_accessory", {
	m = {
		HeadDamage = 0.2
	},
	function create()
	{
		this.m.Initiative = 5;
		this.m.SpecialValue = 5;
		this.nggh_mod_named_accessory.create();
		this.m.ID = "accessory.named_basilisk_trophy";
		this.m.Name = ::Nggh_MagicConcept.Strings.nggh_mod_named_basilisk_trophy_item.Name;
		this.m.DefaultName = ::Nggh_MagicConcept.Strings.nggh_mod_named_basilisk_trophy_item.DefaultName;
		this.m.Description = ::Nggh_MagicConcept.Strings.nggh_mod_named_basilisk_trophy_item.Description;
		this.m.Icon = "accessory/nggh_named_basilisk_trophy.png";
		this.m.Sprite = "basilisk_trophy";
		this.m.IsDroppedAsLoot = true;
		this.m.ShowOnCharacter = true;
		this.m.Value = 3000;
	}

	function randomizeValues()
	{
		this.nggh_mod_named_accessory.randomizeValues();
		this.m.HeadDamage = ::Math.round(this.m.HeadDamage * ::Math.rand(100, 150)) * 0.01;
	}

	function getTooltip()
	{
		local result = this.nggh_mod_named_accessory.getTooltip();
		result.extend([
			{
				id = 15,
				type = "text",
				icon = "ui/icons/chance_to_hit_head.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_named_basilisk_trophy_item.Tooltip1, ::Const.UI.Color.PositiveValue, this.m.SpecialValue)
			},
			{
				id = 16,
				type = "text",
				icon = "ui/icons/damage_dealt.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_named_basilisk_trophy_item.Tooltip2, ::Const.UI.Color.PositiveValue, ::Math.round(this.m.HeadDamage * 100))
			}
		]);
		return result;
	}

	function onUpdateProperties( _properties )
	{
		this.nggh_mod_named_accessory.onUpdateProperties(_properties);
		_properties.HitChance[::Const.BodyPart.Head] += this.m.SpecialValue;
		_properties.DamageAgainstMult[::Const.BodyPart.Head] += this.m.HeadDamage;
	}

	function onSerialize( _out )
	{
		_out.writeF32(this.m.HeadDamage);
		this.nggh_mod_named_accessory.onSerialize(_out);
	}

	function onDeserialize( _in )
	{
		this.m.HeadDamage = _in.readF32();
		this.nggh_mod_named_accessory.onDeserialize(_in);
	}

});
