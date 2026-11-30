// free to use, but only counts before moving, so it outscores engaging
this.nggh_mod_ai_mounted_charge <- ::inherit("scripts/ai/tactical/behavior", {
	m = {
		PossibleSkills = [
			"actives.nggh_mounted_charge"
		],
		Skill = null
	},
	function create()
	{
		this.m.ID = ::Const.AI.Behavior.ID.NgghMountedCharge;
		this.m.Order = ::Const.AI.Behavior.Order.NgghMountedCharge;
		this.behavior.create();
	}

	function onEvaluate( _entity )
	{
		this.m.Skill = null;
		local score = this.getProperties().BehaviorMult[this.m.ID];

		if (_entity.getActionPoints() < ::Const.Movement.AutoEndTurnBelowAP || _entity.getMoraleState() == ::Const.MoraleState.Fleeing || !this.getAgent().hasKnownOpponent())
			return ::Const.AI.Behavior.Score.Zero;

		this.m.Skill = this.selectSkill(this.m.PossibleSkills);

		if (this.m.Skill == null || this.m.Skill.isHidden())
			return ::Const.AI.Behavior.Score.Zero;

		local myTile = _entity.getTile(), reach = _entity.getActionPoints() / 2 + 1, inReach = false;

		foreach (o in this.getAgent().getKnownOpponents())
		{
			if (myTile.getDistanceTo(o.Actor.getTile()) <= reach)
			{
				inReach = true;
				break;
			}
		}

		if (!inReach)
			return ::Const.AI.Behavior.Score.Zero;

		return ::Const.AI.Behavior.Score.NgghMountedCharge * score * this.getFatigueScoreMult(this.m.Skill);
	}

	function onExecute( _entity )
	{
		this.m.Skill.use(_entity.getTile());
		this.m.Skill = null;
		return true;
	}

});
