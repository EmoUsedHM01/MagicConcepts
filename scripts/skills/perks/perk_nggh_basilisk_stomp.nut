this.perk_nggh_basilisk_stomp <- ::inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.NggH_Basilisk_Stomp);
	}

	function onAdded()
	{
		if (!this.getContainer().hasSkill("actives.nggh_basilisk_stomp"))
			this.getContainer().add(::new("scripts/skills/actives/nggh_mod_basilisk_stomp_skill"));
	}

	function onRemoved()
	{
		this.getContainer().removeByID("actives.nggh_basilisk_stomp");
	}

});
