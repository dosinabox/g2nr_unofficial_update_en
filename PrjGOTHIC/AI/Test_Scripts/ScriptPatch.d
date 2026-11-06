
func void B_Build_Settings_Diag()
{
	Info_ClearChoices(StoryHelper_PatchSettings);
	Info_AddChoice(StoryHelper_PatchSettings,Dialog_Back,StoryHelper_PatchSettings_BACK);
	Info_AddChoice(StoryHelper_PatchSettings,"Change ice dragon magic",StoryHelper_IceDragonSpell);
	if(!C_MeleeWeaponsGivenToTraders())
	{
		if(ClassicMeleeWeaponsTraders == FALSE)
		{
			Info_AddChoice(StoryHelper_PatchSettings,"Enable the original assortment of melee weapons for sale",StoryHelper_ClassicMeleeWeaponsTraders);
		}
		else
		{
			Info_AddChoice(StoryHelper_PatchSettings,"Disable the original assortment of melee weapons for sale",StoryHelper_ClassicMeleeWeaponsTraders);
		};
	};
	if(FullNPCRemoval == FALSE)
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Enable full NPCs removal",StoryHelper_FullNPCRemoval);
	}
	else
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Disable full NPCs removal",StoryHelper_FullNPCRemoval);
	};
	if(AlternativeSmithing == FALSE)
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Enable Bennet's alternative smithing skills tree",StoryHelper_AlternativeSmithing);
	}
	else
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Disable Bennet's alternative smithing skills tree",StoryHelper_AlternativeSmithing);
	};
	if(EasyLowDexPickpocketDisabled == FALSE)
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Disable the reduced difficulty for thievery with low agility",StoryHelper_EasyLowDexPickpocket);
	}
	else
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Enable the reduced difficulty for thievery with low agility",StoryHelper_EasyLowDexPickpocket);
	};
	if(HardModeXPModifier == 0)
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Enable increased difficulty",StoryHelper_HardMode);
	}
	else
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Disable increased difficulty",StoryHelper_HardMode);
	};
	if(ClassicAlchemy == FALSE)
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Enable pre-addon G2 alchemy",StoryHelper_ClassicAlchemy);
	}
	else
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Disable pre-addon G2 alchemy",StoryHelper_ClassicAlchemy);
	};
	if(Helmets_Enabled == FALSE)
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Enable separate helmets and armors",StoryHelper_Helmets);
	}
	else
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Disable separate helmets and armors",StoryHelper_Helmets);
	};
	if(RavenIsDead == FALSE)
	{
		if(AddonDisabled == FALSE)
		{
			Info_AddChoice(StoryHelper_PatchSettings,"Enable walkthrough without addon",StoryHelper_Addon);
		}
		else
		{
			Info_AddChoice(StoryHelper_PatchSettings,"Disable walkthrough without addon",StoryHelper_Addon);
		};
	};
	if(GuildlessMode == FALSE)
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Enable walkthrough without guild",StoryHelper_Guildless);
	}
	else
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Disable walkthrough without guild",StoryHelper_Guildless);
	};
	if(!Npc_KnowsInfo(other,DIA_Coragon_GiveBook) && !Npc_KnowsInfo(other,DIA_Thorben_GiveBook))
	{
		if(ClassicLehmarBook == FALSE)
		{
			Info_AddChoice(StoryHelper_PatchSettings,"Enable Lehmar's book buyback from Thorben and Coragon",StoryHelper_LehmarBook);
		}
		else
		{
			Info_AddChoice(StoryHelper_PatchSettings,"Disable Lehmar's book buyback from Thorben and Coragon",StoryHelper_LehmarBook);
		};
	};
	if(Dont_Fix_Unlim == FALSE)
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Enable infinite steel and flasks from traders",StoryHelper_Unlimfix);
	}
	else
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Disable infinite steel and flasks from traders",StoryHelper_Unlimfix);
	};
	if(NpcWantToFlee == FALSE)
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Enable coward mode for humans and animals",StoryHelper_Flee);
	}
	else
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Disable coward mode for humans and animals",StoryHelper_Flee);
	};
	if(RandomGoblinBerries == FALSE)
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Enable random Goblin Berries from dead paladins",StoryHelper_GoblinBerries);
	}
	else
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Disable random Goblin Berries from dead paladins",StoryHelper_GoblinBerries);
	};
	if(RandomPepper == FALSE)
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Enable random Peppers from dead pirates",StoryHelper_Pepper);
	}
	else
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Disable random Peppers from dead pirates",StoryHelper_Pepper);
	};
	if(InfiniteApples == FALSE)
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Enable infinite apples from unconscious NPCs",StoryHelper_Apples);
	}
	else
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Disable infinite apples from unconscious NPCs",StoryHelper_Apples);
	};
	if(XP_Static == FALSE)
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Enable static XP",StoryHelper_XP);
	}
	else
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Disable static XP",StoryHelper_XP);
	};
	if(LP_Static == 0)
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Enable static learning costs",StoryHelper_LP);
	}
	else
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Disable static learning costs",StoryHelper_LP);
	};
	if(NoXPFromSummonedSkeletons == FALSE)
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Disable XP from infinite summoned skeletons",StoryHelper_Skeletons);
	}
	else
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Enable XP from infinite summoned skeletons",StoryHelper_Skeletons);
	};
	if(NewLogDisabled == FALSE)
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Disable quests titles when updating diary",StoryHelper_Log);
	}
	else
	{
		Info_AddChoice(StoryHelper_PatchSettings,"Enable quests titles when updating diary",StoryHelper_Log);
	};
	if(UnionActivated == FALSE)
	{
		if(IgnorePermBonuses == FALSE)
		{
			Info_AddChoice(StoryHelper_PatchSettings,"Enable ignore bonuses when learning attributes",StoryHelper_Bonuses);
		}
		else
		{
			Info_AddChoice(StoryHelper_PatchSettings,"Disable ignore bonuses when learning attributes",StoryHelper_Bonuses);
		};
		if(HonestLearnCostEnabled == FALSE)
		{
			Info_AddChoice(StoryHelper_PatchSettings,"Enable honest learn cost calculation",StoryHelper_HonestLearnCost);
		}
		else
		{
			Info_AddChoice(StoryHelper_PatchSettings,"Disable honest learn cost calculation",StoryHelper_HonestLearnCost);
		};
		if(TradersHaveLimitedAmmo == FALSE)
		{
			Info_AddChoice(StoryHelper_PatchSettings,"Enable arrows and bolts daily traders limit",StoryHelper_LimitedAmmo);
		}
		else
		{
			Info_AddChoice(StoryHelper_PatchSettings,"Disable arrows and bolts daily traders limit",StoryHelper_LimitedAmmo);
		};
		if(PremiumTeachersEnabled == FALSE)
		{
			Info_AddChoice(StoryHelper_PatchSettings,"Enable paid teachers",StoryHelper_PremiumTeachers);
		}
		else
		{
			Info_AddChoice(StoryHelper_PatchSettings,"Disable paid teachers",StoryHelper_PremiumTeachers);
		};
	};
};

