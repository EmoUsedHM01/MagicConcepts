this.perk_nggh_bdsm_mask_on <- ::inherit("scripts/skills/skill", {
	m = {
		Mult = 3,
		Bonus = 0,
		AffectedSkills = [
			"actives.disarm",
			"actives.legend_ninetails_disarm",
			"actives.legend_flaggelate",
			"actives.whip"
		],
	},
	function create()
	{
		this.m.ID = "perk.bdsm_mask_on";
		this.m.Name = ::Const.Strings.PerkName.NggH_BDSM_MaskOn;
		this.m.Description = ::Const.Strings.PerkDescription.NggH_BDSM_MaskOn;
		this.m.Icon = "ui/perks/nggh_perk_bdsm_mask_on.png";
		this.m.IconMini = "perk_bdsm_mask_on_mini";
		this.m.Type = ::Const.SkillType.Perk | ::Const.SkillType.StatusEffect;
		this.m.Order = ::Const.SkillOrder.Perk;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = false;
	}

	function getDescription()
	{
		return ::Nggh_MagicConcept.Strings.perk_nggh_bdsm_mask_on.Text;
	}

	function getTooltip()
	{
		local tooltip = this.skill.getTooltip();

		if (this.m.Bonus > 0)
		{
			tooltip.extend([
				{
					id = 6,
					type = "text",
					icon = "ui/icons/bravery.png",
					text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.perk_nggh_bdsm_mask_on.Tooltip1, ::Const.UI.Color.PositiveValue, (this.m.Bonus * this.m.Mult))
				},
				{
					id = 6,
					type = "text",
					icon = "ui/icons/special.png",
					text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.perk_nggh_bdsm_mask_on.Tooltip2, ::Const.UI.Color.NegativeValue, ::Const.UI.Color.NegativeValue, ::Const.UI.Color.PositiveValue, this.m.Bonus)
				},
			]);
		}
		else
		{
			tooltip.extend([
				{
					id = 6,
					type = "text",
					icon = "ui/icons/bravery.png",
					text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.perk_nggh_bdsm_mask_on.Tooltip3, ::Const.UI.Color.NegativeValue, (this.m.Bonus * this.m.Mult))
				},
				{
					id = 6,
					type = "text",
					icon = "ui/icons/special.png",
					text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.perk_nggh_bdsm_mask_on.Tooltip4, ::Const.UI.Color.NegativeValue, ::Const.UI.Color.NegativeValue, ::Const.UI.Color.NegativeValue, this.m.Bonus)
				},
			]);
		}

		return tooltip;
	}

	function isHidden()
	{
		return this.getBonus() == 0;
	}

	function getBonus()
	{
		return this.m.Bonus;
	}

	function updateBonus()
	{
		local h = this.getContainer().getActor().getHeadItem();

		if (h == null || h.getVision() > -1)
		{
			this.m.Bonus = 0;
			return;
		}

		local count = 0;

		foreach (row in ::Const.Perks.Hexe_BDSM_Tree.Tree)
		{
			foreach (_def in row)
			{
				if (this.getContainer().hasSkill(::Const.Perks.PerkDefObjects[_def].ID))
					++count;
			}
		}

		this.m.Bonus = count;
	}

	function onAdded()
	{
		if ("State" in ::World && ::World.State.isInCharacterScreen()) 
		{
			this.getContainer().update();
			::World.State.m.CharacterScreen.loadBrothersList();
		}
	}

	function onUpdate( _properties )
	{
		this.updateBonus();
 	}

 	function onAfterUpdate( _properties )
 	{
 		if (this.m.Bonus == 0)
 			return;

 		_properties.BraveryMult += this.m.Bonus * this.m.Mult * 0.01;

 		foreach (id in this.m.AffectedSkills)
 		{
 			local skill = this.getContainer().getSkillByID(id);

 			if (skill != null)
 				skill.m.FatigueCost = ::Math.max(1, skill.m.FatigueCost - this.m.Bonus);
 		}
 	}

});

