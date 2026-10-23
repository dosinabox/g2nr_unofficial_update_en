
instance DIA_Sengrath_EXIT(C_Info)
{
	npc = PAL_267_Sengrath;
	nr = 999;
	condition = DIA_Common_EXIT_Condition;
	information = DIA_Common_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


instance DIA_Sengrath_Hello(C_Info)
{
	npc = PAL_267_Sengrath;
	nr = 2;
	condition = DIA_Sengrath_Hello_Condition;
	information = DIA_Sengrath_Hello_Info;
	important = TRUE;
};


func int DIA_Sengrath_Hello_Condition()
{
	if(Npc_IsInState(self,ZS_Talk))
	{
		return TRUE;
	};
	if(Hlp_IsValidNpc(hero))
	{
		if(Npc_GetDistToWP(hero,"OC_RAMP_17") < 380)
		{
			return TRUE;
		};
	};
};

func void DIA_Sengrath_Hello_Info()
{
	AI_Output(self,other,"DIA_Sengrath_Hello_03_00");	//I knew it! I knew that someone would succeed!
	AI_Output(self,other,"DIA_Sengrath_Hello_03_01");	//Have you come over the pass? Our messenger managed to get through, then?
	AI_Output(other,self,"DIA_Sengrath_Hello_15_02");	//No, your messenger didn't make it across the pass. I have come by order of Lord Hagen.
	AI_Output(self,other,"DIA_Sengrath_Hello_03_03");	//(growls) Accursed orcs...
	AI_Output(self,other,"DIA_Sengrath_Hello_03_04");	//Well, Commander Garond will certainly want to speak to you. You'll find him in the large building guarded by two knights.
	Npc_ExchangeRoutine(self,"START");
};


instance DIA_Sengrath_Equipment(C_Info)
{
	npc = PAL_267_Sengrath;
	nr = 2;
	condition = DIA_Sengrath_Equipment_Condition;
	information = DIA_Sengrath_Equipment_Info;
	description = "Where can I find gear here?";
};


func int DIA_Sengrath_Equipment_Condition()
{
	return TRUE;
};

func void DIA_Sengrath_Equipment_Info()
{
	AI_Output(other,self,"DIA_Sengrath_Equipment_15_00");	//Where can I find gear here?
	AI_Output(self,other,"DIA_Sengrath_Equipment_03_01");	//Tandor hands out the weapons. Engor the steward is responsible for everything else.
	AI_Output(other,self,"DIA_Sengrath_Equipment_15_02");	//What about magic supplies?
	AI_Output(self,other,"DIA_Sengrath_Equipment_03_03");	//We are equipped with spell scrolls. If you want some of them, let me know.
	Log_CreateTopic(TOPIC_Trader_OC,LOG_NOTE);
	B_LogEntry(TOPIC_Trader_OC,"Sengrath sells spell scrolls in the castle.");
};


instance DIA_Sengrath_Perm(C_Info)
{
	npc = PAL_267_Sengrath;
	nr = 2;
	condition = DIA_Sengrath_Perm_Condition;
	information = DIA_Sengrath_Perm_Info;
	description = "Who can teach me something here?";
};


func int DIA_Sengrath_Perm_Condition()
{
	return TRUE;
};

func void DIA_Sengrath_Perm_Info()
{
	AI_Output(other,self,"DIA_Sengrath_Perm_15_00");	//Who can teach me something here?
	if((other.guild == GIL_KDF) && (Kapitel == 2))
	{
		AI_Output(self,other,"DIA_Sengrath_Perm_03_01");	//Talk to Milten - he's the only magician here.
	}
	else
	{
		AI_Output(self,other,"DIA_Sengrath_Perm_03_02");	//Ask Keroloth. He trains the boys in sword fighting. Maybe he'll teach you something, too.
		if(!Npc_KnowsInfo(other,DIA_Keroloth_WantTeach))
		{
			Log_CreateTopic(TOPIC_Teacher_OC,LOG_NOTE);
			B_LogEntry(TOPIC_Teacher_OC,"Keroloth trains swordfighters at the castle.");
		};
	};
};


instance DIA_Sengrath_Scrolls(C_Info)
{
	npc = PAL_267_Sengrath;
	nr = 9;
	condition = DIA_Sengrath_Scrolls_Condition;
	information = DIA_Sengrath_Scrolls_Info;
	permanent = TRUE;
	trade = TRUE;
	description = "Show me your spell scrolls.";
};


func int DIA_Sengrath_Scrolls_Condition()
{
	if(Npc_KnowsInfo(other,DIA_Sengrath_Equipment))
	{
		return TRUE;
	};
};

func void DIA_Sengrath_Scrolls_Info()
{
	AI_Output(other,self,"DIA_Sengrath_Scrolls_15_00");	//Show me your spell scrolls.
	B_GiveTradeInv(self);
	Trade_IsActive = TRUE;
};

