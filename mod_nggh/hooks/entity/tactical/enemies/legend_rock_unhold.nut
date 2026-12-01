::Nggh_MagicConcept.HooksMod.hook("scripts/entity/tactical/enemies/legend_rock_unhold", function (q) 
{
	/*
	local assignRandomEquipment = obj.assignRandomEquipment;
	obj.assignRandomEquipment = function()
	{
		this.getItems().equip(::new("scripts/items/weapons/nggh_mod_picked_up_rock"));
		assignRandomEquipment();
	}
	*/

	q.makeMiniboss <- function()
	{
		if (!actor.makeMiniboss())
			return false;

		m.Items.equip(::new("scripts/items/legend_armor/barbarians/nggh_mod_unhold_armor_heavy"));
		m.Items.equip(::new("scripts/items/legend_helmets/barbarians/nggh_mod_unhold_helmet_heavy"));
		return true;
	}
});
