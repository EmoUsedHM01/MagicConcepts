
::Const.AI.Behavior.ID.NgghGhostPossess <- ::Const.AI.Behavior.ID.COUNT;
::Const.AI.Behavior.ID.COUNT = ::Const.AI.Behavior.ID.COUNT + 1;
::Const.AI.Behavior.Name.push("NgghGhostPossess");
::Const.AI.Behavior.Order.NgghGhostPossess <- 39;
::Const.AI.Behavior.Score.NgghGhostPossess <- 200;
::Const.AI.Behavior.NgghGhostPossessNoTurnTarget <- 1.1;
::Const.AI.Behavior.NgghGhostPossessRangedTarget <- 0.33;
::Const.AI.Behavior.NgghGhostPossessSpearwallMult <- 2.0;
::Const.AI.Behavior.NgghGhostPossessShieldwallMult <- 1.5;
::Const.AI.Behavior.NgghGhostPossessRiposteMult <- 1.5;
::Const.AI.Behavior.NgghGhostPossessMeleeBonus <- 1.25;
::Const.AI.Behavior.NgghGhostPossessZoCMult <- 1.2;
::Const.AI.Behavior.NgghGhostPossessInMeleeWithMe <- 2.0;
::Const.AI.Behavior.NgghGhostPossessCanReachMe <- 1.5;

foreach (i, name in ["NgghGhostPhase", "NgghHellfire", "NgghCallLightning", "NgghKrakenSqueeze", "NgghMountedCharge"])
{
	::Const.AI.Behavior.ID[name] <- ::Const.AI.Behavior.ID.COUNT;
	::Const.AI.Behavior.ID.COUNT = ::Const.AI.Behavior.ID.COUNT + 1;
	::Const.AI.Behavior.Name.push(name);
	::Const.AI.Behavior.Order[name] <- 40 + i;
}
::Const.AI.Behavior.Score.NgghMountedCharge <- 400;

// skill ID -> behavior, added to any non-player agent whose actor has the skill
::Nggh_MagicConcept.AI <- {
	SkillBehaviors = [
		["actives.ghost_phase", "NgghGhostPhase", "scripts/ai/tactical/behaviors/nggh_mod_ai_ghost_phase"],
		["actives.nggh_mod_alp_hellfire", "NgghHellfire", "scripts/ai/tactical/behaviors/nggh_mod_ai_hellfire"],
		["actives.nggh_mod_call_lightning", "NgghCallLightning", "scripts/ai/tactical/behaviors/nggh_mod_ai_call_lightning"],
		["actives.mod_kraken_command_squeeze", "NgghKrakenSqueeze", "scripts/ai/tactical/behaviors/nggh_mod_ai_kraken_squeeze"],
		["actives.nggh_mounted_charge", "NgghMountedCharge", "scripts/ai/tactical/behaviors/nggh_mod_ai_mounted_charge"],
	],

	function addSkillBehaviors( _agent )
	{
		local skills = _agent.getActor().getSkills(), added = false;

		foreach (b in this.SkillBehaviors)
		{
			if (!skills.hasSkill(b[0]) || _agent.findBehavior(::Const.AI.Behavior.ID[b[1]]) != null)
				continue;

			_agent.addBehavior(::new(b[2]));
			added = true;
		}

		if (added)
			_agent.finalizeBehaviors();
	}
};
