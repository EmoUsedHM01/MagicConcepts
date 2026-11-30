// champion beasts drop an essence and dropping it on one of that beast's items makes the item named, or rerolls it when it is named already
// From: ids of the regular items, Script/ID: the named item it becomes (an entry with no From only rerolls)
local alpTrophy = { From = ["accessory.alp_trophy"], Script = "accessory/named/nggh_mod_named_alp_trophy_item", ID = "accessory.named_alp_trophy" };
local basiliskTrophy = { From = ["accessory.legend_basilisk_trophy"], Script = "accessory/named/nggh_mod_named_basilisk_trophy_item", ID = "accessory.named_basilisk_trophy" };
local basiliskCloak = { From = ["legend_armor.body.legend_basilisk_cloak"], Script = "legend_armor/armor_upgrades/nggh_mod_named_basilisk_cloak_legend_upgrade", ID = "legend_named_armor_upgrade.legend_basilisk_cloak" };
local hyenaFur = { From = ["legend_armor.body.legend_hyena_fur_cloak"], Script = "legend_armor/armor_upgrades/nggh_mod_named_hyena_fur_legend_upgrade", ID = "legend_named_armor_upgrade.hyena_fur" };
local unholdFur = { From = ["legend_armor.body.legend_unhold_fur_cloak"], Script = "legend_armor/armor_upgrades/nggh_mod_named_unhold_fur_legend_upgrade", ID = "legend_named_armor_upgrade.unhold_fur" };
local lindwurmShield = { From = ["shield.craftable_lindwurm"], Script = "shields/named/named_lindwurm_shield", ID = "shield.named_lindwurm" };

