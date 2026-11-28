this.perk_nggh_basilisk_paralysing_poison <- ::inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.NggH_Basilisk_ParalysingPoison);
		this.m.SoundOnUse = ::Legends.S.setSounds("sounds/enemies/dlc2/giant_spider_poison", 2);
	}

	function onTargetHit( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		if (_skill == null || !_skill.isAttack() || ::Legends.S.isEntityNullOrDead(_targetEntity))
			return;

		if (_targetEntity.getCurrentProperties().IsImmuneToPoison || _damageInflictedHitpoints <= ::Const.Combat.PoisonEffectMinDamage || _targetEntity.getHitpoints() <= 0)
			return;

		if (!_targetEntity.isHiddenToPlayer())
		{
			if (this.m.SoundOnUse.len() != 0)
				::Sound.play(this.m.SoundOnUse[::Math.rand(0, this.m.SoundOnUse.len() - 1)], ::Const.Sound.Volume.RacialEffect * 1.5, _targetEntity.getPos());

			::Tactical.EventLog.log(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.perk_nggh_basilisk_paralysing_poison.Log, ::Const.UI.getColorizedEntityName(_targetEntity)));
		}

		this.spawnIcon("status_effect_54", _targetEntity.getTile());
		local poison = ::Legends.Effects.get(_targetEntity, ::Legends.Effect.NggHBasiliskPoison);

		if (poison == null)
			::Legends.Effects.grant(_targetEntity, ::Legends.Effect.NggHBasiliskPoison);
		else
			poison.resetTime();
	}

});
