
instance DIA_Jan_EXIT(C_Info)
{
	npc = DJG_714_Jan;
	nr = 999;
	condition = DIA_Common_EXIT_Condition;
	information = DIA_Common_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


instance DIA_Jan_Hello(C_Info)
{
	npc = DJG_714_Jan;
	nr = 4;
	condition = DIA_Jan_Hello_Condition;
	information = DIA_Jan_Hello_Info;
	important = TRUE;
};


func int DIA_Jan_Hello_Condition()
{
	if((Kapitel >= 4) && Npc_IsInState(self,ZS_Talk) && (MIS_OCGateOpen == FALSE))
	{
		return TRUE;
	};
};

func void DIA_Jan_Hello_Info()
{
	AI_Output(self,other,"DIA_Jan_Hello_10_00");	//It was a really, really stupid idea to come here.
	AI_Output(self,other,"DIA_Jan_Hello_10_01");	//I thought there was something to be had here. But there's nothing here but a few arrogant paladins and orcs.
};


func void B_Jan_TeachPlayer()
{
	if(Jan_TeachPlayer == FALSE)
	{
		Log_CreateTopic(TOPIC_Teacher_OC,LOG_NOTE);
		B_LogEntry(TOPIC_Teacher_OC,"Ян может обучить меня кузнечному делу.");
		Jan_TeachPlayer = TRUE;
	};
};

instance DIA_Jan_Dragons(C_Info)
{
	npc = DJG_714_Jan;
	nr = 4;
	condition = DIA_Jan_Dragons_Condition;
	information = DIA_Jan_Dragons_Info;
	description = "Ты забыл о драконах!";
};


func int DIA_Jan_Dragons_Condition()
{
	if(Npc_KnowsInfo(other,DIA_Jan_Hello) && (MIS_JanBecomesSmith == FALSE) && (Kapitel == 4) && (MIS_OCGateOpen == FALSE))
	{
		return TRUE;
	};
};

func void DIA_Jan_Dragons_Info()
{
	AI_Output(other,self,"DIA_Jan_Dragons_15_00");	//You forgot about the dragons!
	AI_Output(self,other,"DIA_Jan_Dragons_10_01");	//(mockingly) How could I forget. I'll tell you what. I'm a blacksmith, not a warrior.
	AI_Output(self,other,"DIA_Jan_Dragons_10_02");	//I make weapons. The fighting I leave to others.
	AI_Output(other,self,"DIA_Jan_Dragons_15_03");	//Then why aren't you standing behind an anvil?
	AI_Output(self,other,"DIA_Jan_Dragons_10_04");	//The paladins here won't let me into the smithy. I can't make anything unless I want to wind up in the dungeon.
	if(other.guild == GIL_PAL)
	{
		AI_Output(self,other,"DIA_Jan_Dragons_10_05");	//You're one of them, too. So how about putting in a good word for me?
	};
	Info_ClearChoices(DIA_Jan_Dragons);
	Info_AddChoice(DIA_Jan_Dragons,Dialog_Ende_v2,DIA_Jan_Dragons_ShitHappen);
	Info_AddChoice(DIA_Jan_Dragons,"А что мне будет, если я помогу тебе?",DIA_Jan_Dragons_Reward);
	Info_AddChoice(DIA_Jan_Dragons,"Я попробую помочь тебе.",DIA_Jan_Dragons_HelpYou);
};

func void DIA_Jan_Dragons_HelpYou()
{
	AI_Output(other,self,"DIA_Jan_Dragons_HelpYou_15_00");	//Я попробую помочь тебе.
	Log_CreateTopic(TOPIC_JanBecomesSmith,LOG_MISSION);
	Log_SetTopicStatus(TOPIC_JanBecomesSmith,LOG_RUNNING);
	if(!Npc_IsDead(Parcival))
	{
		AI_Output(self,other,"DIA_Jan_Dragons_HelpYou_10_01");	//Как тебе это удастся? Парсиваль приказал страже ни к чему нас не подпускать.
		AI_Output(self,other,"DIA_Jan_Dragons_HelpYou_10_02");	//Никто не осмелится нарушить его.
		AI_Output(other,self,"DIA_Jan_Dragons_HelpYou_15_03");	//Я сделаю все, что смогу.
		AI_Output(self,other,"DIA_Jan_Dragons_HelpYou_10_04");	//Представить себе не могу, что он послушает тебя.
		B_LogEntry(TOPIC_JanBecomesSmith,"Jan, the Dragon Hunter in the castle in the Valley of Mines, wants to work at the smithy. But Parcival forbids it.");
	}
	else
	{
		B_LogEntry(TOPIC_JanBecomesSmith,"Jan, the Dragon Hunter in the castle in the Valley of Mines, wants to work at the smithy. But Parcival forbids it.");
	};
	MIS_JanBecomesSmith = LOG_RUNNING;
	Info_ClearChoices(DIA_Jan_Dragons);
};

func void DIA_Jan_Dragons_Reward()
{
	AI_Output(other,self,"DIA_Jan_Dragons_Reward_15_00");	//А что мне будет, если я помогу тебе?
	AI_Output(self,other,"DIA_Jan_Dragons_Reward_10_01");	//У меня ничего нет. Единственное, я могу научить тебя чему-нибудь.
	if((other.guild == GIL_SLD) || (other.guild == GIL_DJG))
	{
		AI_Output(self,other,"DIA_Jan_Dragons_Reward_10_02");	//Я знаю способ, как сделать клинок, выкованный из магической руды, еще прочнее.
	}
	else
	{
		AI_Output(self,other,"DIA_Jan_SellWeapons_10_03_add");	//Я могу показать тебе, как ковать хорошее оружие.
	};
	B_Jan_TeachPlayer();
};

func void DIA_Jan_Dragons_ShitHappen()
{
	AI_Output(other,self,"DIA_Jan_Dragons_ShitHappen_15_00");	//Мне нужно идти.
	AI_Output(self,other,"DIA_Jan_Dragons_ShitHappen_10_01");	//Все просто ужасно. Я не могу покинуть этот замок и не могу работать в кузнице.
	Info_ClearChoices(DIA_Jan_Dragons);
};


instance DIA_Jan_Home(C_Info)
{
	npc = DJG_714_Jan;
	nr = 4;
	condition = DIA_Jan_Home_Condition;
	information = DIA_Jan_Home_Info;
	description = "Откуда ты пришел?";
};


func int DIA_Jan_Home_Condition()
{
	if(Npc_KnowsInfo(other,DIA_Jan_Hello) && (Kapitel >= 4) && (MIS_OCGateOpen == FALSE))
	{
		return TRUE;
	};
};

func void DIA_Jan_Home_Info()
{
	AI_Output(other,self,"DIA_Jan_Home_15_00");	//Where do you come from?
	AI_Output(self,other,"DIA_Jan_Home_10_01");	//I've joined up with some men from the mountains. We were headed for the valley to make a real profit hunting dragons.
	AI_Output(self,other,"DIA_Jan_Home_10_02");	//Their leader went by the name of Sylvio. Boy, what an ass. He treated me like I was his property.
};


instance DIA_Jan_OldCamp(C_Info)
{
	npc = DJG_714_Jan;
	nr = 4;
	condition = DIA_Jan_OldCamp_Condition;
	information = DIA_Jan_OldCamp_Info;
	permanent = TRUE;
	description = "А что произошло в замке?";
};


func int DIA_Jan_OldCamp_Condition()
{
	if(Npc_KnowsInfo(other,DIA_Jan_Hello) && (Kapitel == 4) && (MIS_OCGateOpen == FALSE))
	{
		return TRUE;
	};
};

func void DIA_Jan_OldCamp_Info()
{
	AI_Output(other,self,"DIA_Jan_OldCamp_15_00");	//What all happened in the castle?
	AI_Output(self,other,"DIA_Jan_OldCamp_10_01");	//Nothing that I've heard. Of course, I'm worried about what's happened OUTSIDE the castle.
};


instance DIA_Jan_Parcival(C_Info)
{
	npc = DJG_714_Jan;
	nr = 4;
	condition = DIA_Jan_Parcival_Condition;
	information = DIA_Jan_Parcival_Info;
	description = "Я поговорил с Парсивалем.";
};


func int DIA_Jan_Parcival_Condition()
{
	if((MIS_JanBecomesSmith != LOG_SUCCESS) && Npc_KnowsInfo(other,DIA_Parcival_Jan) && (MIS_OCGateOpen == FALSE))
	{
		return TRUE;
	};
};

func void DIA_Jan_Parcival_Info()
{
	AI_Output(other,self,"DIA_Jan_Parcival_15_00");	//I talked to Parcival.
	AI_Output(self,other,"DIA_Jan_Parcival_10_01");	//So?
	if(other.guild == GIL_DJG)
	{
		AI_Output(other,self,"DIA_Jan_Parcival_15_02");	//He doesn't trust us dragon hunters.
	}
	else
	{
		AI_Output(other,self,"DIA_Jan_Parcival_15_03");	//He doesn't trust you dragon hunters.
	};
	AI_Output(self,other,"DIA_Jan_Parcival_10_04");	//Damn. I just want to work.
	AI_Output(self,other,"DIA_Jan_Parcival_10_05");	//Then I might as well give up. Only Garond could help me now.
};


instance DIA_Jan_JanIsSmith(C_Info)
{
	npc = DJG_714_Jan;
	nr = 4;
	condition = DIA_Jan_JanIsSmith_Condition;
	information = DIA_Jan_JanIsSmith_Info;
	description = "Берись за молот, для тебя есть работа.";
};


func int DIA_Jan_JanIsSmith_Condition()
{
	if((MIS_JanBecomesSmith == LOG_SUCCESS) && (MIS_OCGateOpen == FALSE))
	{
		return TRUE;
	};
};

func void DIA_Jan_JanIsSmith_Info()
{
	AI_Output(other,self,"DIA_Jan_JanIsSmith_15_00");	//Go get your hammer, there's work for you.
	AI_Output(self,other,"DIA_Jan_JanIsSmith_10_01");	//You did it? How did you manage that?
	AI_Output(other,self,"DIA_Jan_JanIsSmith_15_02");	//I had to vouch for you, so don't disappoint me.
	AI_Output(self,other,"DIA_Jan_JanIsSmith_10_03");	//Don't worry. I'm glad that I can work at all.
	AI_StopProcessInfos(self);
	Npc_ExchangeRoutine(self,"SMITH");
	B_StartOtherRoutine(Ferros,"TRAIN");
	B_StartOtherRoutine(Rethon,"START");
};


instance DIA_Jan_SellWeapons(C_Info)
{
	npc = DJG_714_Jan;
	nr = 4;
	condition = DIA_Jan_SellWeapons_Condition;
	information = DIA_Jan_SellWeapons_Info;
	description = "Ты продаешь оружие?";
};


func int DIA_Jan_SellWeapons_Condition()
{
	if(Npc_KnowsInfo(other,DIA_Jan_JanIsSmith) && (MIS_OCGateOpen == FALSE))
	{
		return TRUE;
	};
};

func void DIA_Jan_SellWeapons_Info()
{
	AI_Output(other,self,"DIA_Jan_SellWeapons_15_00");	//Are you selling any weapons?
	if(other.guild == GIL_PAL)
	{
		AI_Output(self,other,"DIA_Jan_SellWeapons_10_01");	//No way. And then your colleagues here will stick me in jail for black-marketing, huh? Nah, forget about it.
	}
	else
	{
		AI_Output(self,other,"DIA_Jan_SellWeapons_10_02");	//I would if I could. But first I have to provide the paladins here in the castle with weapons.
	};
	AI_Output(self,other,"DIA_Jan_SellWeapons_10_03");	//But I can show you how to forge your own weapon.
	B_Jan_TeachPlayer();
};


instance DIA_Jan_Training_Talente(C_Info)
{
	npc = DJG_714_Jan;
	nr = 4;
	condition = DIA_Jan_Training_Talente_Condition;
	information = DIA_Jan_Training_Talente_Info;
	permanent = TRUE;
	description = "Обучи меня кузнечному делу.";
};


func int DIA_Jan_Training_Talente_Condition()
{
	if((Jan_TeachPlayer == TRUE) && Npc_KnowsInfo(other,DIA_Jan_JanIsSmith) && (MIS_OCGateOpen == FALSE))
	{
		return TRUE;
	};
};

func void DIA_Jan_Training_Talente_Info()
{
	AI_Output(other,self,"DIA_Jan_TeachPlayer_15_00");	//Teach me how to be a smith.
	if((other.guild != GIL_SLD) && (other.guild != GIL_DJG) && (PLAYER_TALENT_SMITH[WEAPON_Common] == TRUE))
	{
		B_Say(self,other,"$NOLEARNOVERPERSONALMAX");
	}
	else if((PLAYER_TALENT_SMITH[WEAPON_1H_Special_01] == TRUE) && (PLAYER_TALENT_SMITH[WEAPON_2H_Special_01] == TRUE) && (PLAYER_TALENT_SMITH[WEAPON_1H_Special_02] == TRUE) && (PLAYER_TALENT_SMITH[WEAPON_2H_Special_02] == TRUE))
	{
		B_Say(self,other,"$NOLEARNYOUREBETTER");
	}
	else
	{
		AI_Output(self,other,"DIA_Jan_TeachPlayer_10_01");	//What exactly do you plan to make?
		Info_ClearChoices(DIA_Jan_Training_Talente);
		Info_AddChoice(DIA_Jan_Training_Talente,Dialog_Back,DIA_Jan_Training_Smith_Back);
		if(PLAYER_TALENT_SMITH[WEAPON_Common] == FALSE)
		{
			Info_AddChoice(DIA_Jan_Training_Talente,B_BuildLearnString(NAME_Skill_Smith,B_GetLearnCostTalent(other,NPC_TALENT_SMITH,WEAPON_Common)),DIA_Jan_Training_Smith_Common);
		}
		else if((other.guild == GIL_SLD) || (other.guild == GIL_DJG))
		{
			if(PLAYER_TALENT_SMITH[WEAPON_1H_Special_01] == FALSE)
			{
				Info_AddChoice(DIA_Jan_Training_Talente,B_BuildLearnString(NAME_ItMw_1H_Special_01,B_GetLearnCostTalent(other,NPC_TALENT_SMITH,WEAPON_1H_Special_01)),DIA_Jan_Training_Smith_1hSpecial1);
			};
			if(PLAYER_TALENT_SMITH[WEAPON_2H_Special_01] == FALSE)
			{
				Info_AddChoice(DIA_Jan_Training_Talente,B_BuildLearnString(NAME_ItMw_2H_Special_01,B_GetLearnCostTalent(other,NPC_TALENT_SMITH,WEAPON_2H_Special_01)),DIA_Jan_Training_Smith_2hSpecial1);
			};
			if(PLAYER_TALENT_SMITH[WEAPON_1H_Special_02] == FALSE)
			{
				Info_AddChoice(DIA_Jan_Training_Talente,B_BuildLearnString(NAME_ItMw_1H_Special_02,B_GetLearnCostTalent(other,NPC_TALENT_SMITH,WEAPON_1H_Special_02)),DIA_Jan_Training_Smith_1hSpecial2);
			};
			if(PLAYER_TALENT_SMITH[WEAPON_2H_Special_02] == FALSE)
			{
				Info_AddChoice(DIA_Jan_Training_Talente,B_BuildLearnString(NAME_ItMw_2H_Special_02,B_GetLearnCostTalent(other,NPC_TALENT_SMITH,WEAPON_2H_Special_02)),DIA_Jan_Training_Smith_2hSpecial2);
			};
		};
	};
};

func void DIA_Jan_Training_Smith_Back()
{
	Info_ClearChoices(DIA_Jan_Training_Talente);
};

func void DIA_Jan_Training_Smith_Common()
{
	B_TeachPlayerTalentSmith(self,other,WEAPON_Common);
};

func void DIA_Jan_Training_Smith_1hSpecial1()
{
	B_TeachPlayerTalentSmith(self,other,WEAPON_1H_Special_01);
};

func void DIA_Jan_Training_Smith_2hSpecial1()
{
	B_TeachPlayerTalentSmith(self,other,WEAPON_2H_Special_01);
};

func void DIA_Jan_Training_Smith_1hSpecial2()
{
	B_TeachPlayerTalentSmith(self,other,WEAPON_1H_Special_02);
};

func void DIA_Jan_Training_Smith_2hSpecial2()
{
	B_TeachPlayerTalentSmith(self,other,WEAPON_2H_Special_02);
};


var int DIA_Jan_SellArmor_permanent;

instance DIA_Jan_SellArmor(C_Info)
{
	npc = DJG_714_Jan;
	nr = 4;
	condition = DIA_Jan_SellArmor_Condition;
	information = DIA_Jan_SellArmor_Info;
	permanent = TRUE;
	description = "Могу я купить у тебя доспехи?";
};


func int DIA_Jan_SellArmor_Condition()
{
	if((MIS_JanBecomesSmith == LOG_SUCCESS) && Npc_KnowsInfo(other,DIA_Jan_JanIsSmith) && (MIS_OCGateOpen == FALSE) && (DIA_Jan_SellArmor_permanent == FALSE))
	{
		return TRUE;
	};
};

func void DIA_Jan_SellArmor_Info()
{
	AI_Output(other,self,"DIA_Jan_SellArmor_15_00");	//Can I buy some armor from you?
	if(other.guild == GIL_PAL)
	{
		AI_Output(self,other,"DIA_Jan_SellArmor_10_01");	//Nothing that would be better than your armor. We should forget it.
	}
	else if(other.guild == GIL_KDF)
	{
		AI_Output(self,other,"DIA_Jan_SellArmor_10_02");	//A mage who wants armor? Forget it - go see a tailor. I can't make armor for you.
	}
	else if(other.guild == GIL_DJG)
	{
		AI_Output(self,other,"DIA_Jan_SellArmor_10_03");	//If I had any, I'd sell it to you. Unfortunately, I don't have any.
		Info_ClearChoices(DIA_Jan_SellArmor);
		Info_AddChoice(DIA_Jan_SellArmor,"Думаю, ничего не получится.",DIA_Jan_SellArmor_Sorry);
		Info_AddChoice(DIA_Jan_SellArmor,"Ты можешь изготовить что-нибудь для меня?",DIA_Jan_SellArmor_BuildOne);
	}
	else
	{
		B_Say(self,other,"$NOTNOW");
	};
};

func void DIA_Jan_SellArmor_Sorry()
{
	AI_Output(other,self,"DIA_Jan_SellArmor_Sorry_15_00");	//Думаю, ничего не получится.
	AI_Output(self,other,"DIA_Jan_SellArmor_Sorry_10_01");	//Ну, если все же что-нибудь придумаешь, дай мне знать.
	Info_ClearChoices(DIA_Jan_SellArmor);
};

func void DIA_Jan_SellArmor_BuildOne()
{
	AI_Output(other,self,"DIA_Jan_SellArmor_BuildOne_15_00");	//Ты можешь изготовить что-нибудь для меня?
	AI_Output(self,other,"DIA_Jan_SellArmor_BuildOne_10_01");	//Ну, если ты хочешь что-нибудь получше, ты должен принести мне необходимые материалы.
	AI_Output(other,self,"DIA_Jan_SellArmor_BuildOne_15_02");	//А что нужно?
	AI_Output(self,other,"DIA_Jan_SellArmor_BuildOne_10_03");	//Ты хочешь сражаться с драконами, да? Принеси мне драконьи чешуйки - из них я смогу собрать что-нибудь для тебя.
	AI_Output(self,other,"DIA_Jan_SellArmor_BuildOne_10_04");	//20 чешуек должно быть достаточно.
	DIA_Jan_SellArmor_permanent = TRUE;
	Info_ClearChoices(DIA_Jan_SellArmor);
};


var int Jan_Sells_Armor;
var int DIA_Jan_Dragonscales_OneTime;

instance DIA_Jan_Dragonscales(C_Info)
{
	npc = DJG_714_Jan;
	nr = 4;
	condition = DIA_Jan_Dragonscales_Condition;
	information = DIA_Jan_Dragonscales_Info;
	permanent = TRUE;
	description = "Я принес драконьи чешуйки.";
};


func int DIA_Jan_Dragonscales_Condition()
{
	if((MIS_JanBecomesSmith == LOG_SUCCESS) && Npc_KnowsInfo(other,DIA_Jan_JanIsSmith) && (MIS_OCGateOpen == FALSE) && (DIA_Jan_SellArmor_permanent == TRUE) && (Jan_Sells_Armor == FALSE))
	{
		if(Npc_HasItems(other,ItAt_DragonScale))
		{
			return TRUE;
		};
	};
};

func void DIA_Jan_Dragonscales_Info()
{
	AI_Output(other,self,"DIA_Jan_Dragonscales_15_00");	//Я принес драконьи чешуйки.
	if(Npc_HasItems(other,ItAt_DragonScale) >= 20)
	{
		B_GiveInvItems(other,self,ItAt_DragonScale,20);
		Npc_RemoveInvItems(self,ItAt_DragonScale,20);
		AI_Output(self,other,"DIA_Jan_Dragonscales_10_01");	//Хорошо. Думаю, из этого что-нибудь получится.
		AI_Output(self,other,"DIA_Jan_Dragonscales_10_02");	//Заходи завтра и получишь свои новые доспехи.
		if(DIA_Jan_Dragonscales_OneTime == FALSE)
		{
			B_GivePlayerXP(XP_Addon_JanSellsArmor);
			DIA_Jan_Dragonscales_OneTime = TRUE;
		};
		Jan_Sells_Armor = Wld_GetDay();
	}
	else
	{
		AI_Output(self,other,"DIA_Jan_Dragonscales_10_03");	//Мне нужно 20 драконьих чешуек, иначе я не смогу сделать тебе доспехи.
	};
};


var int DJG_Armor_is_offered;
var int DIA_Jan_ArmorReady_NoPerm;

instance DIA_Jan_ArmorReady(C_Info)
{
	npc = DJG_714_Jan;
	nr = 4;
	condition = DIA_Jan_ArmorReady_Condition;
	information = DIA_Jan_ArmorReady_Info;
	permanent = TRUE;
	description = "Доспехи готовы?";
};


func int DIA_Jan_ArmorReady_Condition()
{
	if((MIS_OCGateOpen == FALSE) && (Jan_Sells_Armor != FALSE) && (DIA_Jan_ArmorReady_NoPerm == FALSE))
	{
		return TRUE;
	};
};

func void DIA_Jan_ArmorReady_Info()
{
	AI_Output(other,self,"DIA_Jan_ArmorReady_15_00");	//Доспехи готовы?
	if(Jan_Sells_Armor == Wld_GetDay())
	{
		AI_Output(self,other,"DIA_Jan_ArmorReady_10_01");	//Пока еще нет. Заходи завтра.
	}
	else
	{
		AI_Output(self,other,"DIA_Jan_ArmorReady_10_02");	//Это настоящее произведение искусства. Ты можешь купить их, если хочешь.
		AI_Output(self,other,"DIA_Jan_ArmorReady_10_03");	//Для тебя особая цена. 12000 золотых монет.
		AI_Output(other,self,"DIA_Jan_ArmorReady_15_04");	//Что?! И это после того, что я сделал для тебя?
		AI_Output(self,other,"DIA_Jan_ArmorReady_10_05");	//Ну не надо так. Мне же тоже нужно зарабатывать на жизнь. Не хочешь - не бери.
		DJG_Armor_is_offered = TRUE;
		DIA_Jan_ArmorReady_NoPerm = TRUE;
	};
};


var int Jan_DIA_Jan_DJG_ARMOR_M_permanent;

instance DIA_Jan_DJG_ARMOR_M(C_Info)
{
	npc = DJG_714_Jan;
	nr = 4;
	condition = DIA_Jan_DJG_ARMOR_M_Condition;
	information = DIA_Jan_DJG_ARMOR_M_Info;
	permanent = TRUE;
	description = B_BuildPriceString("Купить средние доспехи охотника на драконов. Защита: 120/120/75/35.",VALUE_ITAR_DJG_M);
};


func int DIA_Jan_DJG_ARMOR_M_Condition()
{
	if((Jan_DIA_Jan_DJG_ARMOR_M_permanent == FALSE) && (other.guild == GIL_DJG) && (DJG_Armor_is_offered == TRUE))
	{
		return TRUE;
	};
};

func void DIA_Jan_DJG_ARMOR_M_Info()
{
	AI_Output(other,self,"DIA_Jan_DJG_ARMOR_M_15_00");	//I want to buy the armor.
	if(Npc_HasItems(other,ItMi_Gold) >= VALUE_ITAR_DJG_M)
	{
		AI_Output(self,other,"DIA_Jan_DJG_ARMOR_M_10_01");	//You can see that it's worth every gold piece.
		B_GiveInvItems(other,self,ItMi_Gold,VALUE_ITAR_DJG_M);
		Npc_RemoveInvItems(self,ItMi_Gold,VALUE_ITAR_DJG_M);
		if(Helmets_Enabled == TRUE)
		{
			B_GiveArmor(ITAR_DJGN_M);
			CreateInvItem(other,ItHe_DJG_M);
		}
		else
		{
			B_GiveArmor(ITAR_DJG_M);
		};
		Jan_DIA_Jan_DJG_ARMOR_M_permanent = TRUE;
	}
	else
	{
		AI_Output(self,other,"DIA_Jan_DJG_ARMOR_M_10_02");	//You don't have enough gold.
	};
};


instance DIA_Jan_DragonPlettBericht(C_Info)
{
	npc = DJG_714_Jan;
	nr = 3;
	condition = DIA_Jan_DragonPlettBericht_Condition;
	information = DIA_Jan_DragonPlettBericht_Info;
	description = "About the dragons...";
};


func int DIA_Jan_DragonPlettBericht_Condition()
{
	if((Kapitel >= 4) && (MIS_OCGateOpen == FALSE) && (MIS_KilledDragons > 0))
	{
		if(MIS_KilledDragons == 1)
		{
			DIA_Jan_DragonPlettBericht.description = "Я убил дракона.";
		}
		else if((MIS_KilledDragons == 2) || (MIS_KilledDragons == 3))
		{
			DIA_Jan_DragonPlettBericht.description = "Я убил несколько драконов.";
		}
		else
		{
			DIA_Jan_DragonPlettBericht.description = "Я убил всех драконов.";
		};
		return TRUE;
	};
};

func void DIA_Jan_DragonPlettBericht_Info()
{
	if(MIS_KilledDragons == 1)
	{
		AI_Output(other,self,"DIA_Jan_DragonPlettBericht_15_00");	//I've killed a dragon.
	}
	else if((MIS_KilledDragons == 2) || (MIS_KilledDragons == 3))
	{
		AI_Output(other,self,"DIA_Jan_DragonPlettBericht_15_01");	//I've killed a few dragons.
	}
	else
	{
		AI_Output(other,self,"DIA_Jan_DragonPlettBericht_15_02");	//I've killed all the dragons.
	};
	if(other.guild == GIL_DJG)
	{
		AI_Output(self,other,"DIA_Jan_DragonPlettBericht_10_03");	//So what? You are a dragon hunter, aren't you?
		AI_Output(other,self,"DIA_Jan_DragonPlettBericht_15_04");	//Aren't you one, too?
	};
	AI_Output(self,other,"DIA_Jan_DragonPlettBericht_10_05");	//That's nice. But to be honest, I'm not particularly interested.
	if(Npc_KnowsInfo(other,DIA_Jan_Dragons))
	{
		AI_Output(self,other,"DIA_Jan_DragonPlettBericht_10_06");	//I already told you, I'd rather make weapons than set out myself to kill dragons.
	};
	if((other.guild != GIL_DJG) && (other.guild != GIL_SLD))
	{
		AI_Output(self,other,"DIA_Jan_DragonPlettBericht_10_07");	//There is one thing, however, that could interest me.
		AI_Output(self,other,"DIA_Jan_DragonPlettBericht_10_08");	//If you could get me some dragon blood, I would pay a high price for it.
		Jan_WantsDragonBlood = TRUE;
	};
};


instance DIA_Jan_DragonBlood(C_Info)
{
	npc = DJG_714_Jan;
	nr = 3;
	condition = DIA_Jan_DragonBlood_Condition;
	information = DIA_Jan_DragonBlood_Info;
	permanent = TRUE;
	description = "I've got some dragon blood for you.";
};


func int DIA_Jan_DragonBlood_Condition()
{
	if((Jan_WantsDragonBlood == TRUE) && (MIS_OCGateOpen == FALSE) && (other.guild != GIL_DJG) && (other.guild != GIL_SLD))
	{
		if(Npc_HasItems(other,ItAt_DragonBlood))
		{
			return TRUE;
		};
	};
};

func void DIA_Jan_DragonBlood_Info()
{
	AI_Output(other,self,"DIA_Jan_DragonBlood_15_00");	//I've got some dragon blood for you.
	AI_Output(self,other,"DIA_Jan_DragonBlood_10_01");	//That's great. Sell me everything you have.
	Info_ClearChoices(DIA_Jan_DragonBlood);
	Info_AddChoice(DIA_Jan_DragonBlood,Dialog_Back,DIA_Jan_DragonBlood_BACK);
	if(Npc_HasItems(other,ItAt_DragonBlood))
	{
		if(Npc_HasItems(other,ItAt_DragonBlood) > 1)
		{
			Info_AddChoice(DIA_Jan_DragonBlood,DIALOG_GiveAllDragonBlood,DIA_Jan_DragonBlood_all);
		};
		Info_AddChoice(DIA_Jan_DragonBlood,DIALOG_GiveDragonBlood,DIA_Jan_DragonBlood_1);
	};
};

func void DIA_Jan_DragonBlood_BACK()
{
	Info_ClearChoices(DIA_Jan_DragonBlood);
};

func void DIA_Jan_DragonBlood_1()
{
	var int DragonBloodCount;
	var int DragonBloodGeld;
	var int XP_DJG_BringDragonBloods;
	var string BloodText;
	var string BloodLeft;
	DragonBloodCount = 1;
	B_GiveInvItems(other,self,ItAt_DragonBlood,DragonBloodCount);
	XP_DJG_BringDragonBloods = DragonBloodCount * 200;
	B_GivePlayerXP(XP_DJG_BringDragonBloods);
	DragonBloodGeld = DragonBloodCount * Value_DragonBlood;
	CreateInvItems(self,ItMi_Gold,DragonBloodGeld);
	B_GiveInvItems(self,other,ItMi_Gold,DragonBloodGeld);
	Npc_RemoveInvItem(self,ItAt_DragonBlood);
	Info_ClearChoices(DIA_Jan_DragonBlood);
	Info_AddChoice(DIA_Jan_DragonBlood,Dialog_Back,DIA_Jan_DragonBlood_BACK);
	if(Npc_HasItems(other,ItAt_DragonBlood))
	{
		if(Npc_HasItems(other,ItAt_DragonBlood) > 1)
		{
			Info_AddChoice(DIA_Jan_DragonBlood,DIALOG_GiveAllDragonBlood,DIA_Jan_DragonBlood_all);
		};
		Info_AddChoice(DIA_Jan_DragonBlood,DIALOG_GiveDragonBlood,DIA_Jan_DragonBlood_1);
		BloodLeft = IntToString(Npc_HasItems(other,ItAt_DragonBlood));
		BloodText = ConcatStrings(PRINT_BloodLeft,BloodLeft);
		AI_PrintScreen(BloodText,-1,-1,FONT_ScreenSmall,2);
	};
};

func void DIA_Jan_DragonBlood_all()
{
	var int DragonBloodCount;
	var int DragonBloodGeld;
	var int XP_DJG_BringDragonBloods;
	DragonBloodCount = Npc_HasItems(other,ItAt_DragonBlood);
	B_GiveInvItems(other,self,ItAt_DragonBlood,DragonBloodCount);
	XP_DJG_BringDragonBloods = DragonBloodCount * 200;
	B_GivePlayerXP(XP_DJG_BringDragonBloods);
	DragonBloodGeld = DragonBloodCount * Value_DragonBlood;
	CreateInvItems(self,ItMi_Gold,DragonBloodGeld);
	B_GiveInvItems(self,other,ItMi_Gold,DragonBloodGeld);
	Npc_RemoveInvItems(self,ItAt_DragonBlood,DragonBloodCount);
	Info_ClearChoices(DIA_Jan_DragonBlood);
};


instance DIA_Jan_NACHOCGATEOPEN(C_Info)
{
	npc = DJG_714_Jan;
	nr = 3;
	condition = DIA_Jan_NACHOCGATEOPEN_Condition;
	information = DIA_Jan_NACHOCGATEOPEN_Info;
	permanent = TRUE;
	description = "Everything all right?";
};


func int DIA_Jan_NACHOCGATEOPEN_Condition()
{
	if(MIS_OCGateOpen == TRUE)
	{
		return TRUE;
	};
};

func void DIA_Jan_NACHOCGATEOPEN_Info()
{
	AI_Output(other,self,"DIA_Jan_NACHOCGATEOPEN_15_00");	//Everything all right?
	AI_Output(self,other,"DIA_Jan_NACHOCGATEOPEN_10_01");	//Absolutely nothing is clear!
	if(other.guild == GIL_PAL)
	{
		AI_Output(self,other,"DIA_Jan_NACHOCGATEOPEN_10_02");	//Why did you idiots open the gate? You paladins are a few beans short of a fart!
	}
	else
	{
		AI_Output(self,other,"DIA_Jan_NACHOCGATEOPEN_10_03");	//So they just go ahead and open the gate. Dimwits! I just can't get over it.
	};
	AI_StopProcessInfos(self);
};

