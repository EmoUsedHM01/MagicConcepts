this.perk_nggh_hex_misfortune <- ::inherit("scripts/skills/perk_nggh_hex", {
	m = {},
	function create()
	{
		this.perk_nggh_hex.create();
		this.m.ID = "perk.hex_misfortune";
		this.m.HexType = ::Const.Hex.Type.Misfortune;
		this.m.Name = ::Const.Strings.PerkName.NggHHexMisfortune;
		this.m.Description = ::Const.Strings.PerkDescription.NggHHexMisfortune;
		this.m.PerkGroup = ::Const.Perks.HexeSpecializedHexTree;
		this.m.Icon = "ui/perks/nggh_perk_hex_green.png";
		this.m.Color =::createColor("#06fd0c");
		this.m.ColorName = "green";
	}

	function getAdditionalTooltips()
	{
		return [
			{
				id = 11,
				type = "text",
				icon = "ui/icons/hitchance.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.perk_nggh_hex_misfortune.Tooltip1, ::Const.UI.Color.NegativeValue)
			},
			{
				id = 12,
				type = "text",
				icon = "ui/icons/melee_defense.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.perk_nggh_hex_misfortune.Tooltip2, ::Const.UI.Color.NegativeValue)
			}
		];
	}

	function onUpdate( _properties )
	{
		_properties.RerollDefenseChance += 10;
		_properties.RerollMoraleChance += 10;
	}

});

