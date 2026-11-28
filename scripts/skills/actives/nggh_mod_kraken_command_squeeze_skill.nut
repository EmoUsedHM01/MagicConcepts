this.nggh_mod_kraken_command_squeeze_skill <- ::inherit("scripts/skills/skill", {
	m = {
		DamageMult = 1.0,
	},
	function create()
	{
		this.m.ID = "actives.mod_kraken_command_squeeze";
		this.m.Name = ::Nggh_MagicConcept.Strings.nggh_mod_kraken_command_squeeze_skill.Name;
		this.m.Description = ::Nggh_MagicConcept.Strings.nggh_mod_kraken_command_squeeze_skill.Description;
		this.m.Icon = "skills/active_147.png";
		this.m.IconDisabled = "skills/nggh_active_147_sw.png";
		this.m.Overlay = "active_147";
		this.m.SoundOnUse = [
			"sounds/enemies/dlc2/krake_choke_01.wav",
			"sounds/enemies/dlc2/krake_choke_02.wav",
			"sounds/enemies/dlc2/krake_choke_03.wav",
			"sounds/enemies/dlc2/krake_choke_04.wav",
			"sounds/enemies/dlc2/krake_choke_05.wav"
		];
		this.m.SoundVolume = 0.75;
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.OffensiveTargeted + 1;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = false;
		this.m.IsStacking = false;
		this.m.IsAttack = true;
		this.m.IsIgnoredAsAOO = true;
		this.m.InjuriesOnBody = ::Const.Injury.BluntBody;
		this.m.InjuriesOnHead = ::Const.Injury.BluntHead;
		this.m.ActionPointCost = 5;
		this.m.FatigueCost = 50;
		this.m.MinRange = 0;
		this.m.MaxRange = 0;
		this.m.MaxLevelDifference = 4;
	}

	function getTooltip()
	{
		local ret = this.getDefaultUtilityTooltip();
		local damage_regular_min = ::Math.floor(35 * this.m.DamageMult);
		local damage_regular_max = ::Math.floor(55 * this.m.DamageMult);
		local damage_direct_min = ::Math.floor(damage_regular_min * 0.3);
		local damage_direct_max = ::Math.floor(damage_regular_max * 0.3);
		local damage_armor_min = ::Math.floor(damage_regular_min * 1.25);
		local damage_armor_max = ::Math.floor(damage_regular_max * 1.25);

		ret.extend([
			{
				id = 4,
				type = "text",
				icon = "ui/icons/regular_damage.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_kraken_command_squeeze_skill.Tooltip1, ::Const.UI.Color.DamageValue, damage_regular_min, ::Const.UI.Color.DamageValue, damage_regular_max, ::Const.UI.Color.DamageValue, ::Const.UI.Color.DamageValue, damage_direct_max)
			},
			{
				id = 5,
				type = "text",
				icon = "ui/icons/armor_damage.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_kraken_command_squeeze_skill.Tooltip2, ::Const.UI.Color.DamageValue, damage_armor_min, ::Const.UI.Color.DamageValue, damage_armor_max)
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.Strings.nggh_mod_kraken_command_squeeze_skill.Tooltip3
			}
		]);
		return ret;
	}

	function onAfterUpdate( _properties )
	{
		this.m.DamageMult = _properties.IsSpecializedInNets ? 1.35 : 1.0;
	}

	function onVerifyTarget( _originTile, _targetTile )
	{
		return true;
	}

	function isUsable()
	{
		if (!this.skill.isUsable())
		{
			return false;
		}

		foreach ( a in ::Tactical.Entities.getAllInstancesAsArray() ) 
		{
			local skill = a.getSkills().getSkillByID("effects.kraken_ensnare");

		    if (skill == null)
		    {
		    	continue;
		    }

		    if (skill.m.ParentID != null && this.getContainer().getActor().getID() == skill.m.ParentID)
			{
				return true;
			}
		}

		return false;
	}

	function onUse( _user, _targetTile )
	{
		foreach ( a in ::Tactical.Entities.getAllInstancesAsArray() ) 
		{
			local skill = a.getSkills().getSkillByID("effects.kraken_ensnare");

		    if (skill == null)
		    {
		    	continue;
		    }

		    if (skill.m.ParentID != null && this.getContainer().getActor().getID() == skill.m.ParentID)
			{
				skill.applyDamage(true);
			}
		}
		
		return true;
	}

});