func void StoryHelper_LimitedAmmo()
{
	if(TradersHaveLimitedAmmo == TRUE)
	{
		TradersHaveLimitedAmmo = FALSE;
		PrintScreen("Limit disabled",-1,-1,FONT_Screen,2);
	}
	else
	{
		TradersHaveLimitedAmmo = TRUE;
		PrintScreen("Limit enabled",-1,-1,FONT_Screen,2);
	};
	B_Build_Settings_Diag();
};

func void StoryHelper_Flee()
{
	if(NpcWantToFlee == TRUE)
	{
		NpcWantToFlee = FALSE;
		PrintScreen("Coward mode disabled",-1,-1,FONT_Screen,2);
	}
	else
	{
		NpcWantToFlee = TRUE;
		PrintScreen("Coward mode enabled",-1,-1,FONT_Screen,2);
	};
	B_Build_Settings_Diag();
};

func void StoryHelper_Unlimfix()
{
	if(Dont_Fix_Unlim == TRUE)
	{
		Dont_Fix_Unlim = FALSE;
		PrintScreen("Limited steel and flasks from traders",-1,-1,FONT_Screen,2);
	}
	else
	{
		Dont_Fix_Unlim = TRUE;
		PrintScreen("Unlimited steel and flasks from traders",-1,-1,FONT_Screen,2);
	};
	B_Build_Settings_Diag();
};

func void StoryHelper_Bonuses()
{
	if(IgnorePermBonuses == TRUE)
	{
		IgnorePermBonuses = FALSE;
		PrintScreen("Original bonuses enabled",-1,-1,FONT_Screen,2);
	}
	else
	{
		IgnorePermBonuses = TRUE;
		PrintScreen("You can stop bonuses hoarding now",-1,-1,FONT_Screen,2);
	};
	B_Build_Settings_Diag();
};

