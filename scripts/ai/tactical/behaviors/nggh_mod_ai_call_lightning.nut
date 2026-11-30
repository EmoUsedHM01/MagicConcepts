this.nggh_mod_ai_call_lightning <- ::inherit("scripts/ai/tactical/behavior", {
	m = {
		PossibleSkills = [
			"actives.nggh_mod_call_lightning"
		],
		Skill = null
	},
	function create()
	{
		this.m.ID = ::Const.AI.Behavior.ID.NgghCallLightning;
		this.m.Order = ::Const.AI.Behavior.Order.NgghCallLightning;
		this.behavior.create();
	}

	function onEvaluate( _entity )
	{
		this.m.Skill = null;
		local score = this.getProperties().BehaviorMult[this.m.ID];

		if (_entity.getActionPoints() < ::Const.Movement.AutoEndTurnBelowAP || _entity.getMoraleState() == ::Const.MoraleState.Fleeing || !this.getAgent().hasVisibleOpponent())
			return ::Const.AI.Behavior.Score.Zero;

		this.m.Skill = this.selectSkill(this.m.PossibleSkills);

		if (this.m.Skill == null)
			return ::Const.AI.Behavior.Score.Zero;

		local targets = ::Tactical.Entities.getHostileActors(_entity.getFaction(), _entity.getTile(), this.m.Skill.getMaxRange());

		if (targets.len() < 2)
			return ::Const.AI.Behavior.Score.Zero;

		// each foe in range has a small chance to be struck, but the strike ignores armor
		local value = 0.0;

		foreach (t in targets)
			value += this.queryTargetValue(_entity, t, this.m.Skill);

		return ::Const.AI.Behavior.Score.Attack * value * 0.35 * score * this.getFatigueScoreMult(this.m.Skill);
	}

	function onExecute( _entity )
	{
		this.m.Skill.use(_entity.getTile());

		if (_entity.isAlive() && !_entity.isHiddenToPlayer())
		{
			this.getAgent().declareAction();
			this.getAgent().declareEvaluationDelay(this.m.Skill.getDelay() + 500);
		}

		this.m.Skill = null;
		return true;
	}

});
