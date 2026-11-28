::Nggh_MagicConcept.HooksHelper <- 
{
	randomlyRollPerk = function( _actor, _perkConsts, _chance = 25 )
	{
		foreach ( _const in _perkConsts )
		{
			if (::Math.rand(1, 100) <= _chance)
			{
				_actor.getSkills().add(::new(::Const.Perks.PerkDefObjects[_const].Script));
			}
		}
	},

	autoEnableForBeasts = function(_skill)
	{
		local actor = _skill.getContainer().getActor().get();

		if (::isKindOf(actor, "nggh_mod_player_beast") || ::isKindOf(actor, "nggh_mod_minion"))
		{
			_skill.m.IsForceEnabled = true;
		}
	},
};

// before the tree is built only the stored tree is changed, so a later onDeserialize still works
::Nggh_MagicConcept.addProfession <- function( _background, _profession, _row = 0 )
{
	local template = ::Legends.Professions.ProfessionsTreeTemplate.Tree;

	if (_background.m.ProfessionTree == null) {
		local tree = [];

		foreach (row in (_background.m.CustomProfessionTree == null ? ::Legends.Professions.getCustomProfessionTree(template) : _background.m.CustomProfessionTree))
		{
			if (row.find(_profession) != null) return false;

			tree.push(clone row);
		}

		while (tree.len() <= _row)
		{
			tree.push([]);
		}

		tree[_row].push(_profession);
		_background.m.CustomProfessionTree = tree;
		return true;
	}

	return _background.addProfession(_profession, _row);
}

::Nggh_MagicConcept.newBgModifiers <- function()
{
	local ret = {};

	foreach (k, v in ::Const.CharacterProperties.Modifiers)
	{
		if (k != "Terrain") ret[k] <- 0;
	}

	ret.Terrain <- {};
	return ret;
}

// turns the old absolute values of 'BgModifiers' into bonuses on top of the base values of Legends
::Nggh_MagicConcept.convertBgModifiers <- function( _old )
{
	local ret = ::Nggh_MagicConcept.newBgModifiers();
	local defaults = ::Const.CharacterProperties.Modifiers;

	foreach (k, v in _old)
	{
		if (k == "Terrain") {
			foreach (name, index in ::Const.World.TerrainType)
			{
				if (index < v.len() && v[index] != 0 && (name in defaults.Terrain)) ret.Terrain[name] <- v[index];
			}
		}
		else if (k == "Barter") ret.Haggle += v;
		else if (k in ret) ret[k] += v;
	}

	foreach (k in ["Ammo", "ArmorParts", "Meds", "Stash"])
	{
		if (k in _old) ret[k] -= defaults[k];
	}

	return ret;
}

::Nggh_MagicConcept.applyBgModifiers <- function( _properties, _modifiers )
{
	foreach (k, v in _modifiers)
	{
		if (k != "Terrain") {
			_properties.Modifiers[k] += v;
			continue;
		}

		foreach (name, value in v)
		{
			_properties.Modifiers.Terrain[name] += value;
		}
	}
}

// what player.setStartValuesEx does for the professions of a regular recruit
::Nggh_MagicConcept.setupProfessions <- function( _background )
{
	local actor = _background.getContainer().getActor();
	actor.m.Background = _background;
	_background.buildProfessionTree();
	::Legends.Professions.Branches.setupBro(actor);
}
