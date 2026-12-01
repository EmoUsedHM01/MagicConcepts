// the named versions now roll above the regular crafted ones
::Nggh_MagicConcept.HooksMod.hook("scripts/items/legend_armor/named/legend_lindwurm_scale_armor", function ( q )
{
	q.m.Potential = {
		Condition = { min = 66, max = 78 },
		StaminaModifier = { min = 6, max = 4 }
	};
});

::Nggh_MagicConcept.HooksMod.hook("scripts/items/legend_armor/legendary/legend_armor_mountain_named", function ( q )
{
	q.m.Potential = {
		Condition = { min = 265, max = 300 },
		StaminaModifier = { min = 32, max = 28 }
	};
});

::Nggh_MagicConcept.HooksMod.hook("scripts/items/legend_armor/legendary/legend_skin_armor", function ( q )
{
	q.m.Potential = {
		Condition = { min = 140, max = 160 },
		StaminaModifier = { min = 14, max = 11 }
	};
});

::Nggh_MagicConcept.HooksMod.hook("scripts/items/legend_helmets/named/legend_named_lindwurm_helmet", function ( q )
{
	q.m.Potential = {
		Condition = { min = 120, max = 140 },
		StaminaModifier = { min = 5, max = 3 },
		Vision = { min = 0, max = 0 }
	};
});

::Nggh_MagicConcept.HooksMod.hook("scripts/crafting/blueprints/legend_lindwurm_helmet_blueprint", function ( q )
{
	q.create = @(__original) function()
	{
		__original();
		m.PreviewCraftable.m.Name = "Lindwurm Helmet";
	}
});
