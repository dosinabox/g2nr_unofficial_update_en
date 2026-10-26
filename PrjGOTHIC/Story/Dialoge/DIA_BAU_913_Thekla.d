
var int Thekla_GaveStew_Guild;
var int Thekla_GaveStew_Bullco;
var int Thekla_GaveStew_Sagitta;
var int Thekla_GaveStew_Bennet;
var int Thekla_GaveStew_Dragons;
var int Thekla_PromisedStew;

func int C_TheklaCanGiveStew_Guild()
{
	if(Thekla_GaveStew_Guild == FALSE)
	{
		if((other.guild != GIL_NONE) && (other.guild != GIL_MIL))
		{
			return TRUE;
		};
	};
	return FALSE;
};

func int C_TheklaCanGiveStew_Bullco()
{
	if(Thekla_GaveStew_Bullco == FALSE)
	{
		if(Kapitel <= 3)
		{
			if(!Npc_IsDead(Bullco))
			{
				if(SLD_Bullco_Defeated == TRUE)
				{
					return TRUE;
				};
				if(SLD_Bullco_Defeated_SC == TRUE)
				{
					return TRUE;
				};
			};
			if(SLD_Sylvio_Defeated_SC == TRUE)
			{
				return TRUE;
			};
		};
	};
	return FALSE;
};

func int C_TheklaCanGiveStew_Dragons()
{
	if(Thekla_GaveStew_Dragons == FALSE)
	{
		if((MIS_Thekla_Paket == LOG_SUCCESS) && (Kapitel >= 5))
		{
			return TRUE;
		};
	};
	return FALSE;
};

func int TheklaStewsGiven()
{
	return Thekla_GaveStew_Guild + Thekla_GaveStew_Bullco + Thekla_GaveStew_Sagitta + Thekla_GaveStew_Bennet + Thekla_GaveStew_Dragons;
};

func int C_Thekla_BennetNews()
{
	if((Kapitel == 3) && (MIS_RescueBennet != LOG_SUCCESS) && (Thekla_PromisedStew == FALSE))
	{
		if(other.guild == GIL_SLD)
		{
			return TRUE;
		};
		if(TheklaStewsGiven() > 0)
		{
			return TRUE;
		};
	};
	if((Kapitel <= 4) && (MIS_RescueBennet == LOG_SUCCESS) && (Thekla_GaveStew_Bennet == FALSE))
	{
		return TRUE;
	};
	return FALSE;
};

func void B_Thekla_BennetNews()
{
	if((Kapitel == 3) && (MIS_RescueBennet != LOG_SUCCESS) && (Thekla_PromisedStew == FALSE))
	{
		if((other.guild == GIL_SLD) || (TheklaStewsGiven() > 0))
		{
			AI_Output(self,other,"DIA_Thekla_PERM_17_14");	//These militia bastards threw Bennet in the hole.
			AI_Output(self,other,"DIA_Thekla_PERM_17_15");	//Do me a favor and get him out of there, will you? In the meantime, I'll cook you some yummy stew.
			Thekla_PromisedStew = TRUE;
			if(MIS_RescueBennet != LOG_RUNNING)
			{
				MIS_RescueBennet = LOG_RUNNING;
				Log_CreateTopic(TOPIC_RescueBennet,LOG_MISSION);
				Log_SetTopicStatus(TOPIC_RescueBennet,LOG_RUNNING);
				B_LogEntry(TOPIC_RescueBennet,"Bennet the smith has been arrested by the paladins in the city.");
			};
		};
	}
	else if((Kapitel <= 4) && (MIS_RescueBennet == LOG_SUCCESS) && (Thekla_GaveStew_Bennet == FALSE))
	{
		AI_Output(self,other,"DIA_Thekla_PERM_17_13");	//I heard you helped Bennet get out of jail. Good job, kid.
		B_GiveInvItems(self,other,ItFo_XPStew,1);
		Thekla_GaveStew_Bennet = TRUE;
	};
};

