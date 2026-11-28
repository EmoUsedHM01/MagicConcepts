this.nggh_mod_well_fed_effect <- ::inherit("scripts/skills/skill", {
	m = {
		BonusType = 0,
	},
	function create()
	{
		this.m.ID = "effects.well_fed";
		this.m.Name = ::Nggh_MagicConcept.Strings.nggh_mod_well_fed_effect.Name;
		this.m.Icon = "skills/nggh_status_effect_well_fed.png";
		this.m.IconMini = "status_effect_well_fed_mini";
		this.m.Overlay = "status_effect_well_fed";
		this.m.Type = ::Const.SkillType.StatusEffect;
		this.m.Order = ::Const.SkillOrder.Perk;
		this.m.IsRemovedAfterBattle = true;
		this.m.IsSerialized = true;
		this.m.IsStacking = true;
		this.m.IsActive = false;

		// get random bonus
		this.m.BonusType = ::Math.rand(0, this.getAvailableBonus().len() - 1);
	}

	function getDescription()
	{
		return ::Nggh_MagicConcept.Strings.nggh_mod_well_fed_effect.Text1;
	}

	function getTooltip()
	{
		local data = this.getAvailableBonus()[this.m.BonusType];
		local value = (data[3] - 1.0) * 100;
		local ret = [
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
				id = 3,
				type = "text",
				icon = "ui/icons/asset_daily_food.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_well_fed_effect.Tooltip, ::Const.UI.Color.PositiveValue)
			}
		];

		if (value > 0)
		{
			ret.push({
				id = 4,
				type = "text",
				icon = "ui/icons/" + data[2] + ".png",
				text = "[color=" + ::Const.UI.Color.PositiveValue + "]+" + value + "%[/color] " + data[1]
			})
		}
		else
		{
			ret.push({
				id = 4,
				type = "text",
				icon = "ui/icons/" + data[2] + ".png",
				text = "[color=" + ::Const.UI.Color.PositiveValue + "]" + value + "%[/color] " + data[1]
			})
		}

		return ret;
	}

	function getAvailableBonus()
	{
		return [
			["ActionPointsMult",          ::Nggh_MagicConcept.Strings.nggh_mod_well_fed_effect.Text2, "action_points", 1.25],
			["StaminaMult",               ::Nggh_MagicConcept.Strings.nggh_mod_well_fed_effect.Text3,      "fatigue"      , 1.25],
			["BraveryMult",               "Resolve",          "bravery"      , 1.25],
			["InitiativeMult",            "Initiative",       "initiative"   , 1.25],
			["MeleeSkillMult",            ::Nggh_MagicConcept.Strings.nggh_mod_well_fed_effect.Text4,      "melee_skill"  , 1.25],
			["MeleeDefenseMult",          ::Nggh_MagicConcept.Strings.nggh_mod_well_fed_effect.Text5,    "melee_defense", 1.25],
			["MeleeDamageMult",           ::Nggh_MagicConcept.Strings.nggh_mod_well_fed_effect.Text6,     "damage_dealt" , 1.25],
			["DamageReceivedRegularMult", ::Nggh_MagicConcept.Strings.nggh_mod_well_fed_effect.Text7,     "sturdiness"   , 0.75],
			["XPGainMult",                ::Nggh_MagicConcept.Strings.nggh_mod_well_fed_effect.Text8,  "xp_received"  , 1.25],
		];
	}

	function onUpdate( _properties )
	{
		local data = this.getAvailableBonus()[this.m.BonusType];
		_properties[data[0]] *= data[3];
	}

	function onAfterUpdate( _properties )
	{
		// eat less on world map
		_properties.DailyFood = ::Math.max(1, _properties.DailyFood * 0.75);
	}

	function onSerialize( _out )
	{
		_out.writeU8(this.m.BonusType);
	}

	function onDeserialize( _in )
	{
		this.m.BonusType = _in.readU8();
	}

});

