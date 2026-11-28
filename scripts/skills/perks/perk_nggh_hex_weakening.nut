this.perk_nggh_hex_weakening <- ::inherit("scripts/skills/perk_nggh_hex", {
	m = {},
	function create()
	{
		this.perk_nggh_hex.create();
		this.m.ID = "perk.hex_weakening";
		this.m.HexType = ::Const.Hex.Type.Weakening;
		this.m.Name = ::Const.Strings.PerkName.NggHHexWeakening;
		this.m.Description = ::Const.Strings.PerkDescription.NggHHexWeakening;
		this.m.PerkGroup = ::Const.Perks.HexeSpecializedHexTree;
		this.m.Icon = "ui/perks/nggh_perk_hex_yellow.png";
		this.m.Color = ::createColor("#fff006");
		this.m.ColorName = "yellow";
	}

	function getAdditionalTooltips()
	{
		return [
			{
				id = 11,
				type = "text",
				icon = "ui/icons/regular_damage.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.perk_nggh_hex_weakening.Tooltip1, ::Const.UI.Color.NegativeValue)
			},
			{
				id = 12,
				type = "text",
				icon = "ui/icons/fatigue.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.perk_nggh_hex_weakening.Tooltip2, ::Const.UI.Color.NegativeValue)
			},
			{
				id = 11,
				type = "text",
				icon = "ui/icons/fatigue.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.perk_nggh_hex_weakening.Tooltip3, ::Const.UI.Color.NegativeValue)
			}
		];
	}

	function onUpdate( _properties )
	{
		_properties.FatigueRecoveryRateMult *= 1.14;
	}

});

