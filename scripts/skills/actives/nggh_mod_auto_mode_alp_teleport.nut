this.nggh_mod_auto_mode_alp_teleport <- ::inherit("scripts/skills/nggh_mod_toggle_mode_skill", {
	m = {},
	function create()
	{
		this.nggh_mod_toggle_mode_skill.create();
		this.m.ID = "actives.auto_mode_alp_teleport";
		this.m.Name = ::Nggh_MagicConcept.Strings.nggh_mod_auto_mode_alp_teleport.Name;
		this.m.FlagName = "auto_teleport";
		this.m.Description = ::Nggh_MagicConcept.Strings.nggh_mod_auto_mode_alp_teleport.Description;
		this.m.Icon = "skills/nggh_active_auto_teleport_on.png";
		this.m.IconDisabled = "skills/nggh_active_auto_teleport_off.png";
	}
	

});

