this.nggh_mod_luft_intro_event <- ::inherit("scripts/events/event", {
	m = {
		Luft = null,
		Foods = [],
		Food = null,
		Index = 0,
		DiscordMembers = [],
		DiscordMember = null,
		Weapon = null,
		IsReceivedBuff = false,
		HasPet = false,
		HasGivenWeapon = false,
		HasMeal = false,
		HasNewPerks = null,
	},
	function create()
	{
		this.m.ID = "event.luft_scenario_intro";
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text42,
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [],
			function start( _event )
			{
				this.Banner = "ui/banners/" + ::World.Assets.getBanner() + "s.png";

				if (_event.m.Luft != null)
				{
					this.Characters.push(_event.m.Luft.getImagePath());
				}

				if (!_event.m.HasPet)
				{
					if (::Math.rand(1, 100) <= 50)
					{
						this.Options.push({
							Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text1,
							function getResult( _event )
							{
								return "Pet1";
							}

						});
					}
					else
					{
						this.Options.push({
							Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text2,
							function getResult( _event )
							{
								return "Pet2";
							}

						});
					}

					if (::Math.rand(1, 100) <= 40)
					{
						this.Options.push({
							Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text3,
							function getResult( _event )
							{
								return "Tips";
							}

						});
					}
				}

				if (_event.m.Index == 0)
				{
					_event.m.Index = ::Math.rand(1, 2);
				}

				if (!_event.m.HasMeal)
				{
					if (_event.m.Index == 1)
					{
						this.Options.push({
							Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text4,
							function getResult( _event )
							{
								return "EatDiscordMember";
							}

						});
					}
					else 
					{
					    this.Options.push({
							Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text5,
							function getResult( _event )
							{
								return "Eat";
							}

						});
					}
				}

				/*
				if (!_event.m.HasNewPerks)
				{
					this.Options.push({
						Text = "You must learn to know .....",
						function getResult( _event )
						{
							return "PerkGroups";
						}

					});
				}
				*/

				if (_event.m.HasMeal || _event.m.HasNewPerks || _event.m.HasPet)
				{
					this.Options.push({
						Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text6,
						function getResult( _event )
						{
							return 0;
						}

					});
				}
			}

		});

		this.m.Screens.push({
			ID = "PerkGroups",
			Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text43,
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text7,
					function getResult( _event )
					{	
						local exclude = [];

						while (exclude.len() < 3)
						{
							local new = ::Const.Perks.MeleeWeaponTrees.getRandom(exclude);
							exclude.push(new.ID);
							_event.m.Luft.getBackground().addPerkGroup(new.Tree);
						}

						_event.m.Weapon = ::new("scripts/items/weapons/" + ::MSU.Array.rand([
							"wooden_stick",
							"wooden_flail",
							"legend_staff",
							"shortsword",
							"scramasax",
							"militia_spear",
							"hand_axe"
						]));
						_event.m.Luft.getItems().equip(_event.m.Weapon);

						if (::Is_PTR_Exist)
						{
							_event.m.Luft.getBackground().addPerkGroup(::Math.rand(1, 2) == 1 ? ::Const.Perks.OneHandedTree.Tree : ::Const.Perks.TwoHandedTree.Tree);
						}

						return "A";
					}

				},
				{
					Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text8,
					function getResult( _event )
					{
						_event.m.Luft.getBackground().addPerkGroup(::Const.Perks.BowTree.Tree);
						_event.m.Luft.getBackground().addPerkGroup(::Const.Perks.CrossbowTree.Tree);
						_event.m.Luft.getBackground().addPerk(::Const.Perks.PerkDefs.QuickHands, 1);
						_event.m.Luft.getTalents()[::Const.Attributes.RangedSkill] = 3;
						_event.m.Luft.m.Attributes = [];
						_event.m.Luft.fillAttributeLevelUpValues(::Const.XP.MaxLevelWithPerkpoints - 1);

						local choose = ::MSU.Array.rand([
							["short_bow", "quiver_of_arrows"],
							["light_crossbow", "quiver_of_bolts"],
						]);
						_event.m.Weapon = ::new("scripts/items/weapons/" + choose[0]);
						_event.m.Luft.getItems().equip(_event.m.Weapon);
						_event.m.Luft.getItems().equip(::new("scripts/items/ammo/" + choose[1]));

						if (::Is_PTR_Exist)
						{
							_event.m.Luft.getBackground().addPerkGroup(::Const.Perks.RangedTree.Tree);
						}

						return "A";
					}

				},
				{
					Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text9,
					function getResult( _event )
					{
						_event.m.Luft.getBackground().addPerkGroup(::Const.Perks.SlingTree.Tree);
						_event.m.Luft.getBackground().addPerkGroup(::Const.Perks.ThrowingTree.Tree);
						_event.m.Luft.getBackground().addPerk(::Const.Perks.PerkDefs.QuickHands, 1);
						_event.m.Luft.getTalents()[::Const.Attributes.RangedSkill] = 2;
						_event.m.Luft.m.Attributes = [];
						_event.m.Luft.fillAttributeLevelUpValues(::Const.XP.MaxLevelWithPerkpoints - 1);
						_event.m.Weapon = ::new("scripts/items/weapons/legend_sturdy_sling");
						_event.m.Luft.getItems().equip(_event.m.Weapon);

						if (::Is_PTR_Exist)
						{
							_event.m.Luft.getBackground().addPerkGroup(::Const.Perks.RangedTree.Tree);
						}

						return "A";
					}

				},
				{
					Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text10,
					function getResult( _event )
					{
						_event.m.Luft.improveMood(1.0, ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text11);
						return "A";
					}

				}
			],
			function start( _event )
			{
				this.Banner = "ui/banners/" + ::World.Assets.getBanner() + "s.png";

				if (_event.m.Luft != null)
				{
					this.Characters.push(_event.m.Luft.getImagePath());
				}

				_event.m.HasNewPerks = true;
			}

		});

		this.m.Screens.push({
			ID = "Eat",
			Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text44,
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [],
			function start( _event )
			{
				this.Banner = "ui/banners/" + ::World.Assets.getBanner() + "s.png";

				if (_event.m.Luft != null)
				{
					this.Characters.push(_event.m.Luft.getImagePath());
				}

				foreach (i, food in _event.m.Foods ) 
				{
				   	this.Options.insert(0, {
				   		Index = i,
						Text = ::MSU.Array.rand([
							::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text12,
							::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text13,
							::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text14,
							::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text15,
							::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text16,
							::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text17
						]) + " [color=#bcad8c]" + food.getName() + "[/color]",

						function getResult( _event )
						{
							_event.m.Food = this.Index;
							return "E";
						}

					});
				}

				_event.m.HasMeal = true;
			}

		});

		this.m.Screens.push({
			ID = "EatDiscordMember",
			Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text45,
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [],
			function start( _event )
			{
				this.Banner = "ui/banners/" + ::World.Assets.getBanner() + "s.png";

				if (_event.m.Luft != null)
				{
					this.Characters.push(_event.m.Luft.getImagePath());
				}

				foreach (i, food in _event.m.DiscordMembers ) 
				{
				   	this.Options.insert(0, {
				   		Name = food,
						Text = ::MSU.Array.rand([
							::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text18,
							::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text19,
							::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text15,
							::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text20,
							::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text21
						]) + " [color=#bcad8c]" + food + "[/color]",
						
						function getResult( _event )
						{
							_event.m.DiscordMember = this.Name;
							return "EatDiscordMember2";
						}

					});
				}

				_event.m.HasMeal = true;
			}

		});

		this.m.Screens.push({
			ID = "EatDiscordMember2",
			Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text46,
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text22,
					function getResult( _event )
					{
						return "A";
					}

				}
			],
			function start( _event )
			{
				this.Banner = "ui/banners/" + ::World.Assets.getBanner() + "s.png";
				//this.Text = "[img]gfx/ui/events/event_12.png[/img]%SPEECH_START%I\'m so sorry, " + _event.m.DiscordMember + "! But you are so tasty, i wish there are two of you for me to enjoy more.%SPEECH_OFF%";
				
				if (_event.m.Luft != null)
				{
					this.Characters.push(_event.m.Luft.getImagePath());
				}

				local def;

				switch (_event.m.DiscordMember)
				{
				case "Poss":
					def = ::Const.Perks.PerkDefObjects[::Const.Perks.PerkDefs.NggHMiscChampion];
					::World.Assets.getOrigin().addScenarioPerk(_event.m.Luft.getBackground(), ::Const.Perks.PerkDefs.NggHMiscChampion, 6);
					break;

				case "MuffledMagda":
					def = ::Legends.Professions.ProfessionDefObjects[::Legends.Profession.LegendTraining];
					::Nggh_MagicConcept.addProfession(_event.m.Luft.getBackground(), ::Legends.Profession.LegendTraining);
					break;

				case ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text41:
					def = ::Legends.Professions.ProfessionDefObjects[::Legends.Profession.LegendFavouredEnemyBeast];
					::Nggh_MagicConcept.addProfession(_event.m.Luft.getBackground(), ::Legends.Profession.LegendFavouredEnemyBeast);
					break;

				case "Necro":
					def = ::Const.Perks.PerkDefObjects[::Const.Perks.PerkDefs.NggHAlpShadowCopy];
					::World.Assets.getOrigin().addScenarioPerk(_event.m.Luft.getBackground(), ::Const.Perks.PerkDefs.NggHAlpShadowCopy, 5);
					break;

				case "LordMidas":
					local talent = ::Is_PTR_Exist ? ::Const.Perks.PerkDefs.PTRDiscoveredTalent : ::Const.Perks.PerkDefs.Student;
					def = ::Const.Perks.PerkDefObjects[talent];
					::World.Assets.getOrigin().addScenarioPerk(_event.m.Luft.getBackground(), talent, 3);
					break;

				case "Enduriel":
					def = ::Legends.Professions.ProfessionDefObjects[::Legends.Profession.LegendSkillfulStacking];
					::Nggh_MagicConcept.addProfession(_event.m.Luft.getBackground(), ::Legends.Profession.LegendSkillfulStacking);
					break;

				case "TaroEld":
					def = ::Const.Perks.PerkDefObjects[::Const.Perks.PerkDefs.HoldOut];
					::World.Assets.getOrigin().addScenarioPerk(_event.m.Luft.getBackground(), ::Const.Perks.PerkDefs.HoldOut, 1);

					local trait = ::new("scripts/skills/traits/strong_trait");
					_event.m.Luft.getSkills().add(trait);
					this.List.push({
						id = 10,
						icon = trait.getIcon(),
						text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip1, _event.m.Luft.getName(), trait.getName())
					});
					break;

				case "Uberbagel":
					if (::Is_PTR_Exist)
					{
						def = ::Const.Perks.PerkDefObjects[::Const.Perks.PerkDefs.PTRRisingStar];
						::World.Assets.getOrigin().addScenarioPerk(_event.m.Luft.getBackground(), ::Const.Perks.PerkDefs.PTRRisingStar, 6);
					}
					else 
					{
						def = ::Const.Perks.PerkDefObjects[::Const.Perks.PerkDefs.Gifted];
						::World.Assets.getOrigin().addScenarioPerk(_event.m.Luft.getBackground(), ::Const.Perks.PerkDefs.Gifted, 2);
					}
					break;
				
				case "Wuxiangjinxing":
					def = ::Const.Perks.PerkDefObjects[::Const.Perks.PerkDefs.LegendPackLeader];
					::World.Assets.getOrigin().addScenarioPerk(_event.m.Luft.getBackground(), ::Const.Perks.PerkDefs.LegendPackLeader, 5);
					break;
				}

				this.List.push({
					id = 10,
					icon = def.Icon,
					text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip2, _event.m.Luft.getName(), def.Name)
				});
				
				this.List.insert(0, {
					id = 10,
					icon = ::Const.MoodStateIcon[_event.m.Luft.getMoodState()],
					text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip3, _event.m.Luft.getName())
				});
			}

		});

		this.m.Screens.push({
			ID = "Weapons",
			Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text47,
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [],
			function start( _event )
			{
				this.Banner = "ui/banners/" + ::World.Assets.getBanner() + "s.png";

				if (_event.m.Luft != null)
				{
					this.Characters.push(_event.m.Luft.getImagePath());
				}

				if (_event.m.Weapon != null)
				{
					this.List.push({
						id = 10,
						icon = "ui/items/" + _event.m.Weapon.getIcon(),
						text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip4, _event.m.Luft.getName(), _event.m.Weapon.getName())
					});
				}

				if (_event.m.HasGivenWeapon)
				{
					this.Options.push({
						Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text23,
						function getResult( _event )
						{
							return "A";
						}

					});

					if (_event.m.Weapon == null)
					{
						_event.m.Luft.worsenMood(0.5, ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text24);

						this.List.push({
							id = 10,
							icon = ::Const.MoodStateIcon[_event.m.Luft.getMoodState()],
							text = _event.m.Luft.getName() + ::Const.MoodStateEvent[_event.m.Luft.getMoodState()]
						});
					}
				}
				else 
				{
				    this.Options.extend([
					    {
							Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text25,
							function getResult( _event )
							{
							
								return "Weapons";
							}

						},
						{
							Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text26,
							function getResult( _event )
							{
								_event.m.Weapon = ::new("scripts/items/weapons/legend_staff");
								_event.m.Luft.getItems().equip(_event.m.Weapon);
								return "Weapons";
							}

						},
						{
							Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text27,
							function getResult( _event )
							{
								_event.m.Weapon = ::new("scripts/items/weapons/militia_spear");
								_event.m.Luft.getItems().equip(_event.m.Weapon);
								return "Weapons";
							}

						},
						{
							Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text28,
							function getResult( _event )
							{
								

								return "Weapons";
							}

						},
						{
							Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text29,
							function getResult( _event )
							{
								_event.m.Weapon = ::new("scripts/items/weapons/wooden_flail");
								_event.m.Luft.getItems().equip(_event.m.Weapon);
								return "Weapons";
							}

						},
						{
							Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text30,
							function getResult( _event )
							{
								return "Weapons";
							}

						},
					]);

					_event.m.HasGivenWeapon = true;
				}
			}

		});

		this.m.Screens.push({
			ID = "Pet1",
			Text = "[img]gfx/ui/events/event_69.png[/img]",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text31,
					function getResult( _event )
					{
						_event.m.HasPet = true;
						return "A";
					}

				},
			],
			function start( _event )
			{
				this.Banner = "ui/banners/" + ::World.Assets.getBanner() + "s.png";

				if (_event.m.Luft != null)
				{
					this.Characters.push(_event.m.Luft.getImagePath());
				}

				_event.m.Luft.improveMood(4.0, ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text32);
				_event.m.Luft.addXP(100, false);
				
				this.List.push({
					id = 10,
					icon = ::Const.MoodStateIcon[_event.m.Luft.getMoodState()],
					text = _event.m.Luft.getName() + ::Const.MoodStateEvent[_event.m.Luft.getMoodState()]
				});
				this.List.push({
					id = 17,
					icon = "ui/icons/xp_received.png",
					text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip5, _event.m.Luft.getName(), ::Const.UI.Color.PositiveEventValue)
				});
			}

		});

		this.m.Screens.push({
			ID = "Pet2",
			Text = "[img]gfx/ui/events/event_85.png[/img]",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text33,
					function getResult( _event )
					{
						_event.m.HasPet = true;
						return "A";
					}

				}
			],
			function start( _event )
			{
				this.Banner = "ui/banners/" + ::World.Assets.getBanner() + "s.png";

				if (_event.m.Luft != null)
				{
					this.Characters.push(_event.m.Luft.getImagePath());
				}

				_event.m.Luft.improveMood(0.5, ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text34);
				_event.m.Luft.addXP(250, false);
				
				this.List.push({
					id = 10,
					icon = ::Const.MoodStateIcon[_event.m.Luft.getMoodState()],
					text = _event.m.Luft.getName() + ::Const.MoodStateEvent[_event.m.Luft.getMoodState()]
				});
				this.List.push({
					id = 17,
					icon = "ui/icons/xp_received.png",
					text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip5, _event.m.Luft.getName(), ::Const.UI.Color.PositiveEventValue)
				});
			}

		});

		this.m.Screens.push({
			ID = "Tips",
			Text =  "",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text35,
					function getResult( _event )
					{
						return "Tips";
					}

				},
				{
					Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text36,
					function getResult( _event )
					{
						return "A";
					}

				},
			],
			function start( _event )
			{
				this.Text = "[img]gfx/ui/events/event_40.png[/img]{";

				foreach (tip in ::Const.LuftTips)
				{
					this.Text += ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text37, tip);
				}

				this.Text += "}";
				this.Banner = "ui/banners/" + ::World.Assets.getBanner() + "s.png";

				if (_event.m.Luft != null)
				{
					this.Characters.push(_event.m.Luft.getImagePath());
				}

				if (!_event.m.IsReceivedBuff)
				{
					_event.m.Luft.improveMood(0.5, ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text38);
					_event.m.Luft.getBaseProperties().Bravery += 5;
					_event.m.Luft.getSkills().update();
					_event.m.IsReceivedBuff = true;
					_event.m.HasPet = true;
					
					this.List.extend([
						{
							id = 10,
							icon = ::Const.MoodStateIcon[_event.m.Luft.getMoodState()],
							text = _event.m.Luft.getName() + ::Const.MoodStateEvent[_event.m.Luft.getMoodState()]
						},
						{
							id = 17,
							icon = "ui/icons/bravery.png",
							text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip6, _event.m.Luft.getName(), ::Const.UI.Color.PositiveEventValue)
						}
					]);
				}
			}

		});

		this.m.Screens.push({
			ID = "E",
			Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text48,
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [],
			function start( _event )
			{
				this.Banner = "ui/banners/" + ::World.Assets.getBanner() + "s.png";
				local option_text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Option_text1;
				local isTrolled = false;
				local food = _event.m.Foods[_event.m.Food];
				_event.m.Luft.improveMood(0.5, ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text39);
				_event.m.Luft.grow(true);

				local size = 9990 + _event.m.Luft.getSize();
				::World.Flags.set("looks", size);
				::World.Assets.updateLook(size);

				if (_event.m.Luft != null)
				{
					this.Characters.push(_event.m.Luft.getImagePath());
				}

				switch (food.getID()) 
				{
				case "supplies.black_marsh_stew":
					_event.m.Luft.getBaseProperties().Stamina += 5;
					_event.m.Luft.getBaseProperties().MeleeDefense += 3;
					this.List.extend([
						{
							id = 17,
							icon = "ui/icons/fatigue.png",
							text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip7, _event.m.Luft.getName(), ::Const.UI.Color.PositiveEventValue)
						},
						{
							id = 17,
							icon = "ui/icons/melee_skill.png",
							text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip8, _event.m.Luft.getName(), ::Const.UI.Color.PositiveEventValue)
						},
					]);
					break;

				case "supplies.dried_lamb":
					_event.m.Luft.getBaseProperties().RangedSkill += 5;
					_event.m.Luft.getBaseProperties().RangedDefense += 5;
					this.List.extend([
						{
							id = 17,
							icon = "ui/icons/ranged_skill.png",
							text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip9, _event.m.Luft.getName(), ::Const.UI.Color.PositiveEventValue)
						},
						{
							id = 17,
							icon = "ui/icons/ranged_defense.png",
							text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip10, _event.m.Luft.getName(), ::Const.UI.Color.PositiveEventValue)
						},
					]);
					break;

				case "supplies.pickled_mushrooms_item":
					_event.m.Luft.getBaseProperties().Initiative += 5;
					_event.m.Luft.getBaseProperties().Bravery += 3;
					this.List.extend([
						{
							id = 17,
							icon = "ui/icons/initiative.png",
							text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip11, _event.m.Luft.getName(), ::Const.UI.Color.PositiveEventValue)
						},
						{
							id = 17,
							icon = "ui/icons/bravery.png",
							text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip12, _event.m.Luft.getName(), ::Const.UI.Color.PositiveEventValue)
						},
					]);
					break;

				case "supplies.fermented_unhold_heart":
					_event.m.Luft.getBaseProperties().Stamina += 5;
					_event.m.Luft.getBaseProperties().Bravery += 3;
					this.List.extend([
						{
							id = 17,
							icon = "ui/icons/fatigue.png",
							text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip7, _event.m.Luft.getName(), ::Const.UI.Color.PositiveEventValue)
						},
						{
							id = 17,
							icon = "ui/icons/bravery.png",
							text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip12, _event.m.Luft.getName(), ::Const.UI.Color.PositiveEventValue)
						},
					]);
					break;

				case "supplies.legend_yummy_sausages":
					_event.m.Luft.getBaseProperties().Hitpoints += 5;
					_event.m.Luft.getBaseProperties().MeleeSkill += 3;
					this.List.extend([
						{
							id = 17,
							icon = "ui/icons/health.png",
							text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip13, _event.m.Luft.getName(), ::Const.UI.Color.PositiveEventValue)
						},
						{
							id = 17,
							icon = "ui/icons/melee_skill.png",
							text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip8, _event.m.Luft.getName(), ::Const.UI.Color.PositiveEventValue)
						},
					]);
					break;
				
				case "supplies.goat_cheese":
					_event.m.Luft.getBaseProperties().Hitpoints += 5;
					_event.m.Luft.getBaseProperties().Bravery += 2;
					this.List.extend([
						{
							id = 17,
							icon = "ui/icons/health.png",
							text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip13, _event.m.Luft.getName(), ::Const.UI.Color.PositiveEventValue)
						},
						{
							id = 17,
							icon = "ui/icons/bravery.png",
							text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip14, _event.m.Luft.getName(), ::Const.UI.Color.PositiveEventValue)
						},
					]);
					break;

				case "supplies.legend_pie":
					_event.m.Luft.getBaseProperties().Hitpoints += 5;
					_event.m.Luft.getBaseProperties().Stamina += 5;
					this.List.extend([
						{
							id = 17,
							icon = "ui/icons/health.png",
							text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip13, _event.m.Luft.getName(), ::Const.UI.Color.PositiveEventValue)
						},
						{
							id = 17,
							icon = "ui/icons/fatigue.png",
							text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip15, _event.m.Luft.getName(), ::Const.UI.Color.PositiveEventValue)
						},
					]);
					break;

				case "supplies.strange_meat":
					this.Text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text49;
					option_text = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Option_text2;
					isTrolled = true;
					_event.m.Luft.getBaseProperties().Hitpoints += 2;
					_event.m.Luft.getBaseProperties().Bravery += 2;
					_event.m.Luft.getBaseProperties().Stamina += 2;
					_event.m.Luft.getBaseProperties().Initiative += 2;
					_event.m.Luft.getBaseProperties().MeleeSkill += 2;
					_event.m.Luft.getBaseProperties().RangedSkill += 2;
					_event.m.Luft.getBaseProperties().MeleeDefense += 2;
					_event.m.Luft.getBaseProperties().RangedDefense += 2;
					this.List.extend([
						{
							id = 17,
							icon = "ui/icons/health.png",
							text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip16, _event.m.Luft.getName(), ::Const.UI.Color.PositiveEventValue)
						},
						{
							id = 17,
							icon = "ui/icons/bravery.png",
							text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip14, _event.m.Luft.getName(), ::Const.UI.Color.PositiveEventValue)
						},
						{
							id = 17,
							icon = "ui/icons/fatigue.png",
							text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip17, _event.m.Luft.getName(), ::Const.UI.Color.PositiveEventValue)
						},
						{
							id = 17,
							icon = "ui/icons/initiative.png",
							text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip18, _event.m.Luft.getName(), ::Const.UI.Color.PositiveEventValue)
						},
						{
							id = 17,
							icon = "ui/icons/melee_skill.png",
							text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip19, _event.m.Luft.getName(), ::Const.UI.Color.PositiveEventValue)
						},
						{
							id = 17,
							icon = "ui/icons/ranged_skill.png",
							text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip20, _event.m.Luft.getName(), ::Const.UI.Color.PositiveEventValue)
						},
						{
							id = 17,
							icon = "ui/icons/melee_defense.png",
							text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip21, _event.m.Luft.getName(), ::Const.UI.Color.PositiveEventValue)
						},
						{
							id = 17,
							icon = "ui/icons/ranged_defense.png",
							text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Tooltip22, _event.m.Luft.getName(), ::Const.UI.Color.PositiveEventValue)
						},
					]);
					break;
				}
				
				
				this.List.insert(0, {
					id = 10,
					icon = ::Const.MoodStateIcon[_event.m.Luft.getMoodState()],
					text = _event.m.Luft.getName() + ::Const.MoodStateEvent[_event.m.Luft.getMoodState()]
				});
				_event.m.Luft.getSkills().update();

				this.Options.insert(0, {
					Text = option_text,
					function getResult( _event )
					{
						if (isTrolled)
						{
							_event.m.Luft.worsenMood(2.0, ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text40);
						}

						return "A";
					}

				});

			}

		});
	}

	function onPrepare()
	{
		this.m.Title = ::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Title;
		
		foreach (b in ::World.getPlayerRoster().getAll())
		{
			if (b.getFlags().has("luft"))
			{
				this.m.Luft = b;
				break;
			}
		}

		local foods = [
			"strange_meat_item",
			"legend_pie_item",
			"goat_cheese_item",
			"legend_yummy_sausages",
			"fermented_unhold_heart_item",
			"pickled_mushrooms_item",
			"dried_lamb_item",
			"black_marsh_stew_item"
		];

		while (foods.len() > 5)
		{
			foods.remove(::Math.rand(0, foods.len() - 1));
		}

		foreach ( f in foods )
		{
			this.m.Foods.push(::new("scripts/items/supplies/" + f));
		}
		
		local foods = [
			"Enduriel",
			"TaroEld",
			"MuffledMagda",
			::Nggh_MagicConcept.Strings.nggh_mod_luft_intro_event.Text41,
			"Uberbagel",
			"Wuxiangjinxing",
			"Necro"
		];

		if (::Math.rand(1, 100) <= 25)
		{
			foods.push("Poss");
		}

		if (::Is_PTR_Exist)
		{
			foods.push("LordMidas");
		}

		while (foods.len() > 4)
		{
			foods.remove(::Math.rand(0, foods.len() - 1));
		}

		this.m.DiscordMembers.extend(foods);
	}

	function onPrepareVariables( _vars )
	{
	}

	function onUpdateScore()
	{
		return;
	}

	function onClear()
	{
		this.m.Luft = null;
		this.m.Food = null;
		this.m.IsReceivedBuff = false;
		this.m.Foods = [];
		this.m.Food = null;
		this.m.DiscordMembers = [];
		this.m.DiscordMember = null;
		this.m.Weapon = null;
		this.m.IsReceivedBuff = false;
		this.m.HasPet = false;
		this.m.HasGivenWeapon = false;
		this.m.HasMeal = false;
		this.m.HasNewPerks = null;
	}

});

