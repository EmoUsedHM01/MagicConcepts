this.nggh_mod_cosmetic <- ::inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "special.cosmetic";
		this.m.Name = ::Nggh_MagicConcept.Strings.nggh_mod_cosmetic.Name;
		this.m.Icon = "skills/nggh_status_effect_cosmetic.png";
		this.m.Description = ::Nggh_MagicConcept.Strings.nggh_mod_cosmetic.Description;
		this.m.Type = ::Const.SkillType.Special | ::Const.SkillType.Trait | ::Const.SkillType.Alert;
		this.m.Order = ::Const.SkillOrder.Last;
		this.m.IsActive = false;
		this.m.IsHidden = true;
		this.m.IsSerialized = false;
	}

	function getTooltip()
	{
		return [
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
				id = 10,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_cosmetic.Tooltip1, ::Const.UI.Color.NegativeValue)
			},
			{
				id = 10,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_cosmetic.Tooltip2, ::Const.UI.Color.PositiveValue)
			},
			{
				id = 10,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_cosmetic.Tooltip3, ::Const.UI.Color.PositiveValue)
			}
		];
	}

	function onAdded()
	{
		this.getContainer().getActor().getItems().setCosplaying(true);
	}

	function onRemoved()
	{
		this.getContainer().getActor().getItems().setCosplaying(false);
	}

	function isHidden()
	{
		if (!::Nggh_MagicConcept.Mod.ModSettings.getSetting("cosmetic_helmet").getValue())
			return true;
			
		return getContainer().getActor().getHeadItem() == null && getContainer().getActor().getBodyItem() == null;
	}

	function onAfterUpdate( _properties )
	{
		if (!::Nggh_MagicConcept.Mod.ModSettings.getSetting("cosmetic_helmet").getValue())
			return;

		local actor = this.getContainer().getActor();
		local h = actor.getHeadItem();
		local a = actor.getBodyItem();

		if (h == null && a == null)
			return;

		local staminaMult = 1.0;
		local armor = 0;
		local armorMax = 0;
		local stamia = 0;
		local vision = 0

		if (this.getContainer().hasSkill("perk.brawny"))
			staminaMult = 0.7;

		if (h != null)
		{
			armor += h.getArmor();
			armorMax += h.getArmorMax();
			stamia += h.getStaminaModifier();
			vision = h.getVision();
		}

		if (a != null)
		{
			armor += a.getArmor();
			armorMax += a.getArmorMax();
			stamia += a.getStaminaModifier();
		}

		_properties.Armor[::Const.BodyPart.Head] -= armor;
		_properties.ArmorMax[::Const.BodyPart.Head] -= armorMax;
		_properties.Stamina -= ::Math.ceil(stamia * staminaMult);
		_properties.Vision -= vision;
	}

});

