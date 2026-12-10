::Nggh_MagicConcept.mod_settings <- function ()
{
	// default value of settings
	::Nggh_MagicConcept.ChanceToHireHexe <- 5;
	::Nggh_MagicConcept.HexeOriginRitual <- {
		IsLoseLevelWhenFail = true,
		UnluckyChance = 5,
		UnluckyMult = 10.0,
		RandomizeMin = 80,
		RandomizeMax = 150,
		Cooldown = 7,
		Mult = 7.0,
	};
	::Nggh_MagicConcept.RandomizedStatsMode <- {
		IsEnabled = true,
		Chance = 50,
		Min = 90,
		Max = 110,
	};

	local tools = 
	{
		processIntegerInput = function( _input , _oldValue )
		{
			if (typeof _input != "string")
			{
				return {
					Value = _oldValue.tointeger(),
					Result = false,
				};
			}

			local ret = _input.tointeger();

			if (typeof ret != "integer")
			{
				return {
					Value = _oldValue.tointeger(),
					Result = false,
				};
			}

			return {
				Value = ret,
				Result = true,
			};
		},

		processFloatInput = function( _input , _oldValue )
		{
			if (typeof _input != "string")
			{
				return {
					Value = _oldValue.tofloat(),
					Result = false,
				};
			}

			local ret = _input.tofloat();

			if (typeof ret != "float")
			{
				return {
					Value = _oldValue.tofloat(),
					Result = false,
				};
			}

			return {
				Value = ret,
				Result = true,
			};
		}
	}

// add general page
	local page = ::Nggh_MagicConcept.Mod.ModSettings.addPage("general_page", "General");

// 1-title
	page.addTitle("title_1", ::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text1).setDescription(::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text2);

// 1-content

	//- option
	local OP_Mode = page.addBooleanSetting("balance_mode", true, ::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text3);
	OP_Mode.setDescription(::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text4);
	OP_Mode.setPersistence(true);

	//- option
	local cosmetic = page.addBooleanSetting("cosmetic_helmet", true, ::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text5);
	cosmetic.setDescription(::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text6)
	cosmetic.setPersistence(true);

	//- option
	local arena = page.addBooleanSetting("arena_charm", false, ::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text7);
	arena.setDescription(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text8, ::Const.UI.Color.NegativeValue));
	arena.setPersistence(true);

	//- option
	local canBetray = page.addBooleanSetting("can_betray", true, ::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text9);
	canBetray.setDescription(::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text10);
	canBetray.setPersistence(true);

	//- option
	local hiresNotSimps = page.addBooleanSetting("hires_not_simps", false, ::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text43);
	hiresNotSimps.setDescription(::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text44);
	hiresNotSimps.setPersistence(true);

	//- option
	local kraken = page.addBooleanSetting("kraken_vs_kraken", false, ::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text11);
	kraken.setDescription(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text12, ::Const.UI.Color.NegativeValue));
	kraken.setPersistence(true);

	//- option
	local hiringHexeChance = page.addStringSetting("hiring_hexe_chance", ::Nggh_MagicConcept.ChanceToHireHexe.tostring(), ::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text13);
	hiringHexeChance.setDescription(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text14, ::Const.UI.Color.NegativeValue));
	hiringHexeChance.setPersistence(true);
	hiringHexeChance.addAfterChangeCallback(function (_oldValue)
	{
		if (this.getValue() == _oldValue) return;
		local ret = tools.processIntegerInput(this.getValue(), _oldValue);

		if (!ret.Result)
			this.set(_oldValue);

		::logInfo("After change \'Recruit Hexe Event Chance\': Changed old value: " + _oldValue + " to new value: " + this.getValue());
	    ::Nggh_MagicConcept.ChanceToHireHexe = ret.Value;
	});

	//- option
	local maxHexeNum = page.addRangeSetting("hired_hexe_num_max", 1, 0, 10, 1, ::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text15);
	maxHexeNum.setDescription(::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text16);
	maxHexeNum.setPersistence(true);

// 1-divider
	page.addDivider("divider_1");

// 2-title
	page.addTitle("title_2", ::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text17).setDescription(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text18, ::Const.UI.Color.NegativeValue));

// 2-content

	//- option
	local loseLevel = page.addBooleanSetting("ritual_lose_level", true, ::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text19);
	loseLevel.setDescription(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text20, ::Const.UI.Color.NegativeValue, ::Const.UI.Color.PositiveValue))
	loseLevel.setPersistence(true);

	//- option
	local ritual = page.addRangeSetting("ritual_cooldown", 7, 1, 30, 1, ::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text21);
	ritual.setDescription(::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text22);
	ritual.setPersistence(true);

	//- option
	local modFactor = page.addStringSetting("ritual_factor", "" + ::Nggh_MagicConcept.HexeOriginRitual.Mult + "", ::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text23);
	modFactor.setDescription(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text24, ::Const.UI.Color.NegativeValue));
	modFactor.setPersistence(true);
	modFactor.addAfterChangeCallback(function (_oldValue)
	{
		if (this.getValue() == _oldValue) return;
		local ret = tools.processFloatInput(this.getValue(), _oldValue);

		if (!ret.Result)
			this.set(_oldValue);

		::logInfo("After change \'Hexe Origin Ritual - Modifying Factor\': Changed old value: " + _oldValue + " to new value: " + this.getValue());
	    ::Nggh_MagicConcept.HexeOriginRitual.Mult = ret.Value;
	});

	//- option
	local randomizeMin = page.addStringSetting("ritual_min", ::Nggh_MagicConcept.HexeOriginRitual.RandomizeMin.tostring(), ::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text25);
	randomizeMin.setDescription(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text26, ::Const.UI.Color.NegativeValue));
	randomizeMin.setPersistence(true);
	randomizeMin.addAfterChangeCallback(function (_oldValue)
	{
		if (this.getValue() == _oldValue) return;
		local ret = tools.processIntegerInput(this.getValue(), _oldValue);

		if (!ret.Result)
			this.set(_oldValue);

		::logInfo("After change \'Hexe Origin Ritual - Randomized Factor Min\': Changed old value: " + _oldValue + " to new value: " + this.getValue());
	    ::Nggh_MagicConcept.HexeOriginRitual.RandomizeMin = ret.Value;
	});

	//- option
	local randomizeMax = page.addStringSetting("ritual_max", ::Nggh_MagicConcept.HexeOriginRitual.RandomizeMax.tostring(), ::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text27);
	randomizeMax.setDescription(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text28, ::Const.UI.Color.NegativeValue));
	randomizeMax.setPersistence(true);
	randomizeMax.addAfterChangeCallback(function (_oldValue)
	{
		if (this.getValue() == _oldValue) return;
		local ret = tools.processIntegerInput(this.getValue(), _oldValue);

		if (!ret.Result)
			this.set(_oldValue);

		::logInfo("After change \'Hexe Origin Ritual - Randomized Factor Max\': Changed old value: " + _oldValue + " to new value: " + this.getValue());
	    ::Nggh_MagicConcept.HexeOriginRitual.RandomizeMax = ret.Value;
	});

	//- option
	local unluckyChance = page.addStringSetting("ritual_unlucky_chance", ::Nggh_MagicConcept.HexeOriginRitual.UnluckyChance.tostring(), ::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text29);
	unluckyChance.setDescription(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text30, ::Const.UI.Color.NegativeValue));
	unluckyChance.setPersistence(true);
	unluckyChance.addAfterChangeCallback(function (_oldValue)
	{
		if (this.getValue() == _oldValue) return;
		local ret = tools.processIntegerInput(this.getValue(), _oldValue);

		if (!ret.Result)
			this.set(_oldValue);

		::logInfo("After change \'Hexe Origin Ritual - Unlucky Chance\': Changed old value: " + _oldValue + " to new value: " + this.getValue());
	    ::Nggh_MagicConcept.HexeOriginRitual.UnluckyChance = ret.Value;
	});

	//- option
	local unluckyMult = page.addStringSetting("ritual_unlucky_mult", ::Nggh_MagicConcept.HexeOriginRitual.UnluckyMult.tostring(), ::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text31);
	unluckyMult.setDescription(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text32, ::Const.UI.Color.NegativeValue));
	unluckyMult.setPersistence(true);
	unluckyMult.addAfterChangeCallback(function (_oldValue)
	{
		if (this.getValue() == _oldValue) return;
		local ret = tools.processFloatInput(this.getValue(), _oldValue);

		if (!ret.Result)
			this.set(_oldValue);

		::logInfo("After change \'Hexe Origin Ritual - Unlucky Sacrifice Multiplier\': Changed old value: " + _oldValue + " to new value: " + this.getValue());
	    ::Nggh_MagicConcept.HexeOriginRitual.UnluckyMult = ret.Value;
	});

