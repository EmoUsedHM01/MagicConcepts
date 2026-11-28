this.perk_nggh_basilisk_preening <- ::inherit("scripts/skills/skill", {
	m = {
		HitpointsPerAP = 5,
		ArmorPerAP = 10
	},
	function create()
	{
		::Legends.Perks.onCreate(this, ::Legends.Perk.NggH_Basilisk_Preening);
	}

	function repairArmor( _bodyPart, _slot, _amount )
	{
		if (_amount <= 0)
			return 0;

		local actor = this.getContainer().getActor();
		local item = actor.getItems().getItemAtSlot(_slot);

		if (item != null && item.getArmorMax() > 0)
		{
			local add = ::Math.min(_amount, item.getArmorMax() - item.getArmor());
			if (add > 0) item.setArmor(item.getArmor() + add);
			return ::Math.max(0, add);
		}

		local b = actor.getBaseProperties();
		local add = ::Math.min(_amount, b.ArmorMax[_bodyPart] - b.Armor[_bodyPart]);
		if (add > 0) b.Armor[_bodyPart] += add;
		return ::Math.max(0, add);
	}

	function onTurnEnd()
	{
		local actor = this.getContainer().getActor();
		local ap = actor.getActionPoints();

		if (ap <= 0 || !actor.isAlive())
			return;

		local healed = ::Math.min(ap * this.m.HitpointsPerAP, actor.getHitpointsMax() - actor.getHitpoints());

		if (healed > 0)
			actor.setHitpoints(actor.getHitpoints() + healed);

		local pool = ap * this.m.ArmorPerAP;
		local repaired = this.repairArmor(::Const.BodyPart.Body, ::Const.ItemSlot.Body, pool);
		repaired += this.repairArmor(::Const.BodyPart.Head, ::Const.ItemSlot.Head, pool - repaired);

		if (healed <= 0 && repaired <= 0)
			return;

		actor.getSkills().update();
		actor.setDirty(true);

		if (!actor.isHiddenToPlayer())
			::Tactical.EventLog.log(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.perk_nggh_basilisk_preening.Log, ::Const.UI.getColorizedEntityName(actor), healed, repaired));
	}

});
