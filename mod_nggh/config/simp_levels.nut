if (!("Simp" in ::Const))
{
	::Const.Simp <- {};
}

::Const.Simp.MaximumLevel <- 10;
::Const.Simp.DefaultBonusValue <- 0.05;
::Const.Simp.DefaultBonusTooltipValue <- 5;

::Const.Simp.Bonuses <- [
	[/* Property */"",   /* Property Name */"",  /* Icon */"" ],
	["BraveryMult",          "Resolve",         "bravery"     ],
	["XPGainMult",           ::Nggh_MagicConcept.Strings.simp_levels.Text1, "xp_received" ],
	["InitiativeMult",       "Initiative",      "initiative"  ],
	["StaminaMult",          ::Nggh_MagicConcept.Strings.simp_levels.Text2,     "fatigue"     ],
	["BraveryMult",          "Resolve",         "bravery"     ],
	["HitpointsMult",        "Hitpoints",       "health"      ],
	["TotalAttackToHitMult", ::Nggh_MagicConcept.Strings.simp_levels.Text3,      "hitchance"   ],
	["DamageTotalMult",      ::Nggh_MagicConcept.Strings.simp_levels.Text4,   "damage_dealt"],
	["BraveryMult",          "Resolve",         "bravery"     ],
	["InitiativeMult",       "Initiative",      "initiative"  ],
];

::Const.Simp.SpecialBonuses <- [
	["DamageTotalMult",      ::Nggh_MagicConcept.Strings.simp_levels.Text4,   "damage_dealt",  5],
	[  "HitpointsMult",          "Hitpoints",         "health", 10]
]