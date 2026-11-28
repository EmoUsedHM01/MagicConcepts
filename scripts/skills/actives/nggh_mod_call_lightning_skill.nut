this.nggh_mod_call_lightning_skill <- ::inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "actives.nggh_mod_call_lightning";
		this.m.Name = ::Nggh_MagicConcept.Strings.nggh_mod_call_lightning_skill.Name;
		this.m.Description = ::Nggh_MagicConcept.Strings.nggh_mod_call_lightning_skill.Description;
		this.m.Icon = "skills/storm_square.png";
		this.m.IconDisabled = "skills/storm_square_bw.png";
		this.m.Overlay = "legend_chain_lightning";
		this.m.SoundOnUse = [
			"sounds/combat/lightning_01.wav",
			"sounds/combat/lightning_02.wav",
			"sounds/combat/lightning_03.wav",
			"sounds/combat/lightning_04.wav"
		];
		this.m.SoundOnHit = [
			"sounds/combat/electricity_01.wav",
			"sounds/combat/electricity_02.wav",
			"sounds/combat/electricity_03.wav",
			"sounds/combat/electricity_04.wav"
		];
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.BeforeLast;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = false;
		this.m.IsStacking = false;
		this.m.IsRanged = true;
		this.m.Delay = 1250;
		this.m.IsShowingProjectile = true;
		this.m.IsIgnoredAsAOO = true;
		this.m.InjuriesOnBody = ::Const.Injury.BurningBody;
		this.m.InjuriesOnHead = ::Const.Injury.BurningHead;
		this.m.IsAttack = true;
		this.m.ActionPointCost = 8;
		this.m.FatigueCost = 30;
		this.m.MinRange = 0;
		this.m.MaxRange = 4;
	}

	function getTooltip()
	{
		local ret = this.getDefaultUtilityTooltip();
		ret.extend([
			{
				id = 4,
				type = "text",
				icon = "ui/icons/regular_damage.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_call_lightning_skill.Tooltip1, ::Const.UI.Color.DamageValue, ::Const.UI.Color.DamageValue)
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text =  ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_call_lightning_skill.Tooltip2, ::Const.UI.Color.PositiveValue, this.getMaxRange(), ::Const.UI.Color.PositiveValue)
			}
		]);
		return ret;
	}

	function onUse( _user, _targetTile )
	{
		local count = 0;

		foreach (a in ::Tactical.Entities.getHostileActors(_user.getFaction(), _user.getTile(), this.getMaxRange()))
		{
			// spinkle a bit rng with 2 rand XD
			if (::Math.rand(1, 100) > ::Math.rand(15, 20))
				continue;

			++count;
			::Time.scheduleEvent(::TimeUnit.Real, count * 30, function ( _data ) {
				for( local i = 0; i < ::Const.Tactical.LightningParticles.len(); ++i )
				{
					::Tactical.spawnParticleEffect(true, ::Const.Tactical.LightningParticles[i].Brushes, _data.Tile, ::Const.Tactical.LightningParticles[i].Delay, ::Const.Tactical.LightningParticles[i].Quantity, ::Const.Tactical.LightningParticles[i].LifeTimeQuantity, ::Const.Tactical.LightningParticles[i].SpawnRate, ::Const.Tactical.LightningParticles[i].Stages);
				}

				if ((_data.Tile.IsEmpty || _data.Tile.IsOccupiedByActor) && _data.Tile.Type != ::Const.Tactical.TerrainType.ShallowWater && _data.Tile.Type != ::Const.Tactical.TerrainType.DeepWater) {
					_data.Tile.clear(::Const.Tactical.DetailFlag.Scorchmark);
					_data.Tile.spawnDetail("impact_decal", ::Const.Tactical.DetailFlag.Scorchmark, false, true);
				}

				if (!_data.Tile.IsOccupiedByActor)
					return;

				local hitInfo = clone ::Const.Tactical.HitInfo;
				hitInfo.DamageRegular = ::Math.rand(25, 50);
				hitInfo.DamageArmor = 0;
				hitInfo.DamageDirect = 1.0;
				hitInfo.BodyPart = 0;
				hitInfo.FatalityChanceMult = 0.0;
				hitInfo.Injuries = ::Const.Injury.BurningBody;
				_data.Tile.getEntity().onDamageReceived(_data.User, _data.Skill, hitInfo);
			}, {
				Tile = a.getTile(),
				Skill = this,
				User = _user
			});
		}

		return true;
	}

});
