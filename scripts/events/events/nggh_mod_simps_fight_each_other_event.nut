this.nggh_mod_simps_fight_each_other_event <- ::inherit("scripts/events/event", {
	m = {
		Hexe = null,
		Simp1 = null,
		Simp2 = null,
	},
	function create()
	{
		this.m.ID = "event.simps_fight_each_other";
		this.m.Title = ::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Title;
		this.m.Cooldown = 25.0 * ::World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = ::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Text10,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				/*
				{
					Text = "Quit this nonsense and get back to work.",
					function getResult( _event )
					{
						return 0;
					}

				},
				*/
				{
					Text = ::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Text1,
					function getResult( _event )
					{
						return "RejectAll";
					}

				},
				{
					Text = ::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Text2,
					function getResult( _event )
					{
						return "ChooseSimp1";
					}

				},
				{
					Text = ::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Text3,
					function getResult( _event )
					{
						return "ChooseSimp2";
					}

				},
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Simp1.getImagePath());
				this.Characters.push(_event.m.Simp2.getImagePath());
				local injuries = [
					{
						ID = "injury.crushed_finger",
						Threshold = 0.25,
						Script = "injury/crushed_finger_injury"
					},
					{
						ID = "injury.bruised_leg",
						Threshold = 0.25,
						Script = "injury/bruised_leg_injury"
					},
					{
						ID = "injury.broken_nose",
						Threshold = 0.25,
						Script = "injury/broken_nose_injury"
					},
					{
						ID = "injury.grazed_neck",
						Threshold = 0.25,
						Script = "injury/grazed_neck_injury"
					},
					{
						ID = "injury.stabbed_guts",
						Threshold = 0.5,
						Script = "injury/stabbed_guts_injury"
					},
					{
						ID = "injury.injured_shoulder",
						Threshold = 0.25,
						Script = "injury/injured_shoulder_injury"
					}
				];

				local injury = _event.m.Simp1.addInjury(injuries);
				this.List.push({
					id = 10,
					icon = injury.getIcon(),
					text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Tooltip1, _event.m.Simp1.getName(), injury.getNameOnly())
				});

				injury = _event.m.Simp2.addInjury(injuries);
				this.List.push({
					id = 10,
					icon = injury.getIcon(),
					text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Tooltip1, _event.m.Simp2.getName(), injury.getNameOnly())
				});
			}

		});
		this.m.Screens.push({
			ID = "ChooseSimp1",
			Text = ::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Text11,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Text4,
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Simp1.getImagePath());
				local up = _event.increaseSimpLevel(_event.m.Simp1);
				local down = _event.decreaseSimpLevel(_event.m.Simp2);

				if (up != null)
				{
					this.List.push({
						id = 10,
						icon = up.getIcon(),
						text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Tooltip2, _event.m.Simp1.getName())
					});
				}

				_event.m.Simp1.improveMood(1.0, ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Text5, _event.m.Hexe.getName()));
				
				this.List.push({
					id = 10,
					icon = ::Const.MoodStateIcon[_event.m.Simp1.getMoodState()],
					text = _event.m.Simp1.getName() + ::Const.MoodStateEvent[_event.m.Simp1.getMoodState()]
				});

				if (down != null)
				{
					this.List.push({
						id = 10,
						icon = down.getIcon(),
						text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Tooltip3, _event.m.Simp2.getName())
					});
				}

				_event.m.Simp2.worsenMood(2.5, ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Text6, _event.m.Hexe.getName()));

				this.List.push({
					id = 10,
					icon = ::Const.MoodStateIcon[_event.m.Simp2.getMoodState()],
					text = _event.m.Simp2.getName() + ::Const.MoodStateEvent[_event.m.Simp2.getMoodState()]
				});

				_event.m.Hexe.improveMood(1.0, ::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Text7);

				this.List.push({
					id = 10,
					icon = ::Const.MoodStateIcon[_event.m.Hexe.getMoodState()],
					text = _event.m.Hexe.getName() + ::Const.MoodStateEvent[_event.m.Hexe.getMoodState()]
				});
			}

		});
		this.m.Screens.push({
			ID = "ChooseSimp2",
			Text = ::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Text12,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Text4,
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Simp2.getImagePath());
				local up = _event.increaseSimpLevel(_event.m.Simp2);
				local down = _event.decreaseSimpLevel(_event.m.Simp1);

				if (up != null)
				{
					this.List.push({
						id = 10,
						icon = up.getIcon(),
						text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Tooltip2, _event.m.Simp2.getName())
					});
				}

				_event.m.Simp2.improveMood(1.0, ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Text5, _event.m.Hexe.getName()));
				
				this.List.push({
					id = 10,
					icon = ::Const.MoodStateIcon[_event.m.Simp2.getMoodState()],
					text = _event.m.Simp2.getName() + ::Const.MoodStateEvent[_event.m.Simp2.getMoodState()]
				});

				if (down != null)
				{
					this.List.push({
						id = 10,
						icon = down.getIcon(),
						text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Tooltip3, _event.m.Simp1.getName())
					});
				}

				_event.m.Simp1.worsenMood(2.5, ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Text6, _event.m.Hexe.getName()));

				this.List.push({
					id = 10,
					icon = ::Const.MoodStateIcon[_event.m.Simp1.getMoodState()],
					text = _event.m.Simp1.getName() + ::Const.MoodStateEvent[_event.m.Simp1.getMoodState()]
				});

				_event.m.Hexe.improveMood(1.0, ::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Text7);

				this.List.push({
					id = 10,
					icon = ::Const.MoodStateIcon[_event.m.Hexe.getMoodState()],
					text = _event.m.Hexe.getName() + ::Const.MoodStateEvent[_event.m.Hexe.getMoodState()]
				});
			}

		});
		this.m.Screens.push({
			ID = "RejectAll",
			Text = ::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Text13,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Text8,
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Hexe.getImagePath());
				local down;

				if (::Math.rand(1, 100) <= 50)
				{
					down = _event.decreaseSimpLevel(_event.m.Simp1);

					if (down != null)
					{
						this.List.push({
							id = 10,
							icon = down.getIcon(),
							text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Tooltip3, _event.m.Simp1.getName())
						});
					}

					_event.m.Simp1.worsenMood(2.5, ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Text6, _event.m.Hexe.getName()));
				}
				else 
				{
				    _event.m.Simp1.worsenMood(0.5, ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Text9, _event.m.Hexe.getName()));
				}

				this.List.push({
					id = 10,
					icon = ::Const.MoodStateIcon[_event.m.Simp1.getMoodState()],
					text = _event.m.Simp1.getName() + ::Const.MoodStateEvent[_event.m.Simp1.getMoodState()]
				});

				if (::Math.rand(1, 100) <= 50)
				{
					down = _event.decreaseSimpLevel(_event.m.Simp2);

					if (down != null)
					{
						this.List.push({
							id = 10,
							icon = down.getIcon(),
							text = ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Tooltip3, _event.m.Simp2.getName())
						});
					}

					_event.m.Simp2.worsenMood(2.5, ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Text6, _event.m.Hexe.getName()));
				}
				else 
				{
				    _event.m.Simp2.worsenMood(0.5, ::Nggh_MagicConcept.text(::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Text9, _event.m.Hexe.getName()));
				}

				this.List.push({
					id = 10,
					icon = ::Const.MoodStateIcon[_event.m.Simp2.getMoodState()],
					text = _event.m.Simp2.getName() + ::Const.MoodStateEvent[_event.m.Simp2.getMoodState()]
				});

				_event.m.Hexe.improveMood(1.0, ::Nggh_MagicConcept.Strings.nggh_mod_simps_fight_each_other_event.Text7);

				this.List.push({
					id = 10,
					icon = ::Const.MoodStateIcon[_event.m.Hexe.getMoodState()],
					text = _event.m.Hexe.getName() + ::Const.MoodStateEvent[_event.m.Hexe.getMoodState()]
				});
			}

		});
	}		

	function onUpdateScore()
	{
		local hasHexe = false;
		local simps = 0;

		foreach( bro in ::World.getPlayerRoster().getAll() )
		{
			if (bro.getFlags().has("Hexe"))
			{
				hasHexe = true;
				continue;
			}
			
			if (bro.getSkills().hasSkill("effects.simp"))
			{
				++simps;
				continue;
			}
		}

		if (!hasHexe || simps < 2)
			return;

		this.m.Score = simps * 10;
	}

	function onPrepare()
	{
		local hexen = [];
		local simps = [
			[],
			[],
			[],
			[],
			[]
		];

		foreach( bro in ::World.getPlayerRoster().getAll() )
		{
			if (bro.getFlags().has("Hexe"))
			{
				hexen.push(bro);
				continue;
			}
			
			local charm = bro.getSkills().getSkillByID("effects.simp");

			if (charm != null)
			{
				local lv = charm.getSimpLevel();

				if (lv > 3)
				{
					simps[4].push(bro);
				}
				else
				{
					simps[lv].push(bro);
				}
				
				continue;
			}
		}

		local candidates = [];
		this.m.Hexe = ::MSU.Array.rand(hexen);

		if (simps[0].len() > 0)
		{
			candidates.extend(simps[0]);
		}

		if (simps[1].len() > 0)
		{
			candidates.extend(simps[1]);
		}

		if (simps[2].len() > 0)
		{
			candidates.extend(simps[2]);
		}

		if (simps[3].len() > 0)
		{
			if (candidates.len() <= 10)
			{
				candidates.extend(simps[3]);
			}
			else if (::Math.rand(1, 100) <= 67)
			{
				candidates.extend(simps[3]);
			}
		}

		if (simps[4].len() > 0)
		{
			if (candidates.len() <= 10)
			{
				candidates.extend(simps[4]);
			}
			else if (::Math.rand(1, 100) <= 34)
			{
				candidates.extend(simps[4]);
			}
		}

		local r = ::Math.rand(0, candidates.len() - 1);
		this.m.Simp1 = candidates[r];
		candidates.remove(r);

		this.m.Simp2 = ::MSU.Array.rand(candidates);
	}

	function increaseSimpLevel( _bro )
	{
		local charm = _bro.getSkills().getSkillByID("effects.simp");
		charm.gainSimpLevel();
		return charm;
	}

	function decreaseSimpLevel( _bro )
	{
		local charm = _bro.getSkills().getSkillByID("effects.simp");
		charm.loseSimpLevel();
		return charm;
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"hexe",
			this.m.Hexe.getName()
		]);
		_vars.push([
			"randomsimp1",
			this.m.Simp1 != null ? this.m.Simp1.getName() : ""
		]);
		_vars.push([
			"randomsimp2",
			this.m.Simp2 != null ? this.m.Simp2.getName() : ""
		]);
	}

	function onClear()
	{
		this.m.Hexe = null;
		this.m.Simp1 = null;
		this.m.Simp2 = null;
	}

});

