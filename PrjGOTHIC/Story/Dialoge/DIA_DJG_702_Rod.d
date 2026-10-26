
instance DIA_RodDJG_EXIT(C_Info)
{
	npc = DJG_702_Rod;
	nr = 999;
	condition = DIA_Common_EXIT_Condition;
	information = DIA_Common_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


instance DIA_RodDJG_HALLO(C_Info)
{
	npc = DJG_702_Rod;
	nr = 1;
	condition = DIA_RodDJG_HALLO_Condition;
	information = DIA_RodDJG_HALLO_Info;
	description = "Everything all right with you?";
};


func int DIA_RodDJG_HALLO_Condition()
{
	if(DJG_SwampParty == FALSE)
	{
		return TRUE;
	};
};

func void DIA_RodDJG_HALLO_Info()
{
	AI_Output(other,self,"DIA_RodDJG_HALLO_15_00");	//Everything all right with you?
	AI_Output(self,other,"DIA_RodDJG_HALLO_06_01");	//These boots are killing me! The new armor is really great, but why do the straps on these boots have to be so tight?
	AI_Output(self,other,"DIA_RodDJG_HALLO_06_02");	//If I loosen them, the boots nearly drop off my feet.
};


instance DIA_RodDJG_BOOTS(C_Info)
{
	npc = DJG_702_Rod;
	nr = 10;
	condition = DIA_RodDJG_BOOTS_Condition;
	information = DIA_RodDJG_BOOTS_Info;
	description = "Where did you get those boots?";
};


func int DIA_RodDJG_BOOTS_Condition()
{
	if(Npc_KnowsInfo(other,DIA_RodDJG_HALLO))
	{
		return TRUE;
	};
};

func void DIA_RodDJG_BOOTS_Info()
{
	AI_Output(other,self,"DIA_RodDJG_HALLO_Woher_15_00");	//Where did you get those boots?
	AI_Output(self,other,"DIA_RodDJG_HALLO_Woher_06_01");	//That old warhorse Bennet made them for us dragon hunters, and had us pay him generously for that junk to boot.
	AI_Output(self,other,"DIA_RodDJG_HALLO_Woher_06_02");	//If I ever lay hands on him, I'll make him eat the things first and then force him to give me my money back.
};


instance DIA_RodDJG_WhyWait(C_Info)
{
	npc = DJG_702_Rod;
	nr = 2;
	condition = DIA_RodDJG_WhyWait_Condition;
	information = DIA_RodDJG_WhyWait_Info;
	description = "What are you waiting for?";
};


func int DIA_RodDJG_WhyWait_Condition()
{
	if(Npc_KnowsInfo(other,DIA_RodDJG_HALLO) && (DJG_SwampParty == FALSE) && !Npc_KnowsInfo(other,DIA_RodDJG_CipherDead) && !Npc_KnowsInfo(other,DIA_RodDJG_FallBack))
	{
		if(!Npc_IsDead(SwampDragon))
		{
			return TRUE;
		};
	};
};

func void DIA_RodDJG_WhyWait_Info()
{
	AI_Output(other,self,"DIA_RodDJG_HALLO_warten_15_00");	//What are you waiting for?
	if(!Npc_IsDead(DJG_Cipher))
	{
		AI_Output(self,other,"DIA_RodDJG_HALLO_warten_06_01");	//For Cipher to get his ass going at last. It's about time we left.
		AI_StopProcessInfos(self);
	}
	else
	{
		AI_Output(self,other,"DIA_RodDJG_HALLO_warten_06_02");	//I had been thinking about having a closer look at that swampy area over there.
		AI_Output(self,other,"DIA_RodDJG_HALLO_warten_06_03");	//What do you think? Should we go over there together and see what we can find?
		Info_ClearChoices(DIA_RodDJG_WhyWait);
		Info_AddChoice(DIA_RodDJG_WhyWait,"I'll go by myself.",DIA_RodDJG_HALLO_warten_allein);
		Info_AddChoice(DIA_RodDJG_WhyWait,"What do you know about the swamp region?",DIA_RodDJG_HALLO_warten_wasweisstdu);
		Info_AddChoice(DIA_RodDJG_WhyWait,"Let's go in together.",DIA_RodDJG_HALLO_warten_zusammen);
	};
};

func void DIA_RodDJG_HALLO_warten_zusammen()
{
	AI_Output(other,self,"DIA_RodDJG_HALLO_warten_zusammen_15_00");	//Let's go in together.
	AI_Output(self,other,"DIA_RodDJG_HALLO_warten_zusammen_06_01");	//All right. Follow me, then.
	if(C_BodyStateContains(self,BS_SIT))
	{
		AI_UseMob(self,"BENCH",-1);
	};
	DJG_SwampParty = TRUE;
	self.npcType = NPCTYPE_FRIEND;
	self.aivar[AIV_PARTYMEMBER] = TRUE;
	AI_StopProcessInfos(self);
	Npc_ExchangeRoutine(self,"SWAMPWAIT2");
};

func void DIA_RodDJG_HALLO_warten_wasweisstdu()
{
	AI_Output(other,self,"DIA_RodDJG_HALLO_warten_wasweisstdu_15_00");	//What do you know about the swamp region?
	AI_Output(self,other,"DIA_RodDJG_HALLO_warten_wasweisstdu_06_01");	//Only that it stinks to high heaven, and that there's probably a load of gold to be had there. Isn't that enough?
};

func void DIA_RodDJG_HALLO_warten_allein()
{
	AI_Output(other,self,"DIA_RodDJG_HALLO_warten_allein_15_00");	//I'll go by myself.
	AI_Output(self,other,"DIA_RodDJG_HALLO_warten_allein_06_01");	//Well, then, I wish you luck.
	AI_StopProcessInfos(self);
};


instance DIA_RodDJG_FallBack(C_Info)
{
	npc = DJG_702_Rod;
	nr = 1;
	condition = DIA_RodDJG_FallBack_Condition;
	information = DIA_RodDJG_FallBack_Info;
	important = TRUE;
};


func int DIA_RodDJG_FallBack_Condition()
{
	if(DJG_SwampParty == TRUE)
	{
		if((Npc_GetDistToWP(self,"OW_DJG_SWAMP_WAIT2_02") < 1000) && Npc_IsDead(DJG_Cipher))
		{
			return TRUE;
		};
	};
};

func void DIA_RodDJG_FallBack_Info()
{
	if(!Npc_IsDead(SwampDragon))
	{
		AI_Output(self,other,"DIA_RodDJG_WARTEMAL_06_01");	//Listen, man. I think this thing is getting a bit out of hand. I'll just slip quietly away.
	}
	else
	{
		B_Say(self,other,"$OHMYGODITSAFIGHT");
	};
	DJG_RodSurvivedSwampDragon = TRUE;
	DJG_SwampParty = FALSE;
	self.aivar[AIV_PARTYMEMBER] = FALSE;
	AI_StopProcessInfos(self);
	Npc_ExchangeRoutine(self,"START");
};


instance DIA_RodDJG_WARTEMAL(C_Info)
{
	npc = DJG_702_Rod;
	nr = 3;
	condition = DIA_RodDJG_WARTEMAL_Condition;
	information = DIA_RodDJG_WARTEMAL_Info;
	permanent = TRUE;
	description = "What's the matter with you?";
};


func int DIA_RodDJG_WARTEMAL_Condition()
{
	if(self.aivar[AIV_PARTYMEMBER] == TRUE)
	{
		return TRUE;
	};
};

func void DIA_RodDJG_WARTEMAL_Info()
{
	AI_Output(other,self,"DIA_RodDJG_WARTEMAL_15_00");	//What's the matter with you?
	AI_Output(self,other,"DIA_RodDJG_WARTEMAL_06_02");	//(curses) These boots! These blasted boots!
	AI_StopProcessInfos(self);
};


instance DIA_RodDJG_WhatNext(C_Info)
{
	npc = DJG_702_Rod;
	nr = 4;
	condition = DIA_RodDJG_WhatNext_Condition;
	information = DIA_RodDJG_WhatNext_Info;
	permanent = TRUE;
	description = "And what are you going to do now?";
};


func int DIA_RodDJG_WhatNext_Condition()
{
	if((DJG_RodSurvivedSwampDragon == TRUE) || Npc_KnowsInfo(other,DIA_RodDJG_CipherDead))
	{
		return TRUE;
	};
};

func void DIA_RodDJG_WhatNext_Info()
{
	AI_Output(other,self,"DIA_RodDJG_WARTEMAL_15_03");	//And what are you going to do now?
	if(Npc_IsDead(SwampDragon))
	{
		AI_Output(self,other,"DIA_RodDJG_WARTEMAL_06_04");	//The questions you ask! First thing I'll buy myself some new boots, man!
	}
	else
	{
		B_Say(self,other,"$NOTNOW");
	};
	AI_StopProcessInfos(self);
};


instance DIA_RodDJG_CipherDead(C_Info)
{
	npc = DJG_702_Rod;
	nr = 2;
	condition = DIA_RodDJG_CipherDead_Condition;
	information = DIA_RodDJG_CipherDead_Info;
	important = TRUE;
};


func int DIA_RodDJG_CipherDead_Condition()
{
	if((DJG_SwampParty == TRUE) && Npc_KnowsInfo(other,DIA_CipherDJG_GO))
	{
		if(Npc_IsDead(DJG_Cipher))
		{
			return TRUE;
		};
	};
};

func void DIA_RodDJG_CipherDead_Info()
{
	B_Say(self,other,"$RUNAWAY");
	DJG_SwampParty = FALSE;
	self.aivar[AIV_PARTYMEMBER] = FALSE;
	AI_StopProcessInfos(self);
	Npc_ExchangeRoutine(self,"START");
};


instance DIA_RodDJG_GiveItBack(C_Info)
{
	npc = DJG_702_Rod;
	nr = 7;
	condition = DIA_Rod_GiveItBack_Condition;
	information = DIA_Rod_GiveItBack_Info;
	permanent = TRUE;
	description = "Here's your sword back!";
};

