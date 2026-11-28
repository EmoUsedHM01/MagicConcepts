this.perk_nggh_charm_nudist <- ::inherit("scripts/skills/skill", {
	m = {
		Bonus = 5,
	},
	function create()
	{
		this.m.ID = "perk.charm_nudist";
		this.m.Name = ::Const.Strings.PerkName.NggHCharmNudist;
		this.m.Icon = "ui/perks/nggh_perk_charm_nudist.png";
		this.m.Type = ::Const.SkillType.Perk | ::Const.SkillType.StatusEffect;
		this.m.Order = ::Const.SkillOrder.Perk;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = false;
	}

	function getBonus()
	{
		local bodyitem = this.getContainer().getActor().getBodyItem();
		local headitem = this.getContainer().getActor().getHeadItem();

		if (bodyitem == null && headitem == null)
		{
			return this.m.Bonus;
		}

		return 0;
	}

	function isHidden()
	{
		return ::Math.floor(this.getChance() * 100) >= 100;
	}

	function getDescription()
	{
		return ::Nggh_MagicConcept.Strings.perk_nggh_charm_nudist.Text;
	}

	function getTooltip()
	{
		local fm = ::Math.round(this.getChance() * 100);
		local tooltip = this.skill.getTooltip();
		local bodyitem = this.getContainer().getActor().getBodyItem();
		local headitem = this.getContainer().getActor().getHeadItem();

		if (bodyitem == null && headitem == null)
		{
			tooltip.extend([
				{
					id = 6,
					type = "text",
					icon = "ui/icons/special.png",
					text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.perk_nggh_charm_nudist.Tooltip1, ::Const.UI.Color.PositiveValue, fm)
				},
				{
					id = 6,
					type = "text",
					icon = "ui/icons/health.png",
					text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.perk_nggh_charm_nudist.Tooltip2, ::Const.UI.Color.PositiveValue)
				},
			]);

			return tooltip;
		}
		
		tooltip.push({
			id = 6,
			type = "text",
			icon = "ui/tooltips/warning.png",
			text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.perk_nggh_charm_nudist.Tooltip3, ::Const.UI.Color.NegativeValue)
		});

		return tooltip;
	}

	function getChance()
	{
		return 0.4;
	}

	function onBeforeDamageReceived( _attacker, _skill, _hitInfo, _properties )
	{
		local bodyitem = this.getContainer().getActor().getBodyItem();
		local headitem = this.getContainer().getActor().getHeadItem();

		if (bodyitem != null || headitem != null)
		{
			return;
		}

		if (_attacker != null && _attacker.getID() == this.getContainer().getActor().getID() || _skill == null || !_skill.isAttack() || !_skill.isUsingHitchance())
		{
			return;
		}

		local chance = this.getChance();
		_properties.DamageReceivedRegularMult *= chance;
	}

});

