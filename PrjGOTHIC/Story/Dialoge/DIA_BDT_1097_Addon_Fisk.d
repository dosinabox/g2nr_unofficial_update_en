
var int Fisk_Trade;

func void B_Fisk_Trade()
{
	if(Fisk_Trade == FALSE)
	{
		AI_Output(self,other,"DIA_Addon_Fisk_Hi_12_01");	//My hut is right behind Esteban. So if you need anything, come on by.
		Log_CreateTopic(TOPIC_Addon_BDT_Trader,LOG_NOTE);
		B_LogEntry(TOPIC_Addon_BDT_Trader,"Fisk deals in all sorts of wares.");
		Fisk_Trade = TRUE;
	};
};

instance DIA_Addon_Fisk_EXIT(C_Info)
{
	npc = BDT_1097_Addon_Fisk;
	nr = 999;
	condition = DIA_Addon_Fisk_EXIT_Condition;
	information = DIA_Addon_Fisk_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


func int DIA_Addon_Fisk_EXIT_Condition()
{
	return TRUE;
};

func void DIA_Addon_Fisk_EXIT_Info()
{
	B_Fisk_Trade();
	B_EquipTrader(self);
	AI_StopProcessInfos(self);
};


instance DIA_Addon_Fisk_Hi(C_Info)
{
	npc = BDT_1097_Addon_Fisk;
	nr = 1;
	condition = DIA_Addon_Fisk_Hi_Condition;
	information = DIA_Addon_Fisk_Hi_Info;
	important = TRUE;
};


func int DIA_Addon_Fisk_Hi_Condition()
{
	if(!Npc_KnowsInfo(other,DIA_Addon_Snaf_HOCH))
	{
		if(Npc_GetDistToWP(self,"BL_INN_UP_06") > 500)
		{
			return TRUE;
		};
	};
};

func void DIA_Addon_Fisk_Hi_Info()
{
	AI_Output(self,other,"DIA_Addon_Fisk_Hi_12_00");	//Hey, if you're looking for a decent trader here in the camp, then you just found him.
	B_Fisk_Trade();
	AI_StopProcessInfos(self);
	Npc_ExchangeRoutine(self,"START");
};


instance DIA_Addon_Fisk_Trade(C_Info)
{
	npc = BDT_1097_Addon_Fisk;
	nr = 888;
	condition = DIA_Addon_Fisk_Trade_Condition;
	information = DIA_Addon_Fisk_Trade_Info;
	permanent = TRUE;
	trade = TRUE;
	description = DIALOG_TRADE_v2;
};


func int DIA_Addon_Fisk_Trade_Condition()
{
	if(Fisk_Trade == TRUE)
	{
		if(Npc_KnowsInfo(other,DIA_Addon_Fisk_Meeting))
		{
			return TRUE;
		};
		if(Npc_GetDistToWP(self,"BL_INN_UP_06") > 500)
		{
			return TRUE;
		};
	};
};

func void DIA_Addon_Fisk_Trade_Info()
{
	B_Say(other,self,"$TRADE_2");
	B_GiveTradeInv(self);
	Trade_IsActive = TRUE;
	B_RefreshTraderAmmo(self,25);
};


var int Fisk_LostLockpicks;

func void B_Fisk_LostLockpicks()
{
	AI_Output(self,other,"DIA_Addon_Fisk_Attentat_12_03");	//I paid a lot of gold for my last delivery.
	AI_Output(self,other,"DIA_Addon_Fisk_Attentat_12_04");	//But it never came! Some swine made off with it.
	AI_Output(self,other,"DIA_Addon_Fisk_Attentat_12_05");	//(outraged) I've been robbed - probably by some of our own people!
	Fisk_LostLockpicks = TRUE;
};

instance DIA_Addon_Fisk_Attentat(C_Info)
{
	npc = BDT_1097_Addon_Fisk;
	nr = 2;
	condition = DIA_Addon_Fisk_Attentat_Condition;
	information = DIA_Addon_Fisk_Attentat_Info;
	description = DIALOG_ADDON_ATTENTAT_DESCRIPTION;
};


func int DIA_Addon_Fisk_Attentat_Condition()
{
	if((MIS_Judas == LOG_RUNNING) && !Npc_KnowsInfo(other,DIA_Addon_Snaf_HOCH))
	{
		return TRUE;
	};
};

func void DIA_Addon_Fisk_Attentat_Info()
{
	B_Say(other,self,"$ATTENTAT_ADDON_DESCRIPTION");
	AI_Output(self,other,"DIA_Addon_Fisk_Attentat_12_00");	//Listen, I don't want anything to do with that business, got it!
	if(Fisk_LostLockpicks == FALSE)
	{
		AI_Output(self,other,"DIA_Addon_Fisk_Attentat_12_01");	//(innocently) I have my own worries, I'm a victim myself.
		AI_Output(other,self,"DIA_Addon_Fisk_Attentat_15_02");	//In what way?
		B_Fisk_LostLockpicks();
	};
};


instance DIA_Addon_Fisk_Lieferung(C_Info)
{
	npc = BDT_1097_Addon_Fisk;
	nr = 3;
	condition = DIA_Addon_Fisk_Lieferung_Condition;
	information = DIA_Addon_Fisk_Lieferung_Info;
	description = "What sort of delivery?";
};


func int DIA_Addon_Fisk_Lieferung_Condition()
{
	if(Fisk_LostLockpicks == TRUE)
	{
		return TRUE;
	};
};

func void DIA_Addon_Fisk_Lieferung_Info()
{
	AI_Output(other,self,"DIA_Addon_Fisk_Lieferung_15_00");	//What sort of delivery?
	AI_Output(self,other,"DIA_Addon_Fisk_Lieferung_12_01");	//A packet of lock picks. Someone was supposed to get them from the pirates for me.
	AI_Output(self,other,"DIA_Addon_Fisk_Lieferung_12_02");	//But a guy named Juan snatched it away from me. (angry) Including the gold that I paid for it!
	AI_Output(self,other,"DIA_Addon_Fisk_Lieferung_12_03");	//The bastard is hiding somewhere in the swamp.
	MIS_Fisk_Lockpicks = LOG_RUNNING;
	Log_CreateTopic(TOPIC_Addon_Fisk,LOG_MISSION);
	Log_SetTopicStatus(TOPIC_Addon_Fisk,LOG_RUNNING);
	if(MIS_Addon_Bill_SearchAngusMurder == LOG_RUNNING)
	{
		B_LogEntries(TOPIC_Addon_Fisk,"A fellow named Juan stole the delivery (a package of lock picks) from Fisk. He is hiding somewhere in the swamp.");
		if(SC_Knows_JuanMurderedAngus == TRUE)
		{
			B_LogNextEntry(TOPIC_Addon_KillJuan,"A fellow named Juan stole the delivery (a package of lock picks) from Fisk, breaking the deal between bandits and pirates. He is hiding somewhere in the swamp.");
		}
		else
		{
			B_LogNextEntry(TOPIC_Addon_KillJuan,"A fellow named Juan stole the delivery (a package of lock picks) from Fisk, breaking the deal between bandits and pirates. He is hiding somewhere in the swamp. He may be responsible for the death of Angus and Hank.");
		};
	}
	else
	{
		B_LogEntry(TOPIC_Addon_Fisk,"A fellow named Juan stole the delivery (a package of lock picks) from Fisk. He is hiding somewhere in the swamp.");
	};
};

func void B_Addon_Fisk_AboutJuan()
{
	if(Npc_IsDead(Juan))
	{
		AI_Output(other,self,"DIA_Addon_Fisk_AboutJuan_15_00");	//He's dead.
		AI_Output(self,other,"DIA_Addon_Fisk_AboutJuan_12_01");	//Good, then he can't cause me any more trouble!
	}
	else
	{
		AI_Output(other,self,"DIA_Addon_Fisk_AboutJuan_15_02");	//He's still alive...
		AI_Output(self,other,"DIA_Addon_Fisk_AboutJuan_12_03");	//You let the swine live?
		AI_Output(other,self,"DIA_Addon_Fisk_AboutJuan_15_04");	//He wasn't alone...
		AI_Output(self,other,"DIA_Addon_Fisk_AboutJuan_12_05");	//Never mind - I can deal with those scumbags anyway...
	};
};

func void B_Addon_Fisk_Belohnung()
{
	AI_Output(self,other,"DIA_Addon_Fisk_Belohnung_12_00");	//As far as you are concerned...
	AI_Output(self,other,"DIA_Addon_Fisk_Belohnung_12_01");	//I have a pretty good relationship with Huno.
	AI_Output(self,other,"DIA_Addon_Fisk_Belohnung_12_02");	//I'll see to it that you get your armor cheap from now on.
	Huno_ArmorCheap = TRUE;
	if(other.guild == GIL_KDF)
	{
		AI_Output(self,other,"DIA_Addon_Fisk_Belohnung_12_03");	//And here, I once got this stone from Corristo.
		AI_Output(self,other,"DIA_Addon_Fisk_Belohnung_12_04");	//It's the only thing that survived my flight from the Barrier. I think you'll have more use for it than I do.
		B_GiveInvItems(self,other,ItMi_RuneBlank,1);
	}
	else
	{
		AI_Output(self,other,"DIA_Addon_Fisk_Belohnung_12_05");	//Also, I'll give you one of my weapons.
		if(other.HitChance[NPC_TALENT_2H] > other.HitChance[NPC_TALENT_1H])
		{
			B_GiveInvItems(self,other,ItMw_Streitaxt1,1);
		}
		else
		{
			B_GiveInvItems(self,other,ItMw_Bartaxt,1);
		};
	};
	AI_Output(self,other,"DIA_Addon_Fisk_Belohnung_12_06");	//(mischieviously) One hand washes the other - that hasn't changed since back then.
	MIS_Fisk_Lockpicks = LOG_SUCCESS;
	B_GivePlayerXP(XP_Addon_FiskPaket);
};


instance DIA_Addon_Fisk_GivePaket(C_Info)
{
	npc = BDT_1097_Addon_Fisk;
	nr = 4;
	condition = DIA_Addon_Fisk_GivePaket_Condition;
	information = DIA_Addon_Fisk_GivePaket_Info;
	description = "I have your package.";
};


func int DIA_Addon_Fisk_GivePaket_Condition()
{
	if(MIS_Fisk_Lockpicks == LOG_RUNNING)
	{
		if(Npc_HasItems(other,ItMi_Addon_Lennar_Paket))
		{
			return TRUE;
		};
		if(Npc_HasItems(other,ItMi_Addon_Fisk_Paket))
		{
			return TRUE;
		};
	};
};

func void DIA_Addon_Fisk_GivePaket_Info()
{
	AI_Output(other,self,"DIA_Addon_Fisk_GivePaket_15_00");	//I have your package.
	B_GiveInvItems(other,self,ItMi_Addon_Lennar_Paket,1);
	Npc_RemoveInvItems(self,ItMi_Addon_Lennar_Paket,1);
	B_GiveInvItems(other,self,ItMi_Addon_Fisk_Paket,1);
	Npc_RemoveInvItems(self,ItMi_Addon_Fisk_Paket,1);
	CreateInvItems(self,ItKe_Lockpick,Fisk_Lockpicks_amount);
	AI_Output(self,other,"DIA_Addon_Fisk_GivePaket_12_01");	//(pleased) Indeed! (suspiciously) What about Juan?
	B_Addon_Fisk_AboutJuan();
	B_Addon_Fisk_Belohnung();
};


instance DIA_Addon_Fisk_PaketOpen(C_Info)
{
	npc = BDT_1097_Addon_Fisk;
	nr = 5;
	condition = DIA_Addon_Fisk_PaketOpen_Condition;
	information = DIA_Addon_Fisk_PaketOpen_Info;
	description = "I opened your package!";
};


func int DIA_Addon_Fisk_PaketOpen_Condition()
{
	if(MIS_Fisk_Lockpicks == LOG_RUNNING)
	{
		if(LennarPaket_Open == TRUE)
		{
			return TRUE;
		};
		if(FiskPaket_Open == TRUE)
		{
			return TRUE;
		};
	};
};

func void DIA_Addon_Fisk_PaketOpen_Info()
{
	AI_Output(other,self,"DIA_Addon_Fisk_PaketOpen_15_00");	//I opened your package!
	AI_Output(self,other,"DIA_Addon_Fisk_PaketOpen_12_01");	//(laughs) Of course! You just couldn't wait, could you?
	AI_Output(self,other,"DIA_Addon_Fisk_PaketOpen_12_02");	//Do you at least still have the lock picks?
	AI_Output(self,other,"DIA_Addon_Fisk_PaketOpen_12_03");	//And even more importantly, what about Juan?
	B_Addon_Fisk_AboutJuan();
};


instance DIA_Addon_Fisk_GivePicks(C_Info)
{
	npc = BDT_1097_Addon_Fisk;
	nr = 6;
	condition = DIA_Addon_Fisk_GivePicks_Condition;
	information = DIA_Addon_Fisk_GivePicks_Info;
	permanent = TRUE;
	description = "Here's a dozen lock picks...";
};


func int DIA_Addon_Fisk_GivePicks_Condition()
{
	if((MIS_Fisk_Lockpicks == LOG_RUNNING) && Npc_KnowsInfo(other,DIA_Addon_Fisk_PaketOpen))
	{
		return TRUE;
	};
};

func void DIA_Addon_Fisk_GivePicks_Info()
{
	AI_Output(other,self,"DIA_Addon_Fisk_GivePicks_15_00");	//Here's a dozen lock picks...
	if(B_GiveInvItems(other,self,ItKe_Lockpick,Fisk_Lockpicks_amount))
	{
		AI_Output(self,other,"DIA_Addon_Fisk_GivePicks_12_01");	//Very good. Some people are already waiting for new merchandise.
		B_Addon_Fisk_Belohnung();
	}
	else
	{
		AI_Output(self,other,"DIA_Addon_Fisk_GivePicks_12_02");	//That isn't a dozen! (slyly) You're not trying to cheat me, are you?
	};
};


instance DIA_Addon_Fisk_Inspektor(C_Info)
{
	npc = BDT_1097_Addon_Fisk;
	nr = 7;
	condition = DIA_Addon_Fisk_Inspektor_Condition;
	information = DIA_Addon_Fisk_Inspektor_Info;
	description = "Juan worked for Esteban!";
};


func int DIA_Addon_Fisk_Inspektor_Condition()
{
	if(Npc_KnowsInfo(other,DIA_Addon_Fisk_Lieferung) && Npc_KnowsInfo(other,DIA_Addon_Tom_Esteban) && !Npc_KnowsInfo(other,DIA_Addon_Snaf_HOCH))
	{
		return TRUE;
	};
};

func void DIA_Addon_Fisk_Inspektor_Info()
{
	AI_Output(other,self,"DIA_Addon_Fisk_Inspektor_15_00");	//Juan worked for Esteban!
	AI_Output(self,other,"DIA_Addon_Fisk_Inspektor_12_01");	//(amazed) What?
	AI_Output(other,self,"DIA_Addon_Fisk_Inspektor_15_02");	//Don't play games with me! You knew about it!
	AI_Output(self,other,"DIA_Addon_Fisk_Inspektor_12_03");	//(calmly) Fine. You're right. But I hope you also realize why I didn't tell you about it.
	AI_Output(self,other,"DIA_Addon_Fisk_Inspektor_12_04");	//Everyone in the camp knows you work for Esteban.
	AI_Output(self,other,"DIA_Addon_Fisk_Inspektor_12_05");	//I don't have any desire to get dragged into this business just because you're hot for a red stone.
	Info_ClearChoices(DIA_Addon_Fisk_Inspektor);
	Info_AddChoice(DIA_Addon_Fisk_Inspektor,"I'm not really working for Esteban...",DIA_Addon_Fisk_Inspektor_AntiEsteban);
	Info_AddChoice(DIA_Addon_Fisk_Inspektor,"I don't believe you!",DIA_Addon_Fisk_Inspektor_DontBelieve);
	Info_AddChoice(DIA_Addon_Fisk_Inspektor,"I see!",DIA_Addon_Fisk_Inspektor_ISee);
};

func void DIA_Addon_Fisk_Inspektor_ISee()
{
	AI_Output(other,self,"DIA_Addon_Fisk_Inspektor_ISee_15_00");	//I see!
	AI_Output(self,other,"DIA_Addon_Fisk_Inspektor_ISee_12_01");	//Good! Then leave it be. We don't want to be overheard!
	Info_ClearChoices(DIA_Addon_Fisk_Inspektor);
};

func void DIA_Addon_Fisk_Inspektor_DontBelieve()
{
	AI_Output(other,self,"DIA_Addon_Fisk_Inspektor_DontBelieve_15_00");	//I don't believe you!
	AI_Output(self,other,"DIA_Addon_Fisk_Inspektor_DontBelieve_12_01");	//Believe what you want! But I'm warning you, if you're planning on telling Esteban some fairy tale about me, you're next!
	Info_ClearChoices(DIA_Addon_Fisk_Inspektor);
};

func void DIA_Addon_Fisk_Inspektor_AntiEsteban()
{
	AI_Output(other,self,"DIA_Addon_Fisk_Inspektor_AntiEsteban_15_00");	//I'm not really working for Esteban...
	AI_Output(self,other,"DIA_Addon_Fisk_Inspektor_AntiEsteban_12_01");	//So? You want to pull the wool over the old swine's eyes?
	AI_Output(self,other,"DIA_Addon_Fisk_Inspektor_AntiEsteban_12_02");	//Then I'll give you some good advice, keep it to yourself.
	AI_Output(self,other,"DIA_Addon_Fisk_Inspektor_AntiEsteban_12_03");	//When it comes to Esteban, trust NO ONE - not even me, got it?
	AI_Output(self,other,"DIA_Addon_Fisk_Inspektor_AntiEsteban_12_04");	//Now enough about that - we don't want to be overheard!
	Info_ClearChoices(DIA_Addon_Fisk_Inspektor);
};


var int Fisk_KillEsteban;

func void B_Fisk_EstebanIsDead()
{
	AI_Output(self,other,"DIA_Addon_Fisk_Sieg_12_01");	//I've waited for this for a long time.
	AI_Output(self,other,"DIA_Addon_Fisk_Sieg_12_02");	//I think you've got things to do now, and I need to go back to my business.
	if(Fisk_Trade == TRUE)
	{
		AI_Output(self,other,"DIA_Addon_Fisk_Sieg_12_03");	//So, if you need anything else, you know where to find me.
	}
	else
	{
		B_Fisk_Trade();
	};
	B_GivePlayerXP(XP_Ambient);
	AI_StopProcessInfos(self);
	Npc_ExchangeRoutine(self,"START");
};

instance DIA_Addon_Fisk_Meeting(C_Info)
{
	npc = BDT_1097_Addon_Fisk;
	nr = 2;
	condition = DIA_Addon_Fisk_Meeting_Condition;
	information = DIA_Addon_Fisk_Meeting_Info;
	description = "So YOU were behind the attack.";
};


func int DIA_Addon_Fisk_Meeting_Condition()
{
	if(Npc_KnowsInfo(other,DIA_Addon_Snaf_HOCH) && (MIS_Judas == LOG_RUNNING))
	{
		if(Npc_GetDistToWP(self,"BL_INN_UP_06") <= 500)
		{
			return TRUE;
		};
	};
};

func void DIA_Addon_Fisk_Meeting_Info()
{
	AI_Output(other,self,"DIA_Addon_Fisk_Meeting_15_00");	//So YOU were behind the attack.
	AI_Output(self,other,"DIA_Addon_Fisk_Meeting_12_01");	//Yes. Esteban is in the way of my business.
	AI_Output(self,other,"DIA_Addon_Fisk_Meeting_12_02");	//He won't let any of the bandits who work for me into the mine. He's making sure that EVERYONE works for him - and only for him.
	AI_Output(self,other,"DIA_Addon_Fisk_Meeting_12_03");	//That way, he can pocket a percentage of every deal and control the whole camp.
	B_LogEntry(TOPIC_Addon_Esteban,"Fisk contracted the attack on Esteban.");
	MIS_Judas = LOG_SUCCESS;
	B_CheckLog();
	Info_ClearChoices(DIA_Addon_Fisk_Meeting);
	Info_AddChoice(DIA_Addon_Fisk_Meeting,"Do you want to take his place?",DIA_Addon_Fisk_Meeting_You);
	if(!Npc_IsDead(Esteban))
	{
		Info_AddChoice(DIA_Addon_Fisk_Meeting,"I could sell you to Esteban...",DIA_Addon_Fisk_Meeting_sell);
	}
	else
	{
		Info_AddChoice(DIA_Addon_Fisk_Meeting,"What are you planning?",DIA_Addon_Fisk_Meeting_now);
	};
};

func void DIA_Addon_Fisk_Meeting_You()
{
	AI_Output(other,self,"DIA_Addon_Fisk_Meeting_You_15_00");	//Do you want to take his place?
	AI_Output(self,other,"DIA_Addon_Fisk_Meeting_You_12_01");	//No, I'm a trader - I just want to go about my business in peace.
};

func void DIA_Addon_Fisk_Meeting_sell()
{
	AI_Output(other,self,"DIA_Addon_Fisk_Meeting_sell_15_00");	//I could sell you to Esteban...
	AI_Output(self,other,"DIA_Addon_Fisk_Meeting_sell_12_01");	//And then? What do you think will happen then? Do you think he'll give you what you want?
	AI_Output(self,other,"DIA_Addon_Fisk_Meeting_sell_12_02");	//Forget it - I have a better plan.
	Info_AddChoice(DIA_Addon_Fisk_Meeting,"What are you planning?",DIA_Addon_Fisk_Meeting_now);
};

func void DIA_Addon_Fisk_Meeting_now()
{
	if(!Npc_IsDead(Esteban))
	{
		AI_Output(other,self,"DIA_Addon_Fisk_Meeting_now_15_00");	//What are you planning?
		AI_Output(self,other,"DIA_Addon_Fisk_Meeting_now_12_01");	//We'll get Esteban out of the way. That means YOU will kill him and take his place.
		if(!Npc_IsDead(EstebanGuard1) || !Npc_IsDead(EstebanGuard2))
		{
			AI_Output(other,self,"DIA_Addon_Fisk_Meeting_now_15_02");	//As long as his bodyguards are with him, I don't have a chance.
			AI_Output(self,other,"DIA_Addon_Fisk_Meeting_now_12_03");	//Then we'll have to get them to leave - by telling the truth.
			AI_Output(other,self,"DIA_Addon_Fisk_Meeting_now_15_04");	//What truth?
			AI_Output(self,other,"DIA_Addon_Fisk_Meeting_now_12_05");	//You have done your job. You know that I was behind the attack.
			AI_Output(self,other,"DIA_Addon_Fisk_Meeting_now_12_06");	//Tell Esteban and he'll send his boys to kill me. I'll expect them here.
			AI_Output(self,other,"DIA_Addon_Fisk_Meeting_now_12_07");	//When they're gone, you can deal with the bastard and I'll take care of the guards.
			AI_StopProcessInfos(self);
			Npc_ExchangeRoutine(self,"AMBUSH");
		}
		else
		{
			B_Fisk_Trade();
			AI_StopProcessInfos(self);
			Npc_ExchangeRoutine(self,"START");
		};
		Fisk_KillEsteban = TRUE;
	}
	else
	{
		DIA_Common_HeIsDead();
		AI_Output(self,other,"DIA_Addon_Fisk_Meeting_now_12_08");	//Esteban is dead. I can devote myself to my business again...
		AI_Output(self,other,"DIA_Addon_Fisk_Meeting_now_12_09");	//Here, this is for you...
		B_GiveInvItems(self,other,ItMi_Gold,500);
		B_Fisk_EstebanIsDead();
	};
};


instance DIA_Addon_Fisk_Sieg(C_Info)
{
	npc = BDT_1097_Addon_Fisk;
	nr = 2;
	condition = DIA_Addon_Fisk_Sieg_Condition;
	information = DIA_Addon_Fisk_Sieg_Info;
	description = "Esteban is finished.";
};


func int DIA_Addon_Fisk_Sieg_Condition()
{
	if(Fisk_KillEsteban == TRUE)
	{
		if(Npc_IsDead(Esteban))
		{
			return TRUE;
		};
	};
};

func void DIA_Addon_Fisk_Sieg_Info()
{
	AI_Output(other,self,"DIA_Addon_Fisk_Sieg_15_00");	//Esteban is finished.
	B_Fisk_EstebanIsDead();
};


instance DIA_Addon_Fisk_WhatsNew(C_Info)
{
	npc = BDT_1097_Addon_Fisk;
	nr = 9;
	condition = DIA_Addon_Fisk_WhatsNew_Condition;
	information = DIA_Addon_Fisk_WhatsNew_Info;
	description = "Any news?";
};


func int DIA_Addon_Fisk_WhatsNew_Condition()
{
	if((MIS_Judas == LOG_SUCCESS) && (Fisk_LostLockpicks == FALSE))
	{
		return TRUE;
	};
};

func void DIA_Addon_Fisk_WhatsNew_Info()
{
	AI_Output(other,self,"DIA_Marduk_Kap4U5_PERM_15_00");	//Any news?
	B_Fisk_LostLockpicks();
};

