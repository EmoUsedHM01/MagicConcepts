this.perk_nggh_charm_enemy_basilisk <- ::inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "perk.charm_enemy_basilisk";
		this.m.Name = ::Const.Strings.PerkName.NggHCharmEnemyBasilisk;
		this.m.Description = ::Const.Strings.PerkDescription.NggHCharmEnemyBasilisk;
		this.m.Icon = "ui/perks/nggh_charm_basilisks.png";
		this.m.Type = ::Const.SkillType.Perk;
		this.m.Order = ::Const.SkillOrder.Perk;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = false;
	}

	function onUpdate( _properties )
	{
		_properties.HitChance[::Const.BodyPart.Head] += 5;
	}

});