::Nggh_MagicConcept.Essence <- {
	Types = {
		alps = [alpTrophy],
		alps_demon = [
			{ From = ["accessory.legend_demonalp_trophy"], Script = "accessory/named/nggh_mod_named_demonalp_trophy_item", ID = "accessory.nggh_named_demonalp_trophy" },
			{ From = ["armor.head.legend_helmet_demon_alp_helmet"], Script = "legend_helmets/named/nggh_mod_named_demon_alp_helmet", ID = "armor.head.nggh_named_demon_alp_helmet" }
		],
		basilisks = [basiliskTrophy, basiliskCloak],
		basilisks_sentry = [basiliskTrophy, basiliskCloak],
		direwolves = [{ From = ["legend_armor.body.legend_direwolf_pelt_cloak"], Script = "legend_armor/armor_upgrades/nggh_mod_named_direwolf_pelt_legend_upgrade", ID = "legend_named_armor_upgrade.direwolf_pelt" }],
		direwolves_white = [{ From = ["legend_armor.body.legend_armor_white_wolf_pelt_cloak"], Script = "legend_armor/armor_upgrades/nggh_mod_named_white_wolf_pelt_legend_upgrade", ID = "legend_named_armor_upgrade.legend_white_wolf_pelt" }],
		ghouls = [{ From = ["accessory.ghoul_trophy"], Script = "accessory/named/nggh_mod_named_ghoul_trophy_item", ID = "accessory.named_ghoul_trophy" }],
		ghouls_skin = [{ From = ["armor.head.legend_helmet_nach_helm"], Script = "legend_helmets/named/nggh_mod_named_nach_helm", ID = "armor.head.nggh_named_nach_helm" }],
		hyenas = [hyenaFur],
		hyenas_raging = [hyenaFur],
		kraken = [
			{ From = ["legend_armor_upgrade.body.legend_horn_plate"], Script = "legend_armor/armor_upgrades/nggh_mod_named_horn_plate_legend_upgrade", ID = "legend_named_armor_upgrade.horn_plate" },
			{ From = ["legend_armor_upgrade.body.legend_armor_pauldrons_kraken"], Script = "legend_armor/armor_upgrades/nggh_mod_named_kraken_pauldrons_legend_upgrade", ID = "legend_named_armor_upgrade.nggh_kraken_pauldrons" },
			{ From = ["shield.craftable_kraken"], Script = "shields/special/legend_craftable_kraken_shield", ID = "shield.legend_craftable_kraken" }
		],
		lindwurms = [{ From = ["legend_armor.body.lindwurm_scales"], Script = "legend_armor/armor_upgrades/nggh_mod_named_lindwurm_scales_legend_upgrade", ID = "legend_named_armor_upgrade.lindwurm_scales" }, lindwurmShield],
		lindwurms_stoll = [{ From = ["legend_armor.body.legend_stollwurm_scales"], Script = "legend_armor/armor_upgrades/nggh_mod_named_stollwurm_scales_legend_upgrade", ID = "legend_armor_upgrade.legend_stollwurm_scales" }, lindwurmShield],
		schrats = [{ From = ["shield.craftable_schrat", "shield.legend_craftable_schrat"], Script = "shields/named/mod_nggh_named_schrat_shield", ID = "shield.named_schrat" }],
		schrats_greenwood = [{ From = [], Script = "shields/special/legend_craftable_greenwood_schrat_shield", ID = "shield.legend_craftable_greenwood_schrat" }],
		serpents = [{ From = ["legend_armor.body.serpent_skin"], Script = "legend_armor/armor_upgrades/nggh_mod_named_serpent_skin_legend_upgrade", ID = "legend_named_armor_upgrade.serpent_skin" }],
		spiders = [{ From = ["legend_armor_upgrade.body.legend_light_padding_replacement"], Script = "legend_armor/armor_upgrades/nggh_mod_named_light_padding_replacement_legend_upgrade", ID = "legend_named_armor_upgrade.light_padding_replacement" }],
		spiders_redback = [{ From = ["weapon.legend_redback_dagger"], Script = "weapons/named/nggh_mod_named_redback_dagger", ID = "weapon.nggh_named_redback_dagger" }],
		unholds = [unholdFur],
		unholds_rock = [
			unholdFur,
			{ From = ["armor.head.legend_helmet_mountain_helmet"], Script = "legend_helmets/named/nggh_mod_named_mountain_helmet", ID = "armor.head.nggh_named_mountain_helmet" }
		]
	},

	// the essence a champion of this kind drops, null if it drops none
	function getTypeForChampion( _actor )
	{
		local ET = ::Const.EntityType;
		switch (_actor.getType())
		{
		case ET.Alp: return "alps";
		case ET.LegendDemonAlp: return "alps_demon";
		case ET.LegendBasiliskDrone: return "basilisks";
		case ET.LegendBasiliskSentry: return "basilisks_sentry";
		case ET.Direwolf: return "direwolves";
		case ET.LegendWhiteDirewolf: return "direwolves_white";
		case ET.Ghoul: return "ghouls";
		case ET.LegendSkinGhoul: return "ghouls_skin";
		case ET.Hyena: return ::isKindOf(_actor, "legend_enraged_hyena") ? "hyenas_raging" : "hyenas";
		case ET.Kraken: return "kraken";
		case ET.Lindwurm: return "lindwurms";
		case ET.LegendStollwurm: return "lindwurms_stoll";
		case ET.Schrat: return "schrats";
		case ET.LegendGreenwoodSchrat: return "schrats_greenwood";
		case ET.Serpent: return "serpents";
		case ET.Spider: return "spiders";
		case ET.LegendRedbackSpider: return "spiders_redback";
		case ET.UnholdFrost:
		case ET.BarbarianUnholdFrost: return "unholds";
		case ET.LegendRockUnhold: return "unholds_rock";
		}
		return null;
	}

	function getRule( _type, _item )
	{
		if (_item == null || !(_type in this.Types))
			return null;

		local id = _item.getID();
		foreach (rule in this.Types[_type])
		{
			if (rule.ID == id)
				return { Rule = rule, IsReroll = true };

			if (rule.From.find(id) != null)
				return { Rule = rule, IsReroll = false };
		}

		return null;
	}

	// the item itself, or one of the layers of a Legends armor or helmet
	function findTarget( _type, _item )
	{
		local found = this.getRule(_type, _item);
		if (found != null)
		{
			found.Item <- _item;
			found.Parent <- null;
			return found;
		}

		if (_item == null)
			return null;

		// "in" misses fields from parent classes, so read it directly
		local layers = null;
		try
		{
			layers = _item.m.Upgrades;
		}
		catch (error)
		{
			return null;
		}

		if (typeof layers != "array")
			return null;

		foreach (slot, layer in layers)
		{
			found = this.getRule(_type, layer);
			if (found != null)
			{
				found.Item <- layer;
				found.Parent <- _item;
				found.Slot <- slot;
				return found;
			}
		}

		return null;
	}

	// the essence's seed decides the roll, so reloading the game does not change it
	function makeNamed( _essence, _target )
	{
		local restore = ::Math.rand(1, 1000000000);
		::Math.seedRandom(_essence.getSeed());
		local item = ::new("scripts/items/" + _target.Rule.Script);
		::Math.seedRandom(restore);

		local old = _target.Item;
		if (_target.IsReroll)
			item.m.Name = old.m.Name;
		else if (_essence.getChampionName() != "")
		{
			if (item.isItemType(::Const.Items.ItemType.Shield))
				item.m.Name = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_champion_loot.Name, _essence.getChampionName());
			else
				item.setName(_essence.getChampionName());
		}

		if (old.m.ConditionMax > 0 && item.m.ConditionMax > 0)
			item.m.Condition = ::Math.max(1, ::Math.floor(item.m.ConditionMax * ::Math.minf(1.0, old.m.Condition * 1.0 / old.m.ConditionMax)));

		return item;
	}

	function replaceLayer( _target, _new )
	{
		_target.Parent.removeUpgrade(_target.Slot, true);
		_target.Parent.setUpgrade(_new);
	}

	function applyToStashItem( _essence, _stash, _index )
	{
		local entry = _stash.getItemAtIndex(_index);
		if (entry == null || entry.item == null)
			return false;

		local target = this.findTarget(_essence.getEssenceType(), entry.item);
		if (target == null)
			return false;

		local item = this.makeNamed(_essence, target);
		if (target.Parent != null)
			this.replaceLayer(target, item);
		else
		{
			_stash.removeByIndex(_index);
			_stash.insert(item, _index);
		}

		this.playSound();
		return true;
	}

	function applyToActor( _essence, _actor )
	{
		local items = _actor.getItems();
		foreach (slot in [::Const.ItemSlot.Body, ::Const.ItemSlot.Head, ::Const.ItemSlot.Mainhand, ::Const.ItemSlot.Offhand, ::Const.ItemSlot.Accessory])
		{
			local equipped = items.getItemAtSlot(slot);
			local target = this.findTarget(_essence.getEssenceType(), equipped);
			if (target == null)
				continue;

			local item = this.makeNamed(_essence, target);
			if (target.Parent != null)
				this.replaceLayer(target, item);
			else
			{
				items.unequip(equipped);
				items.equip(item);
			}

			_actor.getSkills().update();
			this.playSound();
			return true;
		}

		return false;
	}

	function playSound()
	{
		::Sound.play("sounds/combat/drink_03.wav", ::Const.Sound.Volume.Inventory);
	}
};