// 2-divider
	page.addDivider("divider_2");

// 3-title
	page.addTitle("title_3", ::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text33).setDescription(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text34, ::Const.UI.Color.NegativeValue, ::Const.UI.Color.NegativeValue, ::Const.UI.Color.NegativeValue, ::Const.UI.Color.NegativeValue, ::Const.UI.Color.NegativeValue, ::Const.UI.Color.NegativeValue, ::Const.UI.Color.NegativeValue, ::Const.UI.Color.NegativeValue));

// 3-content

	//- option
	local enable = page.addBooleanSetting("randomize_stats_is_enabled", true, ::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text35);
	enable.setDescription(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text36, ::Const.UI.Color.PositiveValue, ::Const.UI.Color.NegativeValue));
	enable.setPersistence(true);

	//- option
	local chance = page.addStringSetting("randomize_stats_chance", ::Nggh_MagicConcept.RandomizedStatsMode.Chance.tostring() , ::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text37);
	chance.setDescription(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text38, ::Const.UI.Color.NegativeValue));
	chance.setPersistence(true);
	chance.addAfterChangeCallback(function (_oldValue)
	{
		if (this.getValue() == _oldValue) return;
		local ret = tools.processIntegerInput(this.getValue(), _oldValue);

		if (!ret.Result)
			this.set(_oldValue);

		::logInfo("After change \'Randomized Stats - Chance\': Changed old value: " + _oldValue + " to new value: " + this.getValue());
	    ::Nggh_MagicConcept.RandomizedStatsMode.Chance = ret.Value;
	});

	//- option
	local min = page.addStringSetting("randomize_stats_min", ::Nggh_MagicConcept.RandomizedStatsMode.Min.tostring(), ::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text39);
	min.setDescription(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text40, ::Const.UI.Color.NegativeValue));
	min.setPersistence(true);
	min.addAfterChangeCallback(function (_oldValue)
	{
		if (this.getValue() == _oldValue) return;
		local ret = tools.processIntegerInput(this.getValue(), _oldValue);

		if (!ret.Result)
			this.set(_oldValue);

		::logInfo("After change \'Randomized Stats - Default Lower Limit\': Changed old value: " + _oldValue + " to new value: " + this.getValue());
	    ::Nggh_MagicConcept.RandomizedStatsMode.Min = ret.Value;
	});

	//- option
	local max = page.addStringSetting("randomize_stats_max", ::Nggh_MagicConcept.RandomizedStatsMode.Max.tostring(), ::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text41);
	max.setDescription(::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_modsettings.Text42, ::Const.UI.Color.NegativeValue));
	max.setPersistence(true);
	max.addAfterChangeCallback(function (_oldValue)
	{
		if (this.getValue() == _oldValue) return;
		local ret = tools.processIntegerInput(this.getValue(), _oldValue);

		if (!ret.Result)
			this.set(_oldValue);

		::logInfo("After change \'Randomized Stats - Default Upper Limit\': Changed old value: " + _oldValue + " to new value: " + this.getValue());
	    ::Nggh_MagicConcept.RandomizedStatsMode.Max = ret.Value;
	});

	delete ::Nggh_MagicConcept.mod_settings;
}