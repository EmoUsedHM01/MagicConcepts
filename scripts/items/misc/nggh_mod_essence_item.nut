this.nggh_mod_essence_item <- ::inherit("scripts/items/item", {
	m = {
		EssenceType = null,
		ChampionName = "",
		Seed = 0
	},
	function create()
	{
		this.item.create();
		this.m.ID = "misc.nggh_essence";
		this.m.SlotType = ::Const.ItemSlot.None;
		this.m.ItemType = ::Const.Items.ItemType.Usable;
		this.m.IsDroppedAsLoot = true;
		this.m.IsAllowedInBag = false;
		this.m.IsUsable = true;
		this.m.Value = 1500;
		this.m.Seed = ::Math.rand(1, 1000000000);
		this.setEssenceType("alps");
	}

	function getEssenceType()
	{
		return this.m.EssenceType;
	}

	function getChampionName()
	{
		return this.m.ChampionName;
	}

	function getSeed()
	{
		return this.m.Seed;
	}

	function setEssenceType( _type, _championName = "" )
	{
		this.m.EssenceType = _type;
		this.m.ChampionName = _championName;
		this.m.ID = "misc.nggh_essence_" + _type;
		this.m.Name = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_essence_item.Name, this.getBeastName());
		this.m.Description = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_essence_item.Description, this.getBeastName());
		this.m.Icon = "consumables/essence_vial_" + _type + ".png";
	}

	function getBeastName()
	{
		local names = ::Nggh_MagicConcept.Strings.nggh_mod_essence_item.Beasts;
		return this.m.EssenceType in names ? names[this.m.EssenceType] : ::Nggh_MagicConcept.Strings.nggh_mod_essence_item.Generic;
	}

	function getTooltip()
	{
		local result = [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			},
			{
				id = 66,
				type = "text",
				text = this.getValueString()
			},
			{
				id = 3,
				type = "image",
				image = this.getIcon()
			}
		];

		if (this.m.ChampionName != "")
		{
			result.push({
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_essence_item.Champion, this.m.ChampionName)
			});
		}

		result.push({
			id = 65,
			type = "text",
			text = ::Nggh_MagicConcept.Strings.nggh_mod_essence_item.Usage
		});
		return result;
	}

	function playInventorySound( _eventType )
	{
		::Sound.play("sounds/bottle_01.wav", ::Const.Sound.Volume.Inventory);
	}

	function onUse( _actor, _item = null )
	{
		return ::Nggh_MagicConcept.Essence.applyToActor(this, _actor);
	}

	function onSerialize( _out )
	{
		this.item.onSerialize(_out);
		_out.writeString(this.m.EssenceType);
		_out.writeString(this.m.ChampionName);
		_out.writeI32(this.m.Seed);
	}

	function onDeserialize( _in )
	{
		this.item.onDeserialize(_in);
		local type = _in.readString();
		local championName = _in.readString();
		this.m.Seed = _in.readI32();
		this.setEssenceType(type, championName);
	}
});