instance DIA_Thekla_EXIT(C_Info)
{
	npc = BAU_913_Thekla;
	nr = 999;
	condition = DIA_Thekla_EXIT_Condition;
	information = DIA_Thekla_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


func int DIA_Thekla_EXIT_Condition()
{
	return TRUE;
};

func void DIA_Thekla_EXIT_Info()
{
	if(C_Thekla_BennetNews())
	{
		B_Thekla_BennetNews();
	};
	AI_StopProcessInfos(self);
};


instance DIA_Thekla_HALLO(C_Info)
{
	npc = BAU_913_Thekla;
	nr = 1;
	condition = DIA_Thekla_HALLO_Condition;
	information = DIA_Thekla_HALLO_Info;
	important = TRUE;
};


func int DIA_Thekla_HALLO_Condition()
{
	if(!C_TheklaCanGiveStew_Bullco() && !C_Thekla_BennetNews() && (self.aivar[AIV_TalkedToPlayer] == FALSE))
	{
		if((other.guild != GIL_SLD) && (other.guild != GIL_DJG))
		{
			return TRUE;
		};
	};
};

func void DIA_Thekla_HALLO_Info()
{
	AI_Output(self,other,"DIA_Thekla_HALLO_17_00");	//What are you doing here in my kitchen?
};


instance DIA_Thekla_Lecker(C_Info)
{
	npc = BAU_913_Thekla;
	nr = 2;
	condition = DIA_Thekla_Lecker_Condition;
	information = DIA_Thekla_Lecker_Info;
	description = "Something smells delicious here!";
};


func int DIA_Thekla_Lecker_Condition()
{
	if(other.guild == GIL_NONE)
	{
		return TRUE;
	};
};

func void DIA_Thekla_Lecker_Info()
{
	AI_Output(other,self,"DIA_Thekla_Lecker_15_00");	//Something smells delicious here!
	AI_Output(self,other,"DIA_Thekla_Lecker_17_01");	//Oh yes! I know the likes of you! They're swarming all over the place.
	AI_Output(self,other,"DIA_Thekla_Lecker_17_02");	//First they try to get on your good side, and then, when you need them, they're nowhere to be seen!
};


instance DIA_Thekla_Arbeit(C_Info)
{
	npc = BAU_913_Thekla;
	nr = 4;
	condition = DIA_Thekla_Arbeit_Condition;
	information = DIA_Thekla_Arbeit_Info;
	description = "I'm looking for work...";
};


func int DIA_Thekla_Arbeit_Condition()
{
	if(other.guild == GIL_NONE)
	{
		return TRUE;
	};
};

func void DIA_Thekla_Arbeit_Info()
{
	AI_Output(other,self,"DIA_Thekla_Arbeit_15_00");	//I'm looking for work...
	AI_Output(self,other,"DIA_Thekla_Arbeit_17_01");	//You want to work here on the farm?
	AI_Output(self,other,"DIA_Thekla_Arbeit_17_02");	//Only Onar can decide that. The farm is his, and so's the entire valley.
};


instance DIA_Thekla_WannaJoin(C_Info)
{
	npc = BAU_913_Thekla;
	nr = 5;
	condition = DIA_Thekla_WannaJoin_Condition;
	information = DIA_Thekla_WannaJoin_Info;
	description = "Actually, I was planning to join the mercenaries...";
};


func int DIA_Thekla_WannaJoin_Condition()
{
	if((other.guild == GIL_NONE) && Npc_KnowsInfo(other,DIA_Thekla_Arbeit))
	{
		return TRUE;
	};
};

func void DIA_Thekla_WannaJoin_Info()
{
	AI_Output(other,self,"DIA_Thekla_WannaJoin_15_00");	//Actually, I was planning to join the mercenaries ..
	AI_Output(self,other,"DIA_Thekla_WannaJoin_17_01");	//So you're another of those felons from the penal colony?
	AI_Output(self,other,"DIA_Thekla_WannaJoin_17_02");	//I might have known! Just leave me alone! There's already enough of your kind around here!
};


instance DIA_Thekla_Schlafen(C_Info)
{
	npc = BAU_913_Thekla;
	nr = 6;
	condition = DIA_Thekla_Schlafen_Condition;
	information = DIA_Thekla_Schlafen_Info;
	description = "I need a place to sleep.";
};


func int DIA_Thekla_Schlafen_Condition()
{
	if(other.guild == GIL_NONE)
	{
		return TRUE;
	};
};

func void DIA_Thekla_Schlafen_Info()
{
	AI_Output(other,self,"DIA_Thekla_Schlafen_15_00");	//I need a place to sleep.
	AI_Output(self,other,"DIA_Thekla_Schlafen_17_01");	//Don't even think about sleeping in my kitchen. Go find yourself a place in the barn.
};


instance DIA_Thekla_Problem(C_Info)
{
	npc = BAU_913_Thekla;
	nr = 7;
	condition = DIA_Thekla_Problem_Condition;
	information = DIA_Thekla_Problem_Info;
	description = "What's your problem with the mercenaries?";
};


func int DIA_Thekla_Problem_Condition()
{
	if((MIS_ReadyforChapter4 == FALSE) && Npc_KnowsInfo(other,DIA_Thekla_WannaJoin))
	{
		return TRUE;
	};
};

func void DIA_Thekla_Problem_Info()
{
	AI_Output(other,self,"DIA_Thekla_Problem_15_00");	//What's your problem with the mercenaries?
	AI_Output(self,other,"DIA_Thekla_Problem_17_01");	//Ah, those morons really get on my nerves! Especially Sylvio and his fat buddy Bullco.
	AI_Output(self,other,"DIA_Thekla_Problem_17_02");	//The two of them have been sitting in their corner for days now, making life miserable for me.
	AI_Output(self,other,"DIA_Thekla_Problem_17_03");	//The soup is too hot, the meat is too tough, et cetera and so forth.
	if((other.guild != GIL_SLD) && (other.guild != GIL_DJG))
	{
		AI_Output(other,self,"DIA_Thekla_Problem_15_04");	//Then why don't you do anything about it?
		AI_Output(self,other,"DIA_Thekla_Problem_17_05");	//And what am I to do, Mr. Smartypants? Whack them with my rolling pin? I can do that to the farmers, but these lowly bastards just hit back.
	};
};


instance DIA_Thekla_Manieren(C_Info)
{
	npc = BAU_913_Thekla;
	nr = 7;
	condition = DIA_Thekla_Manieren_Condition;
	information = DIA_Thekla_Manieren_Info;
	description = "Want me to teach the two of them some manners?";
};


func int DIA_Thekla_Manieren_Condition()
{
	if(Npc_KnowsInfo(other,DIA_Thekla_Problem) && (MIS_ReadyforChapter4 == FALSE))
	{
		if(!Npc_IsDead(Bullco) && (SLD_Bullco_Defeated == FALSE))
		{
			return TRUE;
		};
	};
};

func void DIA_Thekla_Manieren_Info()
{
	AI_Output(other,self,"DIA_Thekla_Manieren_15_00");	//Want me to teach the two of them some manners?
	AI_Output(self,other,"DIA_Thekla_Manieren_17_01");	//You had better not try that, honey. As far as I know, Sylvio has magic armor. He can't be defeated.
	AI_Output(other,self,"DIA_Thekla_Manieren_15_02");	//And what about Bullco?
	AI_Output(self,other,"DIA_Thekla_Manieren_17_03");	//That guy is strong as an ox. So far, he has flattened anyone who tried to mess with him or Sylvio.
};


instance DIA_Thekla_AfterFight(C_Info)
{
	npc = BAU_913_Thekla;
	nr = 7;
	condition = DIA_Thekla_AfterFight_Condition;
	information = DIA_Thekla_AfterFight_Info;
	important = TRUE;
};


func int DIA_Thekla_AfterFight_Condition()
{
	if(C_TheklaCanGiveStew_Bullco())
	{
		return TRUE;
	};
};

func void DIA_Thekla_AfterFight_Info()
{
	if(SLD_Bullco_Defeated == TRUE)
	{
		AI_Output(self,other,"DIA_Thekla_AfterFight_17_00");	//You really let Bullco have it, honey.
		AI_Output(self,other,"DIA_Thekla_AfterFight_17_01");	//Must have been an exhausting job to thrash that fat swine.
		if(Npc_KnowsInfo(other,DIA_Thekla_Manieren))
		{
			B_GivePlayerXP(XP_Thekla_BlameSylvio);
		};
	}
	else
	{
		AI_Output(self,other,"DIA_Thekla_AfterFight_17_02");	//That's quite a licking you took there, honey.
		if(Npc_KnowsInfo(other,DIA_Thekla_Manieren))
		{
			AI_Output(self,other,"DIA_Thekla_AfterFight_17_03");	//Didn't I tell you? Now you know what I mean.
		};
		AI_Output(other,self,"DIA_Thekla_AfterFight_15_04");	//I'm happy to see you're having fun.
		AI_Output(self,other,"DIA_Thekla_AfterFight_17_05");	//Now don't you pull a face like that. You're not the first one who got beaten up by that scum.
	};
	AI_Output(self,other,"DIA_Thekla_AfterFight_17_06");	//Here, have a bite to eat so you'll gain back your strength.
	AI_WaitTillEnd(other,self);
	B_GiveInvItems(self,other,ItFo_XPStew,1);
	Thekla_GaveStew_Bullco = TRUE;
};


instance DIA_Thekla_SagittaPaket(C_Info)
{
	npc = BAU_913_Thekla;
	nr = 4;
	condition = DIA_Thekla_SagittaPaket_Condition;
	information = DIA_Thekla_SagittaPaket_Info;
	description = "Here's the package from Sagitta.";
};


func int DIA_Thekla_SagittaPaket_Condition()
{
	if(MIS_Thekla_Paket == LOG_RUNNING)
	{
		if(Npc_HasItems(other,ItMi_TheklasPaket))
		{
			return TRUE;
		};
		if(TheklasPaket_Open == TRUE)
		{
			if((Npc_HasItems(other,ItPl_Mana_Herb_01) >= 3) && Npc_HasItems(other,ItPl_Health_Herb_02) && Npc_HasItems(other,ItPl_Speed_Herb_01) && (Npc_HasItems(other,ItPl_Blueplant) >= 2))
			{
				return TRUE;
			};
		};
	};
};

func void DIA_Thekla_SagittaPaket_Info()
{
	AI_Output(other,self,"DIA_Thekla_SagittaPaket_15_00");	//Here's the package from Sagitta.
	if(Npc_HasItems(other,ItMi_TheklasPaket))
	{
		B_GiveInvItems(other,self,ItMi_TheklasPaket,1);
	}
	else
	{
		Npc_RemoveInvItems(other,ItPl_Mana_Herb_01,3);
		Npc_RemoveInvItems(other,ItPl_Health_Herb_02,1);
		Npc_RemoveInvItems(other,ItPl_Speed_Herb_01,1);
		Npc_RemoveInvItems(other,ItPl_Blueplant,2);
		AI_PrintScreen(PRINT_GivePlants,-1,YPOS_ItemGiven,FONT_ScreenSmall,2);
	};
	AI_Output(self,other,"DIA_Thekla_SagittaPaket_17_01");	//Thanks a lot. So you can make yourself useful after all.
	DIA_Common_So();
	AI_Output(self,other,"DIA_Thekla_PERM_17_10");	//All right. I'll be nice, then. Here. So you won't starve before my very eyes.
	B_GiveInvItems(self,other,ItFo_XPStew,1);
	Thekla_GaveStew_Sagitta = TRUE;
	MIS_Thekla_Paket = LOG_SUCCESS;
	B_GivePlayerXP(XP_TheklasPaket);
};


instance DIA_Thekla_BennetNews(C_Info)
{
	npc = BAU_913_Thekla;
	nr = 9;
	condition = DIA_Thekla_BennetNews_Condition;
	information = DIA_Thekla_BennetNews_Info;
	permanent = TRUE;
	important = TRUE;
};


func int DIA_Thekla_BennetNews_Condition()
{
	if(C_Thekla_BennetNews())
	{
		return TRUE;
	};
};

func void DIA_Thekla_BennetNews_Info()
{
	B_Thekla_BennetNews();
};


instance DIA_Thekla_PERM(C_Info)
{
	npc = BAU_913_Thekla;
	nr = 900;
	condition = DIA_Thekla_PERM_Condition;
	information = DIA_Thekla_PERM_Info;
	permanent = TRUE;
	description = "Can I have some more of your stew?";
};


func int DIA_Thekla_PERM_Condition()
{
	if(!TheklaStewsGiven())
	{
		DIA_Thekla_PERM.description = "I'm hungry!";
	}
	else
	{
		DIA_Thekla_PERM.description = "Can I have some more of your stew?";
	};
	return TRUE;
};

func void DIA_Thekla_PERM_Info()
{
	if(!TheklaStewsGiven())
	{
		AI_Output(other,self,"DIA_Thekla_Hunger_15_00");	//I'm hungry!
	}
	else
	{
		AI_Output(other,self,"DIA_Thekla_PERM_15_00");	//Can I have some more of your stew?
	};
	if(C_TheklaCanGiveStew_Guild())
	{
		if((other.guild == GIL_NOV) || (other.guild == GIL_KDF) || (other.guild == GIL_PAL))
		{
			AI_Output(self,other,"DIA_Thekla_Hunger_17_05");	//How could I refuse the request of a representative of Innos?
		}
		else
		{
			AI_Output(self,other,"DIA_Thekla_Hunger_17_03");	//Here, your grub.
		};
		B_GiveInvItems(self,other,ItFo_XPStew,1);
		Thekla_GaveStew_Guild = TRUE;
	}
	else if(C_Thekla_BennetNews())
	{
		B_Thekla_BennetNews();
	}
	else if(C_TheklaCanGiveStew_Dragons())
	{
		AI_Output(self,other,"DIA_Thekla_PERM_17_17");	//You're always hungry, aren't you? Just what is it you do all the time?
		AI_Output(other,self,"DIA_Thekla_PERM_15_18");	//I've done in a few dragons.
		AI_Output(self,other,"DIA_Thekla_PERM_17_19");	//Oh! I guess it's time for a hearty bowl of stew, then.
		B_GiveInvItems(self,other,ItFo_XPStew,1);
		Thekla_GaveStew_Dragons = TRUE;
	}
	else if(!TheklaStewsGiven())
	{
		if(other.guild == GIL_NONE)
		{
			AI_Output(self,other,"DIA_Thekla_Hunger_17_01");	//I don't dish out food to tramps. I only feed people who work.
			AI_Output(self,other,"DIA_Thekla_Hunger_17_02");	//(contemptuously) And that mercenary riffraff, of course.
		}
		else if(other.guild == GIL_MIL)
		{
			AI_Output(self,other,"DIA_Thekla_Hunger_17_04");	//We don't serve militiamen here.
		};
	}
	else if(MIS_Thekla_Paket == FALSE)
	{
		AI_Output(self,other,"DIA_Thekla_PERM_17_01");	//I haven't got any now.
		AI_Output(other,self,"DIA_Thekla_PERM_15_02");	//Not even a tiny bowl?
		AI_Output(self,other,"DIA_Thekla_PERM_17_03");	//No.
		AI_Output(other,self,"DIA_Thekla_PERM_15_04");	//Can I lick the pot, then?
		AI_Output(self,other,"DIA_Thekla_PERM_17_05");	//Will you cut it out!
		AI_Output(self,other,"DIA_Thekla_PERM_17_06");	//If you're so keen on my stew, you'll have to do something to get it.
		AI_Output(other,self,"DIA_Thekla_PERM_15_07");	//What?
		AI_Output(self,other,"DIA_Thekla_PERM_17_08");	//Go see Sagitta, the healer who lives behind Sekob's farm, and bring me a package of her herbs.
		AI_Output(self,other,"DIA_Thekla_PERM_17_09");	//If you bring me the herbs, I'll make you some stew.
		MIS_Thekla_Paket = LOG_RUNNING;
		Log_CreateTopic(TOPIC_TheklaEintopf,LOG_MISSION);
		Log_SetTopicStatus(TOPIC_TheklaEintopf,LOG_RUNNING);
		B_LogEntry(TOPIC_TheklaEintopf,"If I bring Thekla the herbs from Sagitta the healer, she'll cook another stew for me. Sagitta lives behind Sekob's farm.");
	}
	else if(MIS_Thekla_Paket == LOG_RUNNING)
	{
		AI_Output(self,other,"DIA_Thekla_PERM_17_21");	//No herbs, no stew - understood?
	}
	else if(Kapitel <= 2)
	{
		AI_Output(self,other,"DIA_Thekla_PERM_17_11");	//Hey, hey, hey, not so greedy! I'll let you know when I have anything else for you to do.
		AI_Output(self,other,"DIA_Thekla_PERM_17_12");	//And THEN you can have more stew, got it?
	}
	else if(Kapitel <= 4)
	{
		AI_Output(self,other,"DIA_Thekla_PERM_17_16");	//I've got nothing left. Come back later.
	}
	else
	{
		AI_Output(self,other,"DIA_Thekla_PERM_17_20");	//That was it. No more stew left over.
	};
};

