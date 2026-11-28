::Nggh_MagicConcept.HooksMod.hook("scripts/skills/actives/drink_antidote_skill", function( q )
{
	q.onVerifyTarget = @(__original) function( _originTile, _targetTile )
	{
		if (__original(_originTile, _targetTile))
			return true;

		local target = _targetTile.getEntity();

		if (target == null || target.getID() != _originTile.getEntity().getID() || !this.skill.onVerifyTarget(_originTile, _targetTile))
			return false;

		return target.getSkills().hasEffect(::Legends.Effect.NggHBasiliskPoison);
	}
});
