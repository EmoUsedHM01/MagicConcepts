::Nggh_MagicConcept.HooksMod.hook("scripts/skills/racial/schrat_racial", function(q) 
{
	//obj.m.DamRec <- 0.3;
	q.m.IsPlayer <- false;
	q.m.HPThresholdToProc <- 0.1;
	q.m.ChanceToSpawn <- 25;
	q.m.Script <- "enemies/schrat_small";

	q.getDamageRec <- function()
	{
		return !m.IsPlayer || !::Nggh_MagicConcept.Mod.ModSettings.getSetting("balance_mode").getValue() ? 0.3 : 0.8;
	}

	q.create = @(__original) function()
	{
		__original();
		m.Name = ::Nggh_MagicConcept.Strings.schrat_racial.Name;
		m.Description = ::Nggh_MagicConcept.Strings.schrat_racial.Description;
		m.Icon = "skills/status_effect_86.png";
		m.IconMini = "status_effect_86_mini";
		m.Type = ::Const.SkillType.Racial | ::Const.SkillType.StatusEffect;
		m.Order = ::Const.SkillOrder.First + 1;
		m.IsActive = false;
		m.IsStacking = false;
		m.IsHidden = false;
		//m.DamRec = !::Nggh_MagicConcept.Mod.ModSettings.getSetting("balance_mode").getValue() ? 0.3 : 0.8;
	}

	q.onAdded <- function()
	{
		m.IsPlayer = ::MSU.isKindOf(getContainer().getActor(), "player");

		if (m.IsPlayer)
			m.Script = "minions/nggh_mod_schrat_small_minion";
	}

	q.getTooltip <- function()
	{
		local actor = getContainer().getActor();
		local perk = getContainer().getSkillByID("perk.sapling");
		local chance = m.ChanceToSpawn + (perk != null ? perk.getBonus() : 0);
		return [
			{
				id = 1,
				type = "title",
				text = getName()
			},
			{
				id = 2,
				type = "description",
				text = getDescription()
			},
			{
				id = 10,
				type = "text",
				icon = "ui/icons/sturdiness.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.schrat_racial.Tooltip1, ::Const.UI.Color.PositiveValue, ::Math.round((1.0 - getDamageRec()) * 100))
			},
			{
				id = 10,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.schrat_racial.Tooltip2, ::Const.UI.Color.PositiveValue, chance, ::Const.UI.Color.PositiveValue, ::Math.floor(actor.getHitpointsMax() * m.HPThresholdToProc))
			},
			{
				id = 10,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.schrat_racial.Tooltip3, ::Const.UI.Color.PositiveValue)
			},
			{
				id = 10,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.schrat_racial.Tooltip4, ::Const.UI.Color.NegativeValue)
			}
		];

		return ret;
	}

	q.isHidden = @(__original) function()
	{
		return !::Tactical.isActive() ? false : __original();
	}

	q.onUpdate = @() function( _properties )
	{
		if (getContainer().getActor().isArmedWithShield())
			_properties.DamageReceivedTotalMult *= getDamageRec();
	}

	q.onDamageReceived = @() function( _attacker, _damageHitpoints, _damageArmor )
	{
		local actor = getContainer().getActor();

		if (_damageHitpoints >= actor.getHitpointsMax() * m.HPThresholdToProc) {
			local candidates = [];
			local myTile = actor.getTile();

			for( local i = 0; i < 6; ++i )
			{
				if (!myTile.hasNextTile(i))
					continue;

				local nextTile = myTile.getNextTile(i);

				if (nextTile.IsEmpty && ::Math.abs(myTile.Level - nextTile.Level) <= 1)
					candidates.push(nextTile);
			}

			if (candidates.len() != 0) {
				local perk = getContainer().getSkillByID("perk.sapling");
				local bonus = perk != null ? perk.getBonus() : 0;

				if (m.IsPlayer && ::Math.rand(1, 100) > m.ChanceToSpawn + bonus) return;

				local sapling = ::Tactical.spawnEntity("scripts/entity/tactical/" + m.Script, ::MSU.Array.rand(candidates).Coords);
				sapling.setFaction(m.IsPlayer ? ::Const.Faction.PlayerAnimals : actor.getFaction());

				if (m.IsPlayer && perk) {
					sapling.setMaster(actor);
					sapling.makeControllable();
				}

				sapling.riseFromGround();
			}
		}
	};
});