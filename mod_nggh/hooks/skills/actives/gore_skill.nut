::Nggh_MagicConcept.HooksMod.hook("scripts/skills/actives/gore_skill", function ( q )
{
	q.m.ModMinDamage <- 10;
	q.m.IsPlayer <- false;

	q.create = @(__original) function()
	{
		__original();
		m.Description = ::Nggh_MagicConcept.Strings.gore_skill.Description;
		m.KilledString = ::Nggh_MagicConcept.Strings.gore_skill.KilledString;
		m.Icon = "skills/active_166.png";
		m.IconDisabled = "skills/nggh_active_166_sw.png";
		m.IsAOE = true;
	}

	q.onAdded <- function()
	{
		if (::MSU.isKindOf(getContainer().getActor(), "player")) {
			m.IsVisibleTileNeeded = true;
			m.IsIgnoringRiposte = true;
			m.IsPlayer = true;
			m.ActionPointCost = 4;
			m.MinRange = 1;
			m.MaxRange = 6;
			m.ChanceDisembowel = 30;
			m.ChanceSmash = 30;
		}

		getContainer().add(::new("scripts/skills/actives/nggh_mod_gore_skill_zoc"));
	}

	q.getTooltip = @() function()
	{
		local ret = getDefaultTooltip();

		ret.extend([
			{
				id = 7,
				type = "text",
				icon = "ui/icons/stat_screen_dmg_dealt.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.gore_skill.Tooltip1, ::Const.UI.Color.DamageValue, m.ModMinDamage)
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/vision.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.gore_skill.Tooltip2, ::Const.UI.Color.PositiveValue, getMinRange(), ::Const.UI.Color.PositiveValue, getMaxRange())
			},
			{
				id = 8,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.gore_skill.Tooltip3, ::Const.UI.Color.PositiveValue, ::Const.UI.Color.PositiveValue)
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Nggh_MagicConcept.Strings.gore_skill.Tooltip4
			},
		]);

		return ret;
	}

	q.onUpdate = @(__original) function( _properties )
	{
		_properties.DamageMinimum += m.ModMinDamage;

		if (::Tactical.isActive())
			__original(_properties);
		else {
			_properties.DamageRegularMin += 100;
			_properties.DamageRegularMax += 130;
			_properties.DamageArmorMult *= 0.75;
			m.MaxRange = 6;
		}
	}

	q.onTargetSelected <- function( _targetTile )
	{
		local ownTile = _targetTile;

		for( local i = 0; i != 6; ++i )
		{
			if (!ownTile.hasNextTile(i))
				continue;

			local tile = ownTile.getNextTile(i);

			if (::Math.abs(tile.Level - ownTile.Level) <= 1)
				::Tactical.getHighlighter().addOverlayIcon(::Const.Tactical.Settings.AreaOfEffectIcon, tile, tile.Pos.X, tile.Pos.Y);
		}
	}
});