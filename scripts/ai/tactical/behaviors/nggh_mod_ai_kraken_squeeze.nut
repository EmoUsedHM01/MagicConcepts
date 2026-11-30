this.nggh_mod_ai_kraken_squeeze <- ::inherit("scripts/ai/tactical/behavior", {
	m = {
		PossibleSkills = [
			"actives.mod_kraken_command_squeeze"
		],
		Skill = null
	},
	function create()
	{
		this.m.ID = ::Const.AI.Behavior.ID.NgghKrakenSqueeze;
		this.m.Order = ::Const.AI.Behavior.Order.NgghKrakenSqueeze;
		this.behavior.create();
	}

	function onEvaluate( _entity )
	{
		this.m.Skill = null;
		local score = this.getProperties().BehaviorMult[this.m.ID];

		if (_entity.getActionPoints() < ::Const.Movement.AutoEndTurnBelowAP || _entity.getMoraleState() == ::Const.MoraleState.Fleeing)
			return ::Const.AI.Behavior.Score.Zero;

		// only usable while our tentacles hold someone
		this.m.Skill = this.selectSkill(this.m.PossibleSkills);

		if (this.m.Skill == null)
			return ::Const.AI.Behavior.Score.Zero;

		local value = 0.0;

		foreach (a in ::Tactical.Entities.getAllInstancesAsArray())
		{
			local ensnare = a.getSkills().getSkillByID("effects.kraken_ensnare");

			if (ensnare != null && ensnare.m.ParentID == _entity.getID() && !_entity.isAlliedWith(a))
				value += this.queryTargetValue(_entity, a, this.m.Skill);
		}

		if (value <= 0.0)
			return ::Const.AI.Behavior.Score.Zero;

		return ::Const.AI.Behavior.Score.Attack * value * score * this.getFatigueScoreMult(this.m.Skill);
	}

	function onExecute( _entity )
	{
		this.m.Skill.use(_entity.getTile());

		if (_entity.isAlive() && !_entity.isHiddenToPlayer())
			this.getAgent().declareAction();

		this.m.Skill = null;
		return true;
	}

});
