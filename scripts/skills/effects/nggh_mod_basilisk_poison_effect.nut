this.nggh_mod_basilisk_poison_effect <- ::inherit("scripts/skills/skill", {
	m = {
		TurnsLeft = 3,
		TurnsApplied = 0,
		Damage = 10,
		LastRoundApplied = 0,
		Actor = null
	},

	function create()
	{
		::Legends.Effects.onCreate(this, ::Legends.Effect.NggHBasiliskPoison);
		this.m.Description = ::Nggh_MagicConcept.Strings.nggh_mod_basilisk_poison_effect.Description;
		this.m.KilledString = ::Nggh_MagicConcept.Strings.nggh_mod_basilisk_poison_effect.KilledString;
		this.m.SoundOnUse = ::Legends.S.setSounds("sounds/enemies/dlc2/giant_spider_poison", 2);
		this.m.Type = ::Const.SkillType.StatusEffect | ::Const.SkillType.DamageOverTime;
		this.m.IsStacking = true;
		this.m.IsRemovedAfterBattle = true;
	}

	function getTooltip()
	{
		local tooltip = this.skill.getTooltip();
		local param = [
			["_damage", this.getDamage()],
			["_stage", this.getStage().Name],
			["_turnsLeft", this.m.TurnsLeft]
		];
		tooltip.extend([
			{
				id = 10,
				type = "text",
				icon = "ui/icons/damage_received.png",
				text = ::Nggh_MagicConcept.Strings.nggh_mod_basilisk_poison_effect.Tooltip1,
				param = param
			},
			{
				id = 11,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.Strings.nggh_mod_basilisk_poison_effect.Tooltip2,
				param = param
			},
			{
				id = 12,
				type = "text",
				icon = "ui/icons/action_points.png",
				text = ::Nggh_MagicConcept.Strings.nggh_mod_basilisk_poison_effect.Tooltip3,
				param = param
			}
		]);
		return tooltip;
	}

	function getDamage()
	{
		return this.m.Damage;
	}

	function setDamage( _d )
	{
		this.m.Damage = _d;
	}

	function setActor( _a )
	{
		this.m.Actor = ::WeakTableRef(_a);
	}

	function getDuration()
	{
		local turns = ::Math.max(1, 3 + this.getContainer().getActor().getCurrentProperties().NegativeStatusEffectDuration);

		if (this.getContainer().hasTrait(::Legends.Trait.Ailing))
			++turns;

		return turns;
	}

	function resetTime()
	{
		this.m.TurnsLeft = this.getDuration();
	}

	function getStage()
	{
		local s = ::Nggh_MagicConcept.Strings.nggh_mod_basilisk_poison_effect;
		local stages = [
			{ Name = s.Stage1, Effect = ::Legends.Effect.LegendBaffled, IsImmune = @(_p) _p.IsImmuneToDaze },
			{ Name = s.Stage2, Effect = ::Legends.Effect.Dazed, IsImmune = @(_p) _p.IsImmuneToDaze },
			{ Name = s.Stage3, Effect = ::Legends.Effect.Stunned, IsImmune = @(_p) _p.IsImmuneToStun }
		];
		local stage = this.m.TurnsApplied;

		if (this.getContainer().hasTrait(::Legends.Trait.Ailing))
			++stage;

		if (this.getContainer().hasPerk(::Legends.Perk.HoldOut))
			stage = 0;

		return stages[::Math.min(stage, stages.len() - 1)];
	}

	function applyDamage()
	{
		if (this.m.LastRoundApplied == ::Time.getRound())
			return;

		local actor = this.getContainer().getActor();
		this.m.LastRoundApplied = ::Time.getRound();
		this.spawnIcon("status_effect_54", actor.getTile());

		if (actor.getCurrentProperties().IsImmuneToPoison)
			return;

		if (this.m.SoundOnUse.len() != 0)
			::Sound.play(this.m.SoundOnUse[::Math.rand(0, this.m.SoundOnUse.len() - 1)], ::Const.Sound.Volume.RacialEffect * 1.0, actor.getPos());

		local hitInfo = clone ::Const.Tactical.HitInfo;
		hitInfo.DamageRegular = this.getDamage();
		hitInfo.DamageDirect = 1.0;
		hitInfo.BodyPart = ::Const.BodyPart.Body;
		hitInfo.BodyDamageMult = 1.0;
		hitInfo.FatalityChanceMult = 0.0;
		actor.onDamageReceived(this.getEffectOwner(), this, hitInfo);
	}

	function onAdded()
	{
		this.m.TurnsLeft = this.getDuration();
	}

	function onTurnStart()
	{
		local actor = this.getContainer().getActor();
		local stage = this.getStage();

		if (actor.getCurrentProperties().IsImmuneToPoison || stage.IsImmune(actor.getCurrentProperties()))
			return;

		::Legends.Effects.grant(this.getContainer(), stage.Effect);

		if (!actor.isHiddenToPlayer())
			::Tactical.EventLog.log(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_basilisk_poison_effect.Log, ::Const.UI.getColorizedEntityName(actor), stage.Name.tolower()));
	}

	function onTurnEnd()
	{
		this.applyDamage();
		++this.m.TurnsApplied;

		if (--this.m.TurnsLeft <= 0)
			this.removeSelf();
	}

	function onWaitTurn()
	{
		this.applyDamage();
	}

	function getActorHoverTooltip( _activeEntity, _stacks = 1 )
	{
		return "[color=%negative%]" + this.getDamage() * _stacks + "[/color] " + ::Legends.Text.inlineIcons("damage_received") + ::Nggh_MagicConcept.Strings.nggh_mod_basilisk_poison_effect.Hover;
	}

});
