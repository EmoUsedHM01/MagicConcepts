// same tile picking as miasma: the target tile and its neighbours burn
this.nggh_mod_ai_hellfire <- ::inherit("scripts/ai/tactical/behaviors/ai_miasma", {
	m = {
		PossibleSkills = [
			"actives.nggh_mod_alp_hellfire"
		]
	},
	function create()
	{
		this.ai_miasma.create();
		this.m.ID = ::Const.AI.Behavior.ID.NgghHellfire;
		this.m.Order = ::Const.AI.Behavior.Order.NgghHellfire;
	}

});