func void StoryHelper_GoblinBerries()
{
	if(RandomGoblinBerries == TRUE)
	{
		RandomGoblinBerries = FALSE;
		PrintScreen("Traders have static berries amount now",-1,-1,FONT_Screen,3);
	}
	else
	{
		RandomGoblinBerries = TRUE;
		PrintScreen("Paladins have random berries now",-1,-1,FONT_Screen,3);
	};
	B_Build_Settings_Diag();
};

func void StoryHelper_Pepper()
{
	if(RandomPepper == TRUE)
	{
		RandomPepper = FALSE;
		PrintScreen("Traders have static peppers amount now",-1,-1,FONT_Screen,3);
	}
	else
	{
		RandomPepper = TRUE;
		PrintScreen("Pirates have random peppers now",-1,-1,FONT_Screen,3);
	};
	B_Build_Settings_Diag();
};

func void StoryHelper_Apples()
{
	if(InfiniteApples == TRUE)
	{
		InfiniteApples = FALSE;
		PrintScreen("No more infinite apples",-1,-1,FONT_Screen,2);
	}
	else
	{
		InfiniteApples = TRUE;
		PrintScreen("Apples are infinite now",-1,-1,FONT_Screen,2);
	};
	B_Build_Settings_Diag();
};

func void StoryHelper_Helmets()
{
	if(Helmets_Enabled == TRUE)
	{
		B_CombineHelmets(hero);
		Helmets_Enabled = FALSE;
	}
	else
	{
		B_SeparateHelmets(hero);
		Helmets_Enabled = TRUE;
	};
	B_Build_Settings_Diag();
};

func void StoryHelper_ClassicAlchemy()
{
	if(ClassicAlchemy == TRUE)
	{
		ClassicAlchemy = FALSE;
		PrintScreen("Pre-addon G2 alchemy disabled",-1,-1,FONT_Screen,3);
	}
	else
	{
		ClassicAlchemy = TRUE;
		PrintScreen("Pre-addon G2 alchemy enabled",-1,-1,FONT_Screen,3);
	};
	B_Build_Settings_Diag();
};

func void StoryHelper_AlternativeSmithing()
{
	if(AlternativeSmithing == TRUE)
	{
		AlternativeSmithing = FALSE;
		PrintScreen("Bennet's alternative smithing skills tree disabled",-1,-1,FONT_Screen,3);
	}
	else
	{
		AlternativeSmithing = TRUE;
		PrintScreen("Bennet's alternative smithing skills tree enabled",-1,-1,FONT_Screen,3);
	};
	B_Build_Settings_Diag();
};

func void StoryHelper_Log()
{
	if(NewLogDisabled == FALSE)
	{
		NewLogDisabled = TRUE;
		PrintScreen("Diary titles disabled",-1,-1,FONT_Screen,3);
	}
	else
	{
		NewLogDisabled = FALSE;
		PrintScreen("Diary titles enabled",-1,-1,FONT_Screen,3);
	};
	B_Build_Settings_Diag();
};

func void StoryHelper_Skeletons()
{
	if(NoXPFromSummonedSkeletons == TRUE)
	{
		NoXPFromSummonedSkeletons = FALSE;
		PrintScreen("XP for infinite skeletons enabled",-1,-1,FONT_Screen,3);
	}
	else
	{
		NoXPFromSummonedSkeletons = TRUE;
		PrintScreen("XP for infinite skeletons disabled",-1,-1,FONT_Screen,3);
	};
	B_Build_Settings_Diag();
};

func void StoryHelper_PremiumTeachers()
{
	if(PremiumTeachersEnabled == TRUE)
	{
		PremiumTeachersEnabled = FALSE;
		PrintScreen("Paid teachers disabled",-1,-1,FONT_Screen,2);
	}
	else
	{
		PremiumTeachersEnabled = TRUE;
		PrintScreen("Paid teachers enabled",-1,-1,FONT_Screen,2);
	};
	B_Build_Settings_Diag();
};

func void StoryHelper_EasyLowDexPickpocket()
{
	if(EasyLowDexPickpocketDisabled == TRUE)
	{
		EasyLowDexPickpocketDisabled = FALSE;
		PrintScreen("Decreased thievery difficulty enabled",-1,-1,FONT_Screen,2);
	}
	else
	{
		EasyLowDexPickpocketDisabled = TRUE;
		PrintScreen("Decreased thievery difficulty disabled",-1,-1,FONT_Screen,2);
	};
	B_Build_Settings_Diag();
};

