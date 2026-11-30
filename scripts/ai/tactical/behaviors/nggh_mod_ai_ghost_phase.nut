this.nggh_mod_ai_ghost_phase <- ::inherit("scripts/ai/tactical/behavior", {
	m = {
		TargetTile = null,
		PossibleSkills = [
			"actives.ghost_phase"
		],
		Skill = null
	},
	function create()
	{
		this.m.ID = ::Const.AI.Behavior.ID.NgghGhostPhase;
		this.m.Order = ::Const.AI.Behavior.Order.NgghGhostPhase;
		this.behavior.create();
	}

	function onEvaluate( _entity )
	{
		this.m.TargetTile = null;
		this.m.Skill = null;
		local score = this.getProperties().BehaviorMult[this.m.ID];

		if (_entity.getActionPoints() < ::Const.Movement.AutoEndTurnBelowAP || _entity.getMoraleState() == ::Const.MoraleState.Fleeing || !this.getAgent().hasVisibleOpponent())
			return ::Const.AI.Behavior.Score.Zero;

		this.m.Skill = this.selectSkill(this.m.PossibleSkills);

		if (this.m.Skill == null)
			return ::Const.AI.Behavior.Score.Zero;

		score = score * this.getFatigueScoreMult(this.m.Skill);
		local myTile = _entity.getTile(), myPos = _entity.getPos();
		local frontier = [myTile], seen = {}, bestValue = 0.0;
		seen[myTile.ID] <- true;

		for (local d = 1; d <= this.m.Skill.getMaxRange(); ++d)
		{
			local next = [];

			foreach (t in frontier)
			{
				for (local i = 0; i < 6; ++i)
				{
					if (!t.hasNextTile(i) || (t.getNextTile(i).ID in seen))
						continue;

					local tile = t.getNextTile(i);
					seen[tile.ID] <- true;
					next.push(tile);

					if (d < this.m.Skill.getMinRange() || !this.m.Skill.isInRange(tile, myTile) || !this.m.Skill.onVerifyTarget(myTile, tile))
						continue;

					// same line as the skill's onUse
					local value = 0.0;
					local Dx = (tile.Pos.X - myPos.X) / d, Dy = (tile.Pos.Y - myPos.Y) / d;

					for (local j = 1; j < d; ++j)
					{
						local passed = ::Tactical.getTile(::Tactical.worldToTile(::createVec(myPos.X + Dx * j, myPos.Y + Dy * j)));

						if (passed == null || !passed.IsOccupiedByActor)
							continue;

						local e = passed.getEntity();

						if (_entity.isAlliedWith(e))
							value -= 1.0;
						else
							value += this.queryTargetValue(_entity, e, this.m.Skill);
					}

					if (value > bestValue)
					{
						bestValue = value;
						this.m.TargetTile = tile;
					}
				}
			}

			frontier = next;
		}

		if (this.m.TargetTile == null)
			return ::Const.AI.Behavior.Score.Zero;

		return ::Const.AI.Behavior.Score.Attack * bestValue * score;
	}

	function onExecute( _entity )
	{
		if (this.m.IsFirstExecuted)
		{
			this.getAgent().adjustCameraToTarget(this.m.TargetTile);
			this.m.IsFirstExecuted = false;
			return false;
		}

		if (this.m.TargetTile != null && this.m.TargetTile.IsEmpty)
		{
			this.m.Skill.use(this.m.TargetTile);

			if (_entity.isAlive() && !_entity.isHiddenToPlayer())
			{
				this.getAgent().declareAction();
				this.getAgent().declareEvaluationDelay(1500);
			}
		}

		this.m.TargetTile = null;
		this.m.Skill = null;
		return true;
	}

});
