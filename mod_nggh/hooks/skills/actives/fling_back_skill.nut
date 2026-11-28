::Nggh_MagicConcept.HooksMod.hook("scripts/skills/actives/fling_back_skill", function ( q )
{
	q.create = @(__original) function()
	{
		__original();
		m.Description = ::Nggh_MagicConcept.Strings.fling_back_skill.Description;
		m.Icon = "skills/active_111.png";
		m.IconDisabled = "skills/nggh_active_111_sw.png";
		m.IsIgnoringRiposte = true;
		m.IsSpearwallRelevant = false;
	}

	q.getTooltip <- function()
	{
		local ret = getDefaultUtilityTooltip();
		ret.extend([
			{
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.fling_back_skill.Tooltip1, ::Const.UI.Color.PositiveValue, ::Const.UI.Color.PositiveValue)
			},
			{
				id = 7,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.fling_back_skill.Tooltip2, ::Const.UI.Color.NegativeValue, ::Const.UI.Color.NegativeValue)
			}
		]);

		if (isUpgraded())
			ret.push({
				id = 7,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.fling_back_skill.Tooltip3, ::Const.UI.Color.PositiveValue)
			});
		
		return ret;
	}

	q.isUpgraded <- function()
	{
		return getContainer().getActor().getCurrentProperties().IsSpecializedInThrowing;
	}

	q.onAfterUpdate <- function( _properties )
	{
		m.FatigueCostMult = _properties.IsSpecializedInThrowing ? ::Const.Combat.WeaponSpecFatigueMult : 1.0;

		if (_properties.IsSpecializedInThrowing)
			m.ActionPointCost -= 1;
	}

	q.onTriggeredMovement = @(__original) function( _skill, _targetEntity, _hitInfo )
	{
		__original(_skill, _targetEntity, _hitInfo);

		if (_skill == this && _hitInfo.DamageRegular > 0 && isUpgraded())
			_hitInfo.DamageRegular *= 2.0;
	}

	q.onKnockedDown = @(__original) function( _entity, _tag )
	{
		local isSpecialized = _tag.Skill.isUpgraded();

		__original(_entity, _tag);

		if (_tag.HitInfo.DamageInflictedHitpoints <= 0)
			return;

		if (typeof _tag.Attacker == "instance" && _tag.Attacker.isNull() || !_tag.Attacker.isAlive() || _tag.Attacker.isDying())
			return;
		
		_tag.Skill.getContainer().onTargetHit(_tag.Skill, _entity, _tag.HitInfo.BodyPart, _tag.HitInfo.DamageInflictedHitpoints, _tag.HitInfo.DamageInflictedArmor);

		if (isSpecialized && _entity.isAlive() && !_entity.isDying() && !_entity.getCurrentProperties().IsImmuneToDaze) {
			_entity.getSkills().add(::new("scripts/skills/effects/dazed_effect"));

			if (!_entity.isHiddenToPlayer())
				::Tactical.EventLog.log(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.fling_back_skill.Log, ::Const.UI.getColorizedEntityName(_tag.Attacker), ::Const.UI.getColorizedEntityName(_entity)));
		}
	}

	q.onTargetSelected <- function( _targetTile )
	{
		local knockToTile = findTileToKnockBackTo(getContainer().getActor().getTile(), _targetTile);

		if (knockToTile != null)
			::Tactical.getHighlighter().addOverlayIcon("mortar_target_02", knockToTile, knockToTile.Pos.X, knockToTile.Pos.Y);
	}
});