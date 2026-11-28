this.nggh_mod_bone_plating_effect <- ::inherit("scripts/skills/skill", {
	m = {
		Count = 1
	},
	function setCount( _c )
	{
		this.m.Count = _c;
	}

	function create()
	{
		this.m.ID = "effects.bone_plating";
		this.m.Name = ::Nggh_MagicConcept.Strings.nggh_mod_bone_plating_effect.Name;
		this.m.Icon = "skills/legend_bone_plating_effect.png";
		this.m.IconMini = "legend_bone_plating_effect_mini";
		this.m.Overlay = "legend_bone_plating_effect";
		this.m.SoundOnHitArmor = [
			"sounds/enemies/skeleton_hurt_01.wav",
			"sounds/enemies/skeleton_hurt_02.wav",
			"sounds/enemies/skeleton_hurt_03.wav",
			"sounds/enemies/skeleton_hurt_04.wav",
			"sounds/enemies/skeleton_hurt_06.wav"
		];
		this.m.Order = ::Const.SkillOrder.Last;
		this.m.Type = ::Const.SkillType.StatusEffect;
		this.m.IsRemovedAfterBattle = true;
		this.m.IsActive = false;
	}

	function getDescription()
	{
		return ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_bone_plating_effect.Text3, (this.m.Count == 1 ? ::Nggh_MagicConcept.Strings.nggh_mod_bone_plating_effect.Text1 : ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_bone_plating_effect.Text2, this.m.Count)));
	}

	function onBeforeDamageReceived(_attacker, _skill, _hitInfo, _properties)
	{
		if (_hitInfo.BodyPart != ::Const.BodyPart.Body || _hitInfo.DamageDirect >= 1.0)
			return;

		_properties.DamageReceivedTotalMult = 0.0;
		::Tactical.EventLog.logEx(::Nggh_MagicConcept.Strings.nggh_mod_bone_plating_effect.Log);
		::Sound.play(::MSU.Array.rand(this.m.SoundOnHitArmor), ::Const.Sound.Volume.Skill * this.m.SoundVolume, this.getContainer().getActor().getPos());
		this.spawnIcon(this.m.Overlay, this.getContainer().getActor().getTile());
		
		if (--this.m.Count <= 0)
			this.removeSelf();
	}

});