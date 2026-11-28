this.nggh_mod_goblin_rider <- ::inherit("scripts/skills/nggh_mod_rider_skill", {
	m = {},
	function create()
	{
		this.nggh_mod_rider_skill.create();
		this.m.ID = "special.goblin_rider";
		this.m.Name = ::Nggh_MagicConcept.Strings.nggh_mod_goblin_rider.Name;
		this.m.Description = ::Nggh_MagicConcept.Strings.nggh_mod_goblin_rider.Description;
		this.m.Icon = "ui/perks/legend_horse_impulsion.png";
		this.m.IconMini = "impulse_perk_mini";
	}

	function getDescription()
	{
		if (this.getManager() == null)
		{
			return this.m.Description;
		}
		
		return ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_goblin_rider.Text, this.getManager().getMount().getName());
	}

});