func void StoryHelper_HardMode()
{
	if(HardModeXPModifier > 0)
	{
		HardModeXPModifier = 0;
		PrintScreen("Increased difficulty disabled",-1,-1,FONT_Screen,3);
		B_Build_Settings_Diag();
	}
	else
	{
		Info_ClearChoices(StoryHelper_PatchSettings);
		Info_AddChoice(StoryHelper_PatchSettings,Dialog_Back,StoryHelper_HardMode_Back);
		Info_AddChoice(StoryHelper_PatchSettings,"XP -50%",StoryHelper_HardMode_50);
		Info_AddChoice(StoryHelper_PatchSettings,"XP -40%",StoryHelper_HardMode_40);
		Info_AddChoice(StoryHelper_PatchSettings,"XP -30%",StoryHelper_HardMode_30);
		Info_AddChoice(StoryHelper_PatchSettings,"XP -20%",StoryHelper_HardMode_20);
		Info_AddChoice(StoryHelper_PatchSettings,"XP -10%",StoryHelper_HardMode_10);
	};
};

func void B_SetHardMode(var int modifier)
{
	HardModeXPModifier = modifier;
	PrintScreen("Increased difficulty enabled",-1,YPOS_LOGENTRY,FONT_Screen,3);
	PrintScreen(ConcatStrings(ConcatStrings("XP decreased by ",IntToString(modifier)),"%"),-1,-1,FONT_ScreenSmall,3);
	B_Build_Settings_Diag();
};

func void StoryHelper_HardMode_10()
{
	B_SetHardMode(10);
};

func void StoryHelper_HardMode_20()
{
	B_SetHardMode(20);
};

func void StoryHelper_HardMode_30()
{
	B_SetHardMode(30);
};

func void StoryHelper_HardMode_40()
{
	B_SetHardMode(40);
};

func void StoryHelper_HardMode_50()
{
	B_SetHardMode(50);
};

func void StoryHelper_HardMode_Back()
{
	B_Build_Settings_Diag();
};

func void StoryHelper_LehmarBook()
{
	if(ClassicLehmarBook == TRUE)
	{
		ClassicLehmarBook = FALSE;
		PrintScreen("Book buyback disabled",-1,-1,FONT_Screen,3);
	}
	else
	{
		ClassicLehmarBook = TRUE;
		PrintScreen("Book buyback enabled",-1,-1,FONT_Screen,3);
	};
	B_Build_Settings_Diag();
};

func void StoryHelper_Guildless()
{
	if(GuildlessMode == TRUE)
	{
		GuildlessMode = FALSE;
		PrintScreen("Walkthrough without guild disabled",-1,-1,FONT_Screen,3);
	}
	else
	{
		GuildlessMode = TRUE;
		PrintScreen("Walkthrough without guild enabled",-1,-1,FONT_Screen,3);
	};
	B_Build_Settings_Diag();
};

func void StoryHelper_Addon()
{
	if(AddonDisabled == TRUE)
	{
		AddonDisabled = FALSE;
		PrintScreen("Walkthrough without addon disabled",-1,-1,FONT_Screen,3);
	}
	else
	{
		AddonDisabled = TRUE;
		PrintScreen("Walkthrough without addon enabled",-1,-1,FONT_Screen,3);
	};
	B_Build_Settings_Diag();
};

func void StoryHelper_XP()
{
	if(XP_Static == TRUE)
	{
		B_SetAmbientXP();
		XP_Static = FALSE;
		PrintScreen("Original ambient dynamic XP enabled",-1,-1,FONT_Screen,3);
		B_Build_Settings_Diag();
	}
	else
	{
		Info_ClearChoices(StoryHelper_PatchSettings);
		Info_AddChoice(StoryHelper_PatchSettings,Dialog_Back,StoryHelper_XP_Back);
		Info_AddChoice(StoryHelper_PatchSettings,"XP_Ambient = 300 (chapter 6)",StoryHelper_XP_6);
		Info_AddChoice(StoryHelper_PatchSettings,"XP_Ambient = 250 (chapter 5)",StoryHelper_XP_5);
		Info_AddChoice(StoryHelper_PatchSettings,"XP_Ambient = 200 (chapter 4)",StoryHelper_XP_4);
		Info_AddChoice(StoryHelper_PatchSettings,"XP_Ambient = 150 (chapter 3)",StoryHelper_XP_3);
		Info_AddChoice(StoryHelper_PatchSettings,"XP_Ambient = 100 (chapter 2)",StoryHelper_XP_2);
		Info_AddChoice(StoryHelper_PatchSettings,"XP_Ambient = 50  (chapter 1)",StoryHelper_XP_1);
	};
};

func void StoryHelper_XP_6()
{
	XP_Static = TRUE;
	XP_Ambient = XP_AmbientKap6;
	PrintScreen("Now you don't have to put off quests",-1,40,FONT_Screen,3);
	PrintScreen("XP_Ambient = 300 (chapter 6)",-1,45,FONT_Screen,3);
	B_Build_Settings_Diag();
};

func void StoryHelper_XP_5()
{
	XP_Static = TRUE;
	XP_Ambient = XP_AmbientKap5;
	PrintScreen("Now you don't have to put off quests",-1,40,FONT_Screen,3);
	PrintScreen("XP_Ambient = 250 (chapter 5)",-1,45,FONT_Screen,3);
	B_Build_Settings_Diag();
};

func void StoryHelper_XP_4()
{
	XP_Static = TRUE;
	XP_Ambient = XP_AmbientKap4;
	PrintScreen("Now you don't have to put off quests",-1,40,FONT_Screen,3);
	PrintScreen("XP_Ambient = 200 (chapter 4)",-1,45,FONT_Screen,3);
	B_Build_Settings_Diag();
};

func void StoryHelper_XP_3()
{
	XP_Static = TRUE;
	XP_Ambient = XP_AmbientKap3;
	PrintScreen("Now you don't have to put off quests",-1,40,FONT_Screen,3);
	PrintScreen("XP_Ambient = 150 (chapter 3)",-1,45,FONT_Screen,3);
	B_Build_Settings_Diag();
};

func void StoryHelper_XP_2()
{
	XP_Static = TRUE;
	XP_Ambient = XP_AmbientKap2;
	PrintScreen("Now you don't have to put off quests",-1,40,FONT_Screen,3);
	PrintScreen("XP_Ambient = 100 (chapter 2)",-1,45,FONT_Screen,3);
	B_Build_Settings_Diag();
};

func void StoryHelper_XP_1()
{
	XP_Static = TRUE;
	XP_Ambient = XP_AmbientKap1;
	PrintScreen("Now you don't have to put off quests",-1,40,FONT_Screen,3);
	PrintScreen("XP_Ambient = 50 (chapter 1)",-1,45,FONT_Screen,3);
	B_Build_Settings_Diag();
};

func void StoryHelper_XP_Back()
{
	B_Build_Settings_Diag();
};

func void StoryHelper_LP()
{
	if(LP_Static > 0)
	{
		LP_Static = 0;
		PrintScreen("Vanilla: dynamic learn costs",-1,-1,FONT_Screen,3);
		B_Build_Settings_Diag();
	}
	else
	{
		Info_ClearChoices(StoryHelper_PatchSettings);
		Info_AddChoice(StoryHelper_PatchSettings,Dialog_Back,StoryHelper_LP_Back);
		Info_AddChoice(StoryHelper_PatchSettings,"5 LP per point",StoryHelper_LP_5);
		Info_AddChoice(StoryHelper_PatchSettings,"4 LP per point",StoryHelper_LP_4);
		Info_AddChoice(StoryHelper_PatchSettings,"3 LP per point",StoryHelper_LP_3);
		Info_AddChoice(StoryHelper_PatchSettings,"2 LP per point",StoryHelper_LP_2);
		Info_AddChoice(StoryHelper_PatchSettings,"1 LP per point",StoryHelper_LP_1);
	};
};

func void StoryHelper_LP_1()
{
	LP_Static = 1;
	PrintScreen("1 LP per point",-1,45,FONT_Screen,3);
	B_Build_Settings_Diag();
};

func void StoryHelper_LP_2()
{
	LP_Static = 2;
	PrintScreen("2 LP per point",-1,45,FONT_Screen,3);
	B_Build_Settings_Diag();
};

func void StoryHelper_LP_3()
{
	LP_Static = 3;
	PrintScreen("3 LP per point",-1,45,FONT_Screen,3);
	B_Build_Settings_Diag();
};

func void StoryHelper_LP_4()
{
	LP_Static = 4;
	PrintScreen("4 LP per point",-1,45,FONT_Screen,3);
	B_Build_Settings_Diag();
};

func void StoryHelper_LP_5()
{
	LP_Static = 5;
	PrintScreen("5 LP per point",-1,45,FONT_Screen,3);
	B_Build_Settings_Diag();
};

func void StoryHelper_LP_Back()
{
	B_Build_Settings_Diag();
};

func void StoryHelper_HonestLearnCost()
{
	if(HonestLearnCostEnabled == TRUE)
	{
		HonestLearnCostEnabled = FALSE;
		PrintScreen("Original learn cost calculation enabled",-1,-1,FONT_Screen,3);
	}
	else
	{
		HonestLearnCostEnabled = TRUE;
		PrintScreen("Honest learn cost calculation enabled",-1,-1,FONT_Screen,3);
	};
	B_Build_Settings_Diag();
};

func void StoryHelper_FullNPCRemoval()
{
	if(FullNPCRemoval == TRUE)
	{
		FullNPCRemoval = FALSE;
		PrintScreen("Full NPCs removal disabled",-1,-1,FONT_Screen,3);
	}
	else
	{
		FullNPCRemoval = TRUE;
		PrintScreen("Full NPCs removal enabled",-1,-1,FONT_Screen,3);
	};
	B_Build_Settings_Diag();
};

func void StoryHelper_ClassicMeleeWeaponsTraders()
{
	if(ClassicMeleeWeaponsTraders == TRUE)
	{
		ClassicMeleeWeaponsTraders = FALSE;
		PrintScreen("Alternative assortment enabled",-1,-1,FONT_Screen,3);
	}
	else
	{
		ClassicMeleeWeaponsTraders = TRUE;
		PrintScreen("Original assortment enabled",-1,-1,FONT_Screen,3);
	};
	B_Build_Settings_Diag();
};

func void StoryHelper_IceDragonSpell()
{
	Info_ClearChoices(StoryHelper_PatchSettings);
	Info_AddChoice(StoryHelper_PatchSettings,Dialog_Back,StoryHelper_IceDragonSpell_BACK);
	Info_AddChoice(StoryHelper_PatchSettings,B_BuildOptionString(NAME_SPL_InstantFireball,IceDragonSpell,SPL_InstantFireball),StoryHelper_IceDragonSpell_InstantFireball);
	Info_AddChoice(StoryHelper_PatchSettings,B_BuildOptionString(NAME_SPL_IceLance,IceDragonSpell,SPL_IceLance),StoryHelper_IceDragonSpell_IceLance);
	Info_AddChoice(StoryHelper_PatchSettings,B_BuildOptionString(NAME_SPL_ChargeZap,IceDragonSpell,SPL_ChargeZap),StoryHelper_IceDragonSpell_ChargeZap);
	Info_AddChoice(StoryHelper_PatchSettings,B_BuildOptionString(NAME_SPL_Icebolt,IceDragonSpell,SPL_Icebolt),StoryHelper_IceDragonSpell_Icebolt);
};

func void StoryHelper_IceDragonSpell_InstantFireball()
{
	IceDragonSpell = SPL_InstantFireball;
	PrintScreen(ConcatStrings("Ice dragon magic: ",NAME_SPL_InstantFireball),-1,-1,FONT_Screen,3);
	StoryHelper_IceDragonSpell();
};

func void StoryHelper_IceDragonSpell_IceLance()
{
	IceDragonSpell = SPL_IceLance;
	PrintScreen(ConcatStrings("Ice dragon magic: ",NAME_SPL_IceLance),-1,-1,FONT_Screen,3);
	StoryHelper_IceDragonSpell();
};

func void StoryHelper_IceDragonSpell_ChargeZap()
{
	IceDragonSpell = SPL_ChargeZap;
	PrintScreen(ConcatStrings("Ice dragon magic: ",NAME_SPL_ChargeZap),-1,-1,FONT_Screen,3);
	StoryHelper_IceDragonSpell();
};

func void StoryHelper_IceDragonSpell_Icebolt()
{
	IceDragonSpell = SPL_Icebolt;
	PrintScreen(ConcatStrings("Ice dragon magic: ",NAME_SPL_Icebolt),-1,-1,FONT_Screen,3);
	StoryHelper_IceDragonSpell();
};

func void StoryHelper_IceDragonSpell_BACK()
{
	B_Build_Settings_Diag();
};

func void StoryHelper_PatchSettings_BACK()
{
	Info_ClearChoices(StoryHelper_PatchSettings);
};

