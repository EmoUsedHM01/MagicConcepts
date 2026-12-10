::Nggh_MagicConcept.HooksMod.hook("scripts/contracts/contracts/legend_hunting_coven_leader_contract", function(q) 
{
	q.createStates = @(__original) function()
	{
		__original();

		foreach(i, state in m.States)
		{
			if (state.ID == "Offer")
			{
				state.countHexe <- function()
				{
					if (::Const.GoodMoralReputaions.find(::World.Assets.getMoralReputationAsText()) != null)
						return 999;

					if (::Const.GoodOrigins.find(::World.Assets.getOrigin().getID()) != null)
						return 999;

					local count = 0;
					foreach( bro in ::World.getPlayerRoster().getAll() )
					{
						if (bro.getFlags().has("isBonus") && bro.getSkills().hasSkill("background.hexe"))
							++count;
					}

					return count;
				};
				state.end = function()
				{
					::World.Assets.addMoney(this.Contract.m.Payment.getInAdvance());
					local r = ::Math.rand(1, 100);
					local hexeCount = this.countHexe();

					if (::World.Assets.getOrigin().getID() == "scenario.hexe")
					{
						if (hexeCount < ::Nggh_MagicConcept.Mod.ModSettings.getSetting("hired_hexe_num_max").getValue() * 3 && r <= ::Nggh_MagicConcept.ChanceToHireHexe * 3 * 2)
							this.Flags.set("IsHiringHexe", true);
						else if (r <= 20)
							this.Flags.set("IsSpiderQueen", true);
						else if (r <= 37)
							this.Flags.set("IsEnchantedVillager", true);
						else if (r <= 60)
							this.Flags.set("IsSinisterDeal", true);
					}
					else
					{
						if (hexeCount < ::Nggh_MagicConcept.Mod.ModSettings.getSetting("hired_hexe_num_max").getValue() && r <= ::Nggh_MagicConcept.ChanceToHireHexe * 2)
							this.Flags.set("IsHiringHexe", true);
						else if (r <= 20)
							this.Flags.set("IsSpiderQueen", true);
						else if (r <= 20)
							this.Flags.set("IsCurse", true);
						else if (r <= 35)
							this.Flags.set("IsEnchantedVillager", true);
						else if (r <= 50)
							this.Flags.set("IsSinisterDeal", true);
					}

					this.Flags.set("StartTime", ::Time.getVirtualTimeF());
					this.Flags.set("Delay", ::Math.rand(10, 30) * 1.0);
					local envoy = ::World.getGuestRoster().create("scripts/entity/tactical/humans/firstborn");
					// Legends took the gear out of the firstborn script and hands it out here instead
					envoy.getItems().equip(::Legends.Items.pickArmor([
						[1, ::Legends.Armor.Standard.linen_tunic]
					]));
					envoy.getItems().equip(::Legends.Items.pickHelmet([
						[1, ::Legends.Helmet.Standard.feathered_hat],
						[3, ::Legends.Helmet.None]
					]));
					envoy.setName(this.Flags.get("ProtecteeName"));
					envoy.setTitle("");
					envoy.setFaction(1);
					this.Flags.set("ProtecteeID", envoy.getID());
					this.Contract.m.Home.setLastSpawnTimeToNow();
					this.Contract.setScreen("Overview");
					::World.Contracts.setActiveContract(this.Contract);
				};
			}
			else if (state.ID == "Running")
			{
				state.update = function()
				{
					if (!this.Contract.isPlayerNear(this.Contract.getHome(), 600))
						this.Flags.set("IsFail2", true);

					if (this.Flags.has("IsFail1") || ::World.getGuestRoster().getSize() == 0)
					{
						this.Contract.setScreen("Failure1");
						::World.Contracts.showActiveContract();
					}
					else if (this.Flags.has("IsFail2"))
					{
						this.Contract.setScreen("Failure2");
						::World.Contracts.showActiveContract();
					}
					else if (this.Flags.has("IsVictory"))
					{
						if (this.Flags.get("IsCurse"))
						{
							local candidates = [];

							foreach( bro in ::World.getPlayerRoster().getAll() )
							{
								if (bro.getSkills().hasSkill("trait.superstitious"))
									candidates.push(bro);
							}

							if (candidates.len() == 0)
								this.Contract.setScreen("Success");
							else
							{
								this.Contract.m.Dude = ::MSU.Array.rand(candidates);
								this.Contract.setScreen("Curse");
							}
						}
						else if (this.Flags.get("IsEnchantedVillager"))
							this.Contract.setScreen("EnchantedVillager");
						else
							this.Contract.setScreen("Success");

						::World.Contracts.showActiveContract();
					}
					else if (!this.TempFlags.has("IsEncounterShown") && this.Flags.get("StartTime") + this.Flags.get("Delay") <= ::Time.getVirtualTimeF())
					{
						this.TempFlags.set("IsEncounterShown", true);

						if (this.Flags.get("IsHiringHexe") && ::World.getPlayerRoster().getSize() < ::World.Assets.getBrothersMax())
							this.Contract.setScreen("HiringHexe");
						else if (this.Flags.get("IsSpiderQueen"))
							this.Contract.setScreen("SpiderQueen");
						else if (this.Flags.get("IsSinisterDeal") && ::World.Assets.getStash().hasEmptySlot())
							this.Contract.setScreen("SinisterDeal");
						else
							this.Contract.setScreen("Encounter");

						::World.Contracts.showActiveContract();
					}
					else if (!this.Flags.get("IsBanterShown") && ::Math.rand(1, 1000) <= 1 && this.Flags.get("StartTime") + 6.0 <= ::Time.getVirtualTimeF())
					{
						this.Flags.set("IsBanterShown", true);
						this.Contract.setScreen("Banter");
						::World.Contracts.showActiveContract();
					}	
				}
			}
		}
	}

	q.createScreens = @(__original) function()
	{
		__original();

		foreach(i, screen in this.m.Screens)
		{
			if (screen.ID == "SinisterDeal")
			{
				screen.Text = ::Nggh_MagicConcept.Strings.legend_hunting_coven_leader_contract.Text10;
				screen.start <- function()
				{
					if (::World.getPlayerRoster().getSize() < ::World.Assets.getBrothersMax())
					{
						this.Options.push({
							Text = ::Nggh_MagicConcept.Strings.legend_hunting_coven_leader_contract.Text1,
							function getResult()
							{
								return "SinisterDealCharmedSlave";
							}
						});
					}
				};
			}
		}

		this.m.Screens.push({
			ID = "SinisterDealCharmedSlave",
			Title = ::Nggh_MagicConcept.Strings.legend_hunting_coven_leader_contract.Title,
			Text = ::Nggh_MagicConcept.Strings.legend_hunting_coven_leader_contract.Text11,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::Nggh_MagicConcept.Strings.legend_hunting_coven_leader_contract.Text2,
					function getResult()
					{
						::World.Assets.addBusinessReputation(::Const.World.Assets.ReputationOnContractBetrayal);
						::World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation(::Const.World.Assets.RelationCivilianContractFail * 2, ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.legend_hunting_coven_leader_contract.Text3, this.Contract.getEmployer().getName()));
						::World.Contracts.finishActiveContract(true);
						return;
					}

				}
			],
			function start()
			{
				local roster = ::World.getPlayerRoster();
				local r = ::MSU.Array.rand(::Const.CharmedListSpecialContract);
				local entity = roster.create("scripts/entity/tactical/player_beast/" + r);
				entity.worsenMood(1.0, ::Nggh_MagicConcept.Strings.legend_hunting_coven_leader_contract.Text4);
				entity.setStartValuesEx();
				entity.onHired();

				this.Characters.push(entity.getImagePath());
				this.List.push({
					id = 10,
					icon = entity.getBackground().getIcon(),
					text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.legend_hunting_coven_leader_contract.Tooltip, entity.getName())
				});
			}

		});
		this.m.Screens.push({
			ID = "HiringHexe",
			Title = ::Nggh_MagicConcept.Strings.legend_hunting_coven_leader_contract.Title,
			Text = ::Nggh_MagicConcept.Strings.legend_hunting_coven_leader_contract.Text12,
			Image = "",
			List = [],
			Options = [
				{
					Text = ::Nggh_MagicConcept.Strings.legend_hunting_coven_leader_contract.Text5,
					function getResult()
					{
						local p = ::World.State.getLocalCombatProperties(::World.State.getPlayer().getPos());
						p.CombatID = "Hexen";
						p.Entities = [];
						p.Music = ::Const.Music.CivilianTracks;
						p.PlayerDeploymentType = ::Const.Tactical.DeploymentType.Line;
						p.EnemyDeploymentType = ::Const.Tactical.DeploymentType.Line;
						::Const.World.Common.addUnitsToCombat(p.Entities, ::Const.World.Spawn.HexenAndNoSpiders, 100 * this.Contract.getDifficultyMult() * this.Contract.getScaledDifficultyMult(), ::World.FactionManager.getFactionOfType(::Const.FactionType.Beasts).getID());
						::World.Contracts.startScriptedCombat(p, false, true, true);
						return 0;
					}

				},
				{
					Text = ::Nggh_MagicConcept.Strings.legend_hunting_coven_leader_contract.Text6,
					function getResult()
					{
						return "SinisterDealHireHexe";
					}
				}
			],
		});
		this.m.Screens.push({
			ID = "SinisterDealHireHexe",
			Title = ::Nggh_MagicConcept.Strings.legend_hunting_coven_leader_contract.Title,
			Text = ::Nggh_MagicConcept.Strings.legend_hunting_coven_leader_contract.Text13,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::Nggh_MagicConcept.Strings.legend_hunting_coven_leader_contract.Text7,
					function getResult()
					{
						::World.Assets.addBusinessReputation(::Const.World.Assets.ReputationOnContractBetrayal);
						::World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation(::Const.World.Assets.RelationCivilianContractFail * 2, ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.legend_hunting_coven_leader_contract.Text3, this.Contract.getEmployer().getName()));
						::World.Contracts.finishActiveContract(true);
						return;
					}

				}
			],
			function start()
			{
				local roster = ::World.getPlayerRoster();
				local hexe = roster.create("scripts/entity/tactical/player");
				hexe.setStartValuesEx(["nggh_mod_hexe_regular_background"]);
				hexe.getBackground().buildDescription(true);
				hexe.onHired();

				this.Characters.push(hexe.getImagePath());
				this.List.push({
					id = 10,
					icon = hexe.getBackground().getIcon(),
					text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.legend_hunting_coven_leader_contract.Tooltip, hexe.getName())
				});

				foreach ( _bro in roster.getAll() )
				{
					if (_bro.getSkills().hasSkill("effects.simp"))
					{
						continue;
					}

					if (::Const.WitchHaters.find(_bro.getBackground().getID()) == null)
					{
						continue;
					}

					_bro.worsenMood(2.0, ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.legend_hunting_coven_leader_contract.Text8, ::World.Assets.getName()));
					_bro.worsenMood(2.0, ::Nggh_MagicConcept.Strings.legend_hunting_coven_leader_contract.Text9);

					if (_bro.getMoodState() < ::Const.MoodState.Neutral)
					{
						this.List.push({
							id = 10,
							icon = ::Const.MoodStateIcon[_bro.getMoodState()],
							text = _bro.getName() + ::Const.MoodStateEvent[_bro.getMoodState()]
						});
					}
				}
			}

		});

	}

	q.onIsValid = @(__original) function()
	{
		foreach( bro in ::World.getPlayerRoster().getAll() )
		{
			if (bro.getLevel() >= 20 && bro.getSkills().hasSkill("perk.mastery_charm"))
				return true;
		}

		return __original();
	}
	
});