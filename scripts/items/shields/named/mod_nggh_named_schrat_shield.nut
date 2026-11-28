this.mod_nggh_named_schrat_shield <- ::inherit("scripts/items/shields/named/named_shield", {
	m = {},
	function create()
	{
		this.named_shield.create();
		this.m.Variant = 1;
		this.updateVariant();
		this.m.ID = "shield.named_schrat";
		this.m.NameList = ["Shield","Protector","Board","Wall","Cover","Bark","Guardian","Defender","Barricade","Barrier","Bastion","Fortress","Guard","Rampart","Keeper","Warden","Carapace"];
		this.m.Description = ::Nggh_MagicConcept.Strings.mod_nggh_named_schrat_shield.Description;
		this.m.AddGenericSkill = true;
		this.m.ShowOnCharacter = true;
		this.m.Value = 3500;
		this.m.MeleeDefense = 20;
		this.m.RangedDefense = 20;
		this.m.StaminaModifier = -13;
		this.m.Condition = 40;
		this.m.ConditionMax = 40;
		this.randomizeValues();
	}

	function createRandomName()
	{
		return ::MSU.Array.rand(::Const.Strings.SchratNames);
	}

	function setName( _name )
	{
		this.m.Name = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.mod_nggh_named_schrat_shield.Name, _name, ::MSU.Array.rand(this.m.NameList));
	}

	function updateVariant()
	{
		this.m.Sprite = "bust_schrat_shield_0" + this.m.Variant;
		this.m.SpriteDamaged = "bust_schrat_shield_0" + this.m.Variant + "_damaged";
		this.m.ShieldDecal = "bust_schrat_shield_0" + this.m.Variant + "_dead";
		this.m.IconLarge = "shields/nggh_inventory_schrat_shield_0" + this.m.Variant + ".png";
		this.m.Icon = "shields/nggh_icon_schrat_shield_0" + this.m.Variant + ".png";
	}

	function getIconOverlay()
	{
		local L = ["layers/named_icon_glow.png", this.m.Icon];

		if (this.isRuned())
			L.push("layers/glow_runed_icon.png");

		return L;
	}

	function getIconLargeOverlay()
	{
		local L = ["layers/named_inventory_glow.png", this.m.IconLarge];

		if (this.isRuned())
			L.push("layers/glow_runed_inventory.png");

		return L;
	}

	function getTooltip()
	{
		local result = this.named_shield.getTooltip();

		result.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.mod_nggh_named_schrat_shield.Tooltip, ::Const.UI.Color.PositiveValue)
		});

		return result;
	}

	function onEquip()
	{
		if (this.m.Name.len() == 0)
			this.setName(this.createRandomName());

		this.named_shield.onEquip();
		this.addSkill(::new("scripts/skills/actives/shieldwall"));
		this.addSkill(::new("scripts/skills/actives/knock_back"));
	}

	function onBeforeDamageReceived( _attacker, _skill, _hitInfo, _properties )
	{
		if (_skill == null)
			return;

		switch (_hitInfo.DamageType)
		{
			case ::Const.Damage.DamageType.Piercing:
				_properties.DamageReceivedRegularMult *= 0.67; 
				break;

			//case ::Const.Damage.DamageType.Burning:
				//_properties.DamageReceivedRegularMult *= 1.33;
				//break;
		}
	}

	function onCombatFinished()
	{
		this.m.Condition = this.m.ConditionMax;
		this.updateAppearance();
	}

});

