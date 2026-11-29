this.nggh_mod_named_nach_helm <- ::inherit("scripts/items/legend_helmets/vanity/legend_helmet_nach_helm", {
	m = {
		Potential = {
			Condition = { min = 15, max = 25 },
			StaminaModifier = { min = 0, max = 1 },
			Vision = { min = 0, max = 0 }
		},
		DefaultName = ::Nggh_MagicConcept.Strings.nggh_mod_named_nach_helm.DefaultName
	},
	function create()
	{
		this.legend_helmet_nach_helm.create();
		this.m.ID = "armor.head.nggh_named_nach_helm";
		this.m.ItemType = this.m.ItemType | ::Const.Items.ItemType.Named;
		this.m.Name = this.m.DefaultName;
		this.m.Value = 600;
		this.randomizeValues();
	}

	function randomizeValues()
	{
		this.m.Condition = ::Math.rand(this.m.Potential.Condition.min, this.m.Potential.Condition.max) * 1.0;
		this.m.ConditionMax = this.m.Condition;
		this.m.StaminaModifier = -::Math.rand(this.m.Potential.StaminaModifier.min, this.m.Potential.StaminaModifier.max);
		this.m.Vision = -::Math.rand(this.m.Potential.Vision.min, this.m.Potential.Vision.max);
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
		local result = this.legend_helmet_nach_helm.getTooltip();
		::Legends.Items.Named.ShowArmorPotential(this, result);
		return result;
	}

	function onSerialize( _out )
	{
		this.legend_helmet_nach_helm.onSerialize(_out);
		_out.writeString(this.m.Name);
		_out.writeF32(this.m.ConditionMax);
		_out.writeI8(this.m.StaminaModifier);
		_out.writeI8(this.m.Vision);
	}

	function onDeserialize( _in )
	{
		this.legend_helmet_nach_helm.onDeserialize(_in);
		this.m.Name = _in.readString();
		this.m.ConditionMax = _in.readF32();
		this.m.StaminaModifier = _in.readI8();
		this.m.Vision = _in.readI8();
	}
});
