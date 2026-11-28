::Nggh_MagicConcept.HooksMod.hook("scripts/skills/actives/sleep_skill", function ( q )
{
	q.create = @(__original) function()
	{
		__original();
		this.m.IconDisabled = "skills/active_116_bw.png";
		this.m.Order =  ::Const.SkillOrder.UtilityTargeted + 2;
	}

	q.getTooltip <- function()
	{
		local ret = this.skill.getDefaultUtilityTooltip();
		ret.extend([
			{
				id = 7,
				type = "text",
				icon = "ui/icons/vision.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.sleep_skill.Tooltip1, ::Const.UI.Color.PositiveValue, this.getMaxRange())
			},
			{
				id = 8,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.sleep_skill.Tooltip2, ::Const.UI.Color.PositiveValue)
			}
		]);

		return ret;
	}

	q.onAfterUpdate <- function( _properties )
	{
		if (this.getContainer().hasSkill("perk.mastery_sleep"))
			this.m.ActionPointCost -= 1;

		if (this.getContainer().getActor().isPlayerControlled())
			this.m.FatigueCostMult = 2.0;
	}

	q.isViableTarget <- function( _user, _target )
	{
		if (_target.getCurrentProperties().MoraleCheckBraveryMult[ ::Const.MoraleCheckType.MentalAttack] >= 1000.0)
			return false;

		if (_target.getFlags().has("alp"))
			return false;

		return [
			::Const.EntityType.Alp,
			::Const.EntityType.AlpShadow,
			::Const.EntityType.LegendDemonAlp,
		].find(_target.getType()) == null;
	}

	q.onDelayedEffect = @() function( _tag )
	{
		local targets = [];
		local _targetTile = _tag.TargetTile;
		local _user = _tag.User;

		if (_targetTile.IsOccupiedByActor) {
			local entity = _targetTile.getEntity();
			targets.push(entity);
		}

		local myTile = _user.getTile();
		local hasMastery = this.getContainer().hasSkill("perk.mastery_sleep");

		foreach( target in targets )
		{
			if (!this.isViableTarget(_user, target)) {
				if (!_user.isHiddenToPlayer() && !target.isHiddenToPlayer())
					::Tactical.EventLog.log( ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.sleep_skill.Log1, ::Const.UI.getColorizedEntityName(target)));
				
				continue;
			}

			local chance = this.getHitchance(target);
			local attempts = target.getFlags().getAsInt("resist_sleep");
			local bonus = (this.getMaxRange() + 1 - myTile.getDistanceTo(target.getTile())) * (1.0 + 0.1 * attempts);
			local difficulty = 0;
			difficulty -= 35 * bonus + (hasMastery ? ::Math.max(1, ::Math.floor(_user.getBravery() * 0.1)) : 0);

			if (_user.isPlayerControlled())
				difficulty += 25;

			if (target.checkMorale(0, difficulty, ::Const.MoraleCheckType.MentalAttack))
			{
				if (!_user.isHiddenToPlayer() && !target.isHiddenToPlayer())
				{
					::Tactical.EventLog.log( ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.sleep_skill.Log2, ::Const.UI.getColorizedEntityName(target), chance, ::Math.rand(chance + 1, 100)));
				}
				
				target.getFlags().increment("resist_sleep");
				continue;
			}

			if (!_user.isHiddenToPlayer() && !target.isHiddenToPlayer())
			{
				::Tactical.EventLog.log( ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.sleep_skill.Log3, ::Const.UI.getColorizedEntityName(target), chance, ::Math.rand(1, chance)));
			}

			local sleep =  ::new("scripts/skills/effects/sleeping_effect");
			target.getFlags().set("resist_sleep", 0);
			target.getSkills().add(sleep);
		}
	}

	// a rough estimated of the chance to put target to sleep, may not 100% accurate
	q.getHitchance <- function( _targetEntity )
	{
		if (_targetEntity.getMoraleState() == ::Const.MoraleState.Ignore)
			return 100;

		local _user = this.getContainer().getActor();

		if (!this.isViableTarget(_user, _targetEntity))
			return 0;

		local _targetTile = _targetEntity.getTile();
		local _distance = _user.getTile().getDistanceTo(_targetTile);
		local properties = this.getContainer().buildPropertiesForUse(this, _targetEntity);
		local defenderProperties = _targetEntity.getSkills().buildPropertiesForDefense(_user, this);

		local bravery = (defenderProperties.getBravery() + defenderProperties.MoraleCheckBravery[::Const.MoraleCheckType.MentalAttack]) * defenderProperties.MoraleCheckBraveryMult[::Const.MoraleCheckType.MentalAttack];
		local attempts = _targetEntity.getFlags().getAsInt("resist_sleep");
		local bonus = (this.getMaxRange() + 1 - _distance) * (1.0 + 0.1 * attempts);
		local _difficulty = 0;
		_difficulty -= 35 * bonus + (this.getContainer().hasSkill("perk.mastery_sleep") ? ::Math.max(1, ::Math.floor(properties.getBravery() * 0.1)) : 0);
		
		if (_user.isPlayerControlled())
			_difficulty += 25;

		_difficulty *= defenderProperties.MoraleEffectMult;

		if (bravery > 500)
			return 0;

		local numOpponentsAdjacent = 0;
		local numAlliesAdjacent = 0;
		local threatBonus = 0;

		for( local i = 0; i != 6; i = ++i )
		{
			if (!_targetTile.hasNextTile(i))
			{
			}
			else
			{
				local tile = _targetTile.getNextTile(i);

				if (tile.IsOccupiedByActor && tile.getEntity().getMoraleState() != ::Const.MoraleState.Fleeing)
				{
					if (tile.getEntity().isAlliedWith(_targetEntity))
					{
						numOpponentsAdjacent = ++numOpponentsAdjacent;
					}
					else
					{
						numAlliesAdjacent = ++numAlliesAdjacent;
						threatBonus = threatBonus + tile.getEntity().getCurrentProperties().Threat;
					}
				}
			}
		}

		local chance = bravery + _difficulty;
		chance -= threatBonus + numAlliesAdjacent * ::Const.Morale.AlliesAdjacentMult;
		chance += numOpponentsAdjacent * ::Const.Morale.OpponentsAdjacentMult;
		chance = ::Math.min(95, ::Math.floor(chance));

		if (chance <= 0)
			return 100;

		return 100 - chance;
	}

	q.getHitFactors <- function( _targetTile )
	{
		local ret = [];
		local user = this.getContainer().getActor();
		local myTile = user.getTile();
		local targetEntity = _targetTile.IsOccupiedByActor ? _targetTile.getEntity() : null;
		
		if (targetEntity == null)
			return ret;

		local green = function ( _text )
		{
			if (!_text)
			{
				return "";
			}

			return "[color=" + ::Const.UI.Color.PositiveValue + "]" + _text + "[/color]";
		};
		local red = function ( _text )
		{
			if (!_text)
			{
				return "";
			}

			return "[color=" + ::Const.UI.Color.NegativeValue + "]" + _text + "[/color]";
		};
		
		local _targetEntity = targetEntity;
		local _user = this.getContainer().getActor();
		local myTile = this.getContainer().getActor().getTile();
		local isSpecialized = this.getContainer().hasSkill("perk.mastery_sleep");
		local _distance = myTile.getDistanceTo(_targetTile);

		local properties = this.getContainer().buildPropertiesForUse(this, _targetEntity);
		local defenderProperties = _targetEntity.getSkills().buildPropertiesForDefense(_user, this);
		local bravery = (defenderProperties.getBravery() + defenderProperties.MoraleCheckBravery[::Const.MoraleCheckType.MentalAttack]) * defenderProperties.MoraleCheckBraveryMult[::Const.MoraleCheckType.MentalAttack];

		if (defenderProperties.MoraleCheckBraveryMult[::Const.MoraleCheckType.MentalAttack] >= 1000.0 || bravery >= 500)
		{
			ret.push({
				icon = "ui/icons/cancel.png",
				text = ::Nggh_MagicConcept.Strings.sleep_skill.Tooltip3
			});
			
			return ret;
		}

		if (targetEntity.isNonCombatant())
		{
			ret.push({
				icon = "ui/icons/cancel.png",
				text = ::Nggh_MagicConcept.Strings.sleep_skill.Tooltip4
			});
			
			return ret;
		}
		
		if (!this.isViableTarget(_user, _targetEntity))
		{
			ret.push({
				icon = "ui/icons/cancel.png",
				text = ::Nggh_MagicConcept.Strings.sleep_skill.Tooltip5
			});
			
			return ret;
		}

		if (targetEntity.getCurrentProperties().IsStunned)
		{
			ret.push({
				icon = "ui/icons/cancel.png",
				text = ::Nggh_MagicConcept.Strings.sleep_skill.Tooltip6
			});
			
			return ret;
		}
		
		if (targetEntity.isAlliedWith(this.getContainer().getActor()))
		{
			ret.push({
				icon = "ui/icons/cancel.png",
				text = ::Nggh_MagicConcept.Strings.sleep_skill.Tooltip7
			});
			
			return ret;
		}
		
		if (targetEntity.getMoraleState() == ::Const.MoraleState.Ignore)
		{
			ret.push({
				icon = "ui/icons/cancel.png",
				text = ::Nggh_MagicConcept.Strings.sleep_skill.Tooltip8
			});
			
			return ret;
		}

		ret.extend([
			{
				icon = "ui/icons/bravery.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.sleep_skill.Tooltip9, bravery)
			},
			{
				icon = "ui/tooltips/positive.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.sleep_skill.Tooltip10, green("30%"))
			}
		]);

		local attempts = _targetEntity.getFlags().getAsInt("resist_sleep");
		local _difficulty = 10;

		if (_distance != this.getMaxRange())
		{
			ret.push({
				icon = "ui/tooltips/negative.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.sleep_skill.Tooltip11, red(_difficulty + "%"))
			});

			_difficulty -= 10;
		}

		if (attempts != 0 && _difficulty != 0)
		{
			local add = ::Math.floor(_difficulty * attempts * 0.1);
			ret.push({
				icon = "ui/tooltips/positive.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.sleep_skill.Tooltip12, green(add + "%"))
			});

			_difficulty += add;
		}

		if (isSpecialized)
		{
			local add = ::Math.floor(::Math.max(1, properties.getBravery() * 0.1));
			ret.insert(0, 
			{
				icon = "ui/icons/bravery.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.sleep_skill.Tooltip13, properties.getBravery())
			});
			ret.push({
				icon = "ui/tooltips/positive.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.sleep_skill.Tooltip14, green(add + "%"))
			});

			_difficulty += add;
		}

		if (defenderProperties.MoraleEffectMult > 1.0)
		{
			local add = ::Math.floor(_difficulty * (defenderProperties.MoraleEffectMult - 1.0));
			ret.push({
				icon = "ui/tooltips/positive.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.sleep_skill.Tooltip15, green(add + "%"))
			});
		}
		else if (defenderProperties.MoraleEffectMult < 1.0 && defenderProperties.MoraleEffectMult > 0)
		{
			local add = ::Math.floor(_difficulty * (1.0 - defenderProperties.MoraleEffectMult));
			ret.push({
				icon = "ui/tooltips/negative.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.sleep_skill.Tooltip16, red(add + "%"))
			});
		}

		local numOpponentsAdjacent = 0;
		local numAlliesAdjacent = 0;
		local threatBonus = 0;

		for( local i = 0; i != 6; ++i )
		{
			if (!_targetTile.hasNextTile(i))
			{
			}
			else
			{
				local tile = _targetTile.getNextTile(i);

				if (tile.IsOccupiedByActor && tile.getEntity().getMoraleState() != ::Const.MoraleState.Fleeing)
				{
					if (tile.getEntity().isAlliedWith(_user))
					{
						++numAlliesAdjacent;
						threatBonus += tile.getEntity().getCurrentProperties().Threat;
					}
					else
					{
						++numOpponentsAdjacent;
					}
				}
			}
		}

		if (threatBonus != 0)
		{
			ret.push({
				icon = "ui/tooltips/positive.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.sleep_skill.Tooltip17, green(threatBonus + "%"))
			});
		}
			
		local modAllies = numAlliesAdjacent * ::Const.Morale.AlliesAdjacentMult;

		if (modAllies != 0)
		{
			ret.push({
				icon = "ui/tooltips/positive.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.sleep_skill.Tooltip18, green(modAllies + "%"))
			});
		}

		local modEnemies = numOpponentsAdjacent * ::Const.Morale.OpponentsAdjacentMult;

		if (modEnemies != 0)
		{
			ret.push({
				icon = "ui/tooltips/negative.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.sleep_skill.Tooltip19, red(modEnemies + "%"))
			});
		}

		return ret;
	}

});