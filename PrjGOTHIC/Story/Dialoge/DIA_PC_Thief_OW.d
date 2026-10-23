
instance DIA_DiegoOW_EXIT(C_Info)
{
	npc = PC_ThiefOW;
	nr = 999;
	condition = DIA_Common_EXIT_Condition;
	information = DIA_Common_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


instance DIA_DiegoOW_Hallo(C_Info)
{
	npc = PC_ThiefOW;
	nr = 1;
	condition = DIA_DiegoOW_Hallo_Condition;
	information = DIA_DiegoOW_Hallo_Info;
	important = TRUE;
};


func int DIA_DiegoOW_Hallo_Condition()
{
	return TRUE;
};

func void DIA_DiegoOW_Hallo_Info()
{
	AI_Output(self,other,"DIA_DiegoOW_Hallo_11_00");	//Эй, я думал, ты мертв.
	AI_Output(other,self,"DIA_DiegoOW_Hallo_15_01");	//Да... так было.
	AI_Output(other,self,"DIA_DiegoOW_Hallo_15_02");	//Ну, теперь я вернулся и ищу доказательства появления драконов.
	if(Kapitel == 2)
	{
		AI_Output(self,other,"DIA_DiegoOW_Hallo_11_03");	//Для кого ты это делаешь?
		AI_Output(other,self,"DIA_DiegoOW_Hallo_15_04");	//Я работаю на лорда Хагена. С помощью паладинов драконов можно остановить.
		AI_Output(self,other,"DIA_DiegoOW_Hallo_11_05");	//Паладины? Позволь мне сказать тебе кое-что. После того, как мне удалось вырваться отсюда, я отправился в Хоринис.
	};
	AI_Output(self,other,"DIA_DiegoOW_Hallo_11_06");	//Я хотел предупредить паладинов о драконах. Сам не знаю, зачем мне это было нужно.
	AI_Output(self,other,"DIA_DiegoOW_Hallo_11_07");	//Этот напыщенный Лотар даже не стал слушать меня - и, конечно же, не позволил мне поговорить с лордом Хагеном.
	AI_Output(self,other,"DIA_DiegoOW_Hallo_11_08");	//Вместо этого они отправили меня назад, с экспедицией. Так что лучше не напоминай мне о паладинах...
	AI_Output(other,self,"DIA_DiegoOW_Hallo_15_09");	//Очень важно остановить драконов, пока у нас еще есть время - и не важно, кто поможет нам сделать это.
	AI_Output(self,other,"DIA_DiegoOW_Hallo_11_10");	//Остановить их? Да нам нужно уносить ноги из этой долины, пока у нас еще есть время для этого!
	AI_Output(self,other,"DIA_DiegoOW_Silvestro_11_03");	//Скажи - как тебе удалось пробраться через Проход? Я думал, там все кишит орками.
	if(PlayerPassedAbandonedMine == TRUE)
	{
		AI_Output(other,self,"DIA_DiegoOW_Silvestro_15_04");	//Есть путь через заброшенные шахты, где нет орков.
		AI_Output(self,other,"DIA_DiegoOW_Silvestro_11_05");	//Это хорошая новость. Тогда я должен как можно быстрее отправляться в Хоринис - мне там нужно кое с кем свести счеты.
	}
	else
	{
		B_PC_Thief_JustLucky();
	};
};


instance DIA_DiegoOW_Beweise(C_Info)
{
	npc = PC_ThiefOW;
	nr = 2;
	condition = DIA_DiegoOW_Beweise_Condition;
	information = DIA_DiegoOW_Beweise_Info;
	description = "Послушай, мне нужны доказательства.";
};


func int DIA_DiegoOW_Beweise_Condition()
{
	if(Kapitel == 2)
	{
		return TRUE;
	};
};

func void DIA_DiegoOW_Beweise_Info()
{
	AI_Output(other,self,"DIA_DiegoOW_Hallo_15_11");	//Послушай, мне нужны доказательства.
	if(MIS_ScoutMine == LOG_RUNNING)
	{
		AI_Output(self,other,"DIA_DiegoOW_Hallo_11_14");	//Хорошо, я помогу тебе, чем смогу. Но я не буду рисковать своей шкурой неизвестно из-за чего.
		AI_Output(other,self,"DIA_DiegoOW_Garond_15_00");	//Я здесь по поручению Гаронда. Он хочет знать, сколько руды было добыто к этому времени.
		AI_Output(self,other,"DIA_DiegoOW_Garond_11_01");	//И тогда он даст тебе доказательства?
		AI_Output(other,self,"DIA_DiegoOW_Garond_15_02");	//Именно. Поэтому - ты можешь сказать что-нибудь на этот счет?
		if(Npc_KnowsInfo(other,DIA_Parcival_Diego))
		{
			AI_Output(self,other,"DIA_DiegoOW_Garond_11_03");	//Конечно, что ты хочешь знать?
			AI_Output(other,self,"DIA_DiegoOW_Silvestro_15_00");	//Что ты знаешь о руде Сильвестро?
		};
		if(Log_Silvestro_Ore == FALSE)
		{
			B_LogEntry(TOPIC_ScoutMine,"Diego has brought FOUR crates of ore mined by Silvestro's scrapers to safety.");
			Log_Silvestro_Ore = TRUE;
		};
	}
	else
	{
		AI_Output(self,other,"DIA_DiegoOW_Hallo_11_12");	//Хорошо, если такова твоя задача - иди, поговори с командующим Гарондом.
		AI_Output(self,other,"DIA_DiegoOW_Hallo_11_13");	//Если уж кто и знает что-нибудь о нападении драконов, то это парни из замка.
		AI_Output(self,other,"DIA_Addon_DiegoOW_Garond_11_01");	//Когда ты будешь в замке, можешь сказать Гаронду кое-что, что его очень заинтересует:
	};
	if(Npc_GetDistToWP(self,"LOCATION_02_05") <= 1000)
	{
		AI_Output(self,other,"DIA_DiegoOW_Silvestro_11_01");	//Здесь, в задней части пещеры хранятся ЧЕТЫРЕ ящика руды. Их добыли люди Сильвестро.
		AI_Output(self,other,"DIA_DiegoOW_Silvestro_11_02");	//Гаронд может прийти и забрать их, но меня здесь к тому времени уже не будет.
	}
	else
	{
		AI_Output(self,other,"DIA_Addon_DiegoOW_Silvestro_11_01");	//В пещере неподалеку от того места, где я спрятался, хранятся ЧЕТЫРЕ ящика руды. Их добыли люди Сильвестро.
		AI_Output(self,other,"DIA_Addon_DiegoOW_Silvestro_11_02");	//Гаронд может прийти и забрать их.
	};
	Silvestro_Ore = TRUE;
};


instance DIA_DiegoOW_Mine(C_Info)
{
	npc = PC_ThiefOW;
	nr = 3;
	condition = DIA_DiegoOW_Mine_Condition;
	information = DIA_DiegoOW_Mine_Info;
	description = "А какое ты имеешь отношение к руде?";
};


func int DIA_DiegoOW_Mine_Condition()
{
	if(Npc_KnowsInfo(other,DIA_DiegoOW_Beweise))
	{
		return TRUE;
	};
};

func void DIA_DiegoOW_Mine_Info()
{
	AI_Output(other,self,"DIA_DiegoOW_Mine_15_00");	//А какое ты имеешь отношение к руде?
	AI_Output(self,other,"DIA_DiegoOW_Mine_11_01");	//Я был с группой Сильвестро. Мы добывали руду уже несколько дней, когда Сильвестро вдруг занервничал.
	AI_Output(self,other,"DIA_DiegoOW_Mine_11_02");	//Он сказал, что мы должны переправить руду в безопасное место.
	AI_Output(self,other,"DIA_DiegoOW_Mine_11_03");	//Ну, так как я все равно собирался линять, я вызвался добровольцем.
	AI_Output(self,other,"DIA_DiegoOW_Mine_11_04");	//И в этом мне очень повезло. Потому что вскоре на старателей напали краулеры. И никто из них не выжил.
};


instance DIA_DiegoOW_Ritter(C_Info)
{
	npc = PC_ThiefOW;
	nr = 4;
	condition = DIA_DiegoOW_Ritter_Condition;
	information = DIA_DiegoOW_Ritter_Info;
	description = "А что насчет этих двух мертвых рыцарей перед твоим укрытием?";
};


func int DIA_DiegoOW_Ritter_Condition()
{
	return TRUE;
};

func void DIA_DiegoOW_Ritter_Info()
{
	AI_Output(other,self,"DIA_DiegoOW_Ritter_15_00");	//А что насчет этих двух мертвых рыцарей перед твоим укрытием?
	AI_Output(self,other,"DIA_DiegoOW_Ritter_11_01");	//Они нашли свою судьбу во время битвы со стаей снепперов.
	AI_Output(self,other,"DIA_DiegoOW_Ritter_11_02");	//Да уж, у Долины Рудников свои собственные правила. Я говорил им это. Но они меня не слушали.
};


instance DIA_DiegoOW_Perm(C_Info)
{
	npc = PC_ThiefOW;
	nr = 5;
	condition = DIA_DiegoOW_Perm_Condition;
	information = DIA_DiegoOW_Perm_Info;
	description = "Что мне нужно знать о Долине?";
};


func int DIA_DiegoOW_Perm_Condition()
{
	return TRUE;
};

func void DIA_DiegoOW_Perm_Info()
{
	AI_Output(other,self,"DIA_DiegoOW_Perm_15_00");	//Что мне нужно знать о Долине?
	AI_Output(self,other,"DIA_DiegoOW_Perm_11_01");	//С тех пор, как Барьер пал, здесь многое переменилось. Теперь здесь заправляют орки.
	AI_Output(self,other,"DIA_DiegoOW_Perm_11_02");	//А мы, люди, теперь не более чем корм для истинных правителей этой Долины: драконов.
	AI_Output(self,other,"DIA_DiegoOW_Perm_11_03");	//Держись подальше от всех, кто сильнее тебя - и избегай всего, что напоминает дракона.
};


instance DIA_DiegoOW_Gorn(C_Info)
{
	npc = PC_ThiefOW;
	nr = 6;
	condition = DIA_DiegoOW_Gorn_Condition;
	information = DIA_DiegoOW_Gorn_Info;
	description = "Я хочу купить свободу Горну, но Гаронд просит за это 1000 золотых.";
};


func int DIA_DiegoOW_Gorn_Condition()
{
	if(MIS_RescueGorn == LOG_RUNNING)
	{
		return TRUE;
	};
};

func void DIA_DiegoOW_Gorn_Info()
{
	AI_Output(other,self,"DIA_DiegoOW_Gorn_15_00");	//Я хочу купить свободу Горну, но Гаронд просит за это 1000 золотых.
	AI_Output(self,other,"DIA_DiegoOW_Gorn_11_01");	//Немаленькая сумма. У меня есть 300 монет, ты можешь взять их. Остальное найди сам.
	B_GiveInvItems(self,other,ItMi_Gold,300);
	B_LogEntry(TOPIC_RescueGorn,"Diego has paid 300 pieces of gold to help free Gorn.");
};


var int Diego_MerkeDEX;
var int Diego_MerkeSTR;

func void B_BuildLearnDialog_Diego_OW()
{
	Info_ClearChoices(DIA_DiegoOW_Teach);
	Info_AddChoice(DIA_DiegoOW_Teach,Dialog_Back,DIA_DiegoOW_TEACH_BACK);
	Info_AddChoice(DIA_DiegoOW_Teach,B_BuildLearnAttributeString(ATR_DEXTERITY,1),DIA_DiegoOW_TEACHDEX_1);
	Info_AddChoice(DIA_DiegoOW_Teach,B_BuildLearnAttributeString(ATR_DEXTERITY,5),DIA_DiegoOW_TEACHDEX_5);
	Info_AddChoice(DIA_DiegoOW_Teach,B_BuildLearnAttributeString(ATR_STRENGTH,1),DIA_DiegoOW_TEACHSTR_1);
	Info_AddChoice(DIA_DiegoOW_Teach,B_BuildLearnAttributeString(ATR_STRENGTH,5),DIA_DiegoOW_TEACHSTR_5);
};

instance DIA_DiegoOW_Teach(C_Info)
{
	npc = PC_ThiefOW;
	nr = 100;
	condition = DIA_DiegoOW_Teach_Condition;
	information = DIA_DiegoOW_Teach_Info;
	permanent = TRUE;
	description = "Ты можешь научить меня чему-нибудь?";
};


func int DIA_DiegoOW_Teach_Condition()
{
	return TRUE;
};

func void DIA_DiegoOW_Teach_Info()
{
	AI_Output(other,self,"DIA_DiegoOW_Teach_15_00");	//Ты можешь научить меня чему-нибудь?
	AI_Output(self,other,"DIA_Addon_DiegoOW_Teach_11_01");	//Конечно. Что ты хочешь знать?
	if(DiegoOW_Teach == FALSE)
	{
		Log_CreateTopic(TOPIC_OutTeacher,LOG_NOTE);
		B_LogEntry(TOPIC_OutTeacher,"Diego can help me to increase my strength and dexterity.");
		DiegoOW_Teach = TRUE;
	};
	Diego_MerkeDEX = ATR_Training[ATR_DEXTERITY];
	Diego_MerkeSTR = ATR_Training[ATR_STRENGTH];
	B_BuildLearnDialog_Diego_OW();
};

func void DIA_DiegoOW_TEACH_BACK()
{
	if(ATR_Training[ATR_DEXTERITY] > Diego_MerkeDEX)
	{
		AI_Output(self,other,"DIA_Addon_DiegoOW_Teach_11_02");	//Ты уже стал более ловким.
	};
	if(ATR_Training[ATR_STRENGTH] > Diego_MerkeSTR)
	{
		AI_Output(self,other,"DIA_Addon_DiegoOW_Teach_11_03");	//(оценивающе) Очень хорошо. Твоя сила увеличилась.
	};
	Info_ClearChoices(DIA_DiegoOW_Teach);
};

func void DIA_DiegoOW_TEACHDEX_1()
{
	if(B_TeachAttributePoints(self,other,ATR_DEXTERITY,1,T_MAX))
	{
		B_BuildLearnDialog_Diego_OW();
	};
};

func void DIA_DiegoOW_TEACHDEX_5()
{
	if(B_TeachAttributePoints(self,other,ATR_DEXTERITY,5,T_MAX))
	{
		B_BuildLearnDialog_Diego_OW();
	};
};

func void DIA_DiegoOW_TEACHSTR_1()
{
	if(B_TeachAttributePoints(self,other,ATR_STRENGTH,1,T_MED))
	{
		B_BuildLearnDialog_Diego_OW();
	};
};

func void DIA_DiegoOW_TEACHSTR_5()
{
	if(B_TeachAttributePoints(self,other,ATR_STRENGTH,5,T_MED))
	{
		B_BuildLearnDialog_Diego_OW();
	};
};

instance DIA_Addon_ThiefOW_Together(C_Info)
{
	npc = PC_ThiefOW;
	nr = 11;
	condition = DIA_Addon_ThiefOW_Together_Condition;
	information = DIA_Addon_ThiefOW_Together_Info;
	description = "Let's go together.";
};


func int DIA_Addon_ThiefOW_Together_Condition()
{
	return TRUE;
};

func void DIA_Addon_ThiefOW_Together_Info()
{
	DIA_Common_LetsGoTogether();
	AI_Output(self,other,"DIA_Addon_Diego_Together_11_01");	//To the pass? Why not...
	AI_Output(self,other,"DIA_Addon_Diego_Together_11_02");	//You go first. You've only just come from there.
	AI_Output(self,other,"DIA_Addon_Diego_Together_11_03");	//But don't even think about going too close to the castle, or to the orc wall.
	AI_Output(self,other,"DIA_Addon_Diego_Together_11_04");	//Also, we need to avoid all fortified camps of the paladins.
	AI_Output(self,other,"DIA_Addon_Diego_Together_11_05");	//I have just escaped from one, and I don't intend to go back to toiling in one of the mines.
	AI_Output(self,other,"DIA_Addon_Diego_Together_11_06");	//And it goes without saying that we're not going near any dragons.
	AI_Output(self,other,"DIA_Addon_Diego_Together_11_07");	//Let me know when you're ready.
};


instance DIA_Addon_ThiefOW_ComeOn(C_Info)
{
	npc = PC_ThiefOW;
	nr = 12;
	condition = DIA_Addon_ThiefOW_ComeOn_Condition;
	information = DIA_Addon_ThiefOW_ComeOn_Info;
	permanent = TRUE;
	description = "Come with me.";
};


func int DIA_Addon_ThiefOW_ComeOn_Condition()
{
	if((self.aivar[AIV_PARTYMEMBER] == FALSE) && Npc_KnowsInfo(other,DIA_Addon_ThiefOW_Together) && (Diego_angekommen == FALSE))
	{
		return TRUE;
	};
};

func void DIA_Addon_ThiefOW_ComeOn_Info()
{
	AI_Output(other,self,"DIA_Addon_Diego_ComeOn_15_00");	//Come with me.
	if(C_DiegoTooFar(0))
	{
		AI_Output(self,other,"DIA_Addon_Diego_ComeOn_11_01");	//That's the wrong direction!
		AI_StopProcessInfos(self);
	}
	else
	{
		AI_Output(self,other,"DIA_Addon_Diego_ComeOn_11_02");	//All right.
		AI_StopProcessInfos(self);
		Npc_ExchangeRoutine(self,"FOLLOW");
		self.aivar[AIV_PARTYMEMBER] = TRUE;
	};
};


instance DIA_Addon_ThiefOW_GoHome(C_Info)
{
	npc = PC_ThiefOW;
	nr = 13;
	condition = DIA_Addon_ThiefOW_GoHome_Condition;
	information = DIA_Addon_ThiefOW_GoHome_Info;
	permanent = TRUE;
	description = "Wait here.";
};


func int DIA_Addon_ThiefOW_GoHome_Condition()
{
	if(self.aivar[AIV_PARTYMEMBER] == TRUE)
	{
		return TRUE;
	};
};

func void DIA_Addon_ThiefOW_GoHome_Info()
{
	var int location;
	location = C_DiegoTooFar(1000);
	AI_Output(other,self,"DIA_Addon_Diego_WarteHier_15_00");	//Wait here!
	if(location == LOC_OW_XARDAS)
	{
		AI_Output(self,other,"DIA_Addon_Diego_GoHome_11_02");	//I'll wait by the tower outside.
		AI_StopProcessInfos(self);
		self.aivar[AIV_PARTYMEMBER] = FALSE;
		Npc_ExchangeRoutine(self,"XARDAS");
	}
	else if(location == LOC_OW_FAJETHMINE)
	{
		AI_Output(self,other,"DIA_Addon_Diego_GoHome_11_03");	//I'll wait near the mine.
		AI_StopProcessInfos(self);
		self.aivar[AIV_PARTYMEMBER] = FALSE;
		Npc_ExchangeRoutine(self,"FAJETH");
	}
	else if(location == LOC_OW_SILVESTROMINE)
	{
		AI_Output(self,other,"DIA_Addon_Diego_GoHome_11_04");	//I'll wait in front of the mine.
		AI_StopProcessInfos(self);
		self.aivar[AIV_PARTYMEMBER] = FALSE;
		Npc_ExchangeRoutine(self,"SILVESTRO");
	}
	else if(location == LOC_OW_GRIMESMINE)
	{
		AI_Output(self,other,"DIA_Addon_Diego_GoHome_11_05");	//I'll wait close by.
		AI_StopProcessInfos(self);
		self.aivar[AIV_PARTYMEMBER] = FALSE;
		Npc_ExchangeRoutine(self,"GRIMES");
	}
	else if(Npc_GetDistToWP(self,"LOCATION_02_05") < 15000)
	{
		if(Npc_GetDistToWP(self,"LOCATION_02_05") < 2000)
		{
			AI_Output(self,other,"DIA_Addon_Diego_GoHome_11_01");	//Okay.
		}
		else
		{
			AI_Output(self,other,"DIA_Addon_Diego_GoHome_11_06");	//No. I'm going back to the cave.
			AI_Output(self,other,"DIA_Addon_Diego_GoHome_11_07");	//Come and see me when you're done here.
			AI_Output(self,other,"DIA_Addon_Diego_GoHome_11_08");	//But don't wait too long, or I'm going back by myself.
		};
		AI_StopProcessInfos(self);
		self.aivar[AIV_PARTYMEMBER] = FALSE;
		Npc_ExchangeRoutine(self,"START");
	}
	else
	{
		AI_Output(self,other,"DIA_Addon_Diego_GoHome_11_09");	//You've got to be kidding. We're supposed to split up? Here?
		AI_Output(self,other,"DIA_Addon_Diego_GoHome_11_10");	//Over my dead body!
		AI_Output(self,other,"DIA_Addon_Diego_GoHome_11_11");	//We're going to the pass now - together.
	};
};

func void B_Addon_Diego_WillWaitOutside()
{
	AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_00");	//Go ahead and take a look around - I'll be waiting outside.
};

var int Diego_TooFarComment;
var int Diego_BurgVariation;
var int Diego_FajethVariation;
var int Diego_SilvestroVariation;
var int Diego_GrimesVariation;
var int Diego_XardasVariation;
var int Diego_IceVariation;

instance DIA_Addon_ThiefOW_TooFar(C_Info)
{
	npc = PC_ThiefOW;
	nr = 14;
	condition = DIA_Addon_ThiefOW_TooFar_Condition;
	information = DIA_Addon_ThiefOW_TooFar_Info;
	permanent = TRUE;
	important = TRUE;
};


func int DIA_Addon_ThiefOW_TooFar_Condition()
{
	if(self.aivar[AIV_PARTYMEMBER] == TRUE)
	{
		if(C_DiegoTooFar(0))
		{
			if(Diego_TooFarComment == FALSE)
			{
				return TRUE;
			};
		}
		else
		{
			Diego_TooFarComment = FALSE;
		};
	};
	return FALSE;
};

func void DIA_Addon_ThiefOW_TooFar_Info()
{
	var int location;
	location = C_DiegoTooFar(1000);
	if(location == LOC_OW_ANGAR)
	{
		AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_02");	//There's something eerie about this old tomb.
		AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_03");	//Let's rather walk around it.
	}
	else if(location == LOC_OW_ICEDRAGON)
	{
		if(Diego_IceVariation == 0)
		{
			AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_04");	//That's the entrance to the former New Camp.
			AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_05");	//I'm sure that a dragon has made himself at home in there.
			Diego_IceVariation = 1;
		};
		AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_01");	//To get to the pass, we'll have to go in the other direction.
	}
	else if(location == LOC_OW_SWAMPDRAGON)
	{
		AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_06");	//This swamp is a dead end.
		AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_07");	//I wouldn't be surprised if there's even a dragon lurking for us inside.
		AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_08");	//Let's not go in there.
	}
	else if(location == LOC_OW_FIREDRAGON)
	{
		AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_09");	//If we keep walking up the mountain, we're sure to meet a dragon.
		AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_10");	//And I would love to get to Khorinis ALIVE.
		AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_11");	//Let's take a different path.
	}
	else if(location == LOC_OW_LAKE)
	{
		AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_12");	//This lake doesn't lead us anywhere.
		AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_13");	//To get to the pass, we'll have to go in the other direction!
	}
	else if(location == LOC_OW_XARDAS)
	{
		if(Diego_XardasVariation == 0)
		{
			AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_14");	//This is the old tower of Xardas. He made himself scarce long ago, of course.
			AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_15");	//I'm sure there must be some nasty surprises waiting in there.
			Diego_XardasVariation = 1;
		};
		B_Addon_Diego_WillWaitOutside();
		AI_StopProcessInfos(self);
		self.aivar[AIV_PARTYMEMBER] = FALSE;
		Npc_ExchangeRoutine(self,"XARDAS");
	}
	else if(location == LOC_OW_FAJETHMINE)
	{
		if(Diego_FajethVariation == 0)
		{
			AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_16");	//That's Fajeth's mine back there.
			AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_17");	//If you want to go there, count me out!
			Diego_FajethVariation = 1;
		}
		else
		{
			AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_18");	//I shall give that mine a wide berth!
		};
	}
	else if(location == LOC_OW_SILVESTROMINE)
	{
		if(Diego_SilvestroVariation == 0)
		{
			AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_19");	//That's the mine where they took me when I came back with the penal convoy.
			AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_20");	//I'm sure that NOBODY'S still alive in there.
			B_Addon_Diego_WillWaitOutside();
			AI_Output(self,other,"DIA_Addon_Diego_TooFar_Add_11_20");	//But if you take too long, I'll just go back to my camp.
			AI_Output(self,other,"DIA_Addon_Diego_TooFar_Add_11_21");	//Unless you want me to wait here for you.
			Diego_SilvestroVariation = 1;
		}
		else
		{
			B_Addon_Diego_WillWaitOutside();
		};
		AI_StopProcessInfos(self);
		self.aivar[AIV_PARTYMEMBER] = FALSE;
		Npc_ExchangeRoutine(self,"SILVESTRO");
	}
	else if(location == LOC_OW_GRIMESMINE)
	{
		if(Diego_GrimesVariation == 0)
		{
			AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_21");	//This is one of the new mines of the paladins.
			AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_22");	//I've never been there - and I'm not going to go there either.
			Diego_GrimesVariation = 1;
		}
		else
		{
			AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_23");	//Let's give that mine a wide berth.
		};
	}
	else if(location == LOC_OW_OLDCAMP)
	{
		if(Diego_BurgVariation == 0)
		{
			AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_24");	//Suicidal, are you? Just stay well away from that castle.
			Diego_BurgVariation = 1;
		}
		else if(Diego_BurgVariation == 1)
		{
			AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_25");	//Hey, are you even listening to me?! Stay away from the castle!
			Diego_BurgVariation = 2;
		}
		else
		{
			AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_26");	//What part of 'Stay away from the castle' is unclear?
			Diego_BurgVariation = 1;
		};
	}
	else if(location == LOC_OW_ORCBARRIER)
	{
		AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_27");	//We can't continue here. The orc barrier is too dangerous.
		AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_28");	//I think it would be better if we headed west again and walked around to the other side.
	}
	else if(location == LOC_OW_ORCBARRIER_FAR)
	{
		AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_29");	//If we continue in this direction, we'll only end up at the orc barrier again.
		AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_30");	//Let's go to the pass!
	}
	else if(location == LOC_OW_ROCKDRAGON)
	{
		AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_09");	//If we keep walking up the mountain, we're sure to meet a dragon.
		AI_Output(self,other,"DIA_Addon_Diego_TooFar_11_08");	//Let's not go in there.
	};
	Diego_TooFarComment = TRUE;
	Info_ClearChoices(DIA_Addon_ThiefOW_TooFar);
	Info_AddChoice(DIA_Addon_ThiefOW_TooFar,"Подожди здесь!",DIA_Addon_ThiefOW_GoHome_Info);
	Info_AddChoice(DIA_Addon_ThiefOW_TooFar,"Пойдем со мной.",DIA_Addon_ThiefOW_ComeOn_Info);
};

func void B_Diego_WirSindDa()
{
	AI_Output(self,other,"DIA_Addon_Diego_Angekommen_11_02");	//I shall go the rest of the way by myself.
	AI_Output(self,other,"DIA_Addon_Diego_Angekommen_11_03");	//I have a few things to take care of before I can return to Khorinis.
	AI_Output(self,other,"DIA_Addon_Diego_Angekommen_11_04");	//Thank you, my friend. I'll see you in town.
	AI_StopProcessInfos(self);
	self.aivar[AIV_PARTYMEMBER] = FALSE;
	Npc_ExchangeRoutine(self,"PASS");
	Diego_angekommen = TRUE;
};


instance DIA_Addon_ThiefOW_Angekommen(C_Info)
{
	npc = PC_ThiefOW;
	nr = 1;
	condition = DIA_Addon_ThiefOW_Angekommen_Condition;
	information = DIA_Addon_ThiefOW_Angekommen_Info;
	important = TRUE;
};


func int DIA_Addon_ThiefOW_Angekommen_Condition()
{
	if((self.aivar[AIV_PARTYMEMBER] == TRUE) && !Npc_KnowsInfo(other,DIA_Addon_ThiefOW_Nostalgie))
	{
		if(Npc_GetDistToWP(self,"OW_VM_ENTRANCE") < 800)
		{
			return TRUE;
		};
	};
};

func void DIA_Addon_ThiefOW_Angekommen_Info()
{
	AI_Output(self,other,"DIA_Addon_Diego_Angekommen_11_01");	//Right, here we are.
	B_GivePlayerXP(500);
	B_Diego_WirSindDa();
};


instance DIA_Addon_ThiefOW_Nostalgie(C_Info)
{
	npc = PC_ThiefOW;
	nr = 1;
	condition = DIA_Addon_ThiefOW_Nostalgie_Condition;
	information = DIA_Addon_ThiefOW_Nostalgie_Info;
	important = TRUE;
};


func int DIA_Addon_ThiefOW_Nostalgie_Condition()
{
	if(self.aivar[AIV_PARTYMEMBER] == TRUE)
	{
		if(Npc_GetDistToWP(self,"WP_INTRO14") < 2000)
		{
			return TRUE;
		};
	};
};

func void DIA_Addon_ThiefOW_Nostalgie_Info()
{
	AI_Output(self,other,"DIA_Addon_Diego_Nostalgie_11_01");	//Remember, back then?
	AI_Output(self,other,"DIA_Addon_Diego_Nostalgie_11_02");	//When we met here for the first time?
	AI_Output(self,other,"DIA_Addon_Diego_Nostalgie_11_03");	//It's been ages ...
	AI_Output(self,other,"DIA_Addon_Diego_Nostalgie_11_04");	//There was something ELSE in this place - hmm - damn! I just can't remember.
	AI_Output(self,other,"DIA_Addon_Diego_Nostalgie_11_05");	//Whatever...
	Diego_Nostalgie = TRUE;
	B_GivePlayerXP(1000);
	PrintScreen(NAME_Addon_NostalgieBonus,-1,57,FONT_Screen,2);
	B_Diego_WirSindDa();
};


instance DIA_Addon_ThiefOW_PERM(C_Info)
{
	npc = PC_ThiefOW;
	nr = 10;
	condition = DIA_Addon_ThiefOW_PERM_Condition;
	information = DIA_Addon_ThiefOW_PERM_Info;
	permanent = TRUE;
	description = "Everything all right?";
};


func int DIA_Addon_ThiefOW_PERM_Condition()
{
	if(Npc_KnowsInfo(other,DIA_DiegoOW_Perm) && Npc_KnowsInfo(other,DIA_Addon_ThiefOW_Together))
	{
		return TRUE;
	};
};

func void DIA_Addon_ThiefOW_PERM_Info()
{
	AI_Output(other,self,"DIA_Addon_Diego_PERM_15_00");	//How's it going?
	if(self.attribute[ATR_HITPOINTS] <= (self.attribute[ATR_HITPOINTS_MAX] / 2))
	{
		AI_Output(self,other,"DIA_Addon_Diego_PERM_11_01");	//I could use a healing potion. You wouldn't happen to have one for me?
	}
	else if((self.aivar[AIV_PARTYMEMBER] == FALSE) && (Diego_angekommen == FALSE))
	{
		AI_Output(self,other,"DIA_Addon_Diego_PERM_11_02");	//Let me know when you want to get started.
	}
	else if(Diego_angekommen == TRUE)
	{
		AI_Output(self,other,"DIA_Addon_Diego_PERM_11_03");	//Fine. I'm just taking a brief rest.
	}
	else
	{
		AI_Output(self,other,"DIA_Addon_Diego_PERM_11_04");	//Fine.
	};
};

