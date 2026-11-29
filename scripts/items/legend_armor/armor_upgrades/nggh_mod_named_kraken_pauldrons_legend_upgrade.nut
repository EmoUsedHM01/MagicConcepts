this.nggh_mod_named_kraken_pauldrons_legend_upgrade <- ::inherit("scripts/items/legend_armor/armor_upgrades/legend_armor_pauldrons_kraken", {
	m = {
		Potential = {
			Condition = { min = 50, max = 60 },
			StaminaModifier = { min = 2, max = 4 },
			DirectDamageModifier = { min = 36, max = 45 }
		},
		DefaultName = ::Nggh_MagicConcept.Strings.nggh_mod_named_kraken_pauldrons_legend_upgrade.DefaultName
	},
	function create()
	{
		this.legend_armor_pauldrons_kraken.create();
		this.m.ID = "legend_named_armor_upgrade.nggh_kraken_pauldrons";
		this.m.ItemType = this.m.ItemType | ::Const.Items.ItemType.Named;
		this.m.Name = this.m.DefaultName;
		this.m.Value = 6000;
		this.randomizeValues();
	}

	function randomizeValues()
	{
		this.m.Condition = ::Math.rand(this.m.Potential.Condition.min, this.m.Potential.Condition.max) * 1.0;
		this.m.ConditionMax = this.m.Condition;
		this.m.StaminaModifier = -::Math.rand(this.m.Potential.StaminaModifier.min, this.m.Potential.StaminaModifier.max);
		this.m.DirectDamageModifier = -::Math.rand(this.m.Potential.DirectDamageModifier.min, this.m.Potential.DirectDamageModifier.max) * 1.0;
	}

	function setName( _prefix = "" )
	{
		if (_prefix.len() == 0)
			this.m.Name = this.m.DefaultName;
		else
			this.m.Name = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_named_accessory.Name, _prefix, this.m.DefaultName);
	}

	function getTooltip()
	{
		local result = this.legend_armor_pauldrons_kraken.getTooltip();
		::Legends.Items.Named.ShowArmorPotential(this, result);
		return result;
	}

	function onSerialize( _out )
	{
		_out.writeString(this.m.Name);
		_out.writeF32(this.m.ConditionMax);
		_out.writeI8(this.m.StaminaModifier);
		_out.writeF32(this.m.DirectDamageModifier);
		this.legend_armor_pauldrons_kraken.onSerialize(_out);
	}

	function onDeserialize( _in )
	{
		this.m.Name = _in.readString();
		this.m.ConditionMax = _in.readF32();
		this.m.StaminaModifier = _in.readI8();
		this.m.DirectDamageModifier = _in.readF32();
		this.legend_armor_pauldrons_kraken.onDeserialize(_in);
	}
});
