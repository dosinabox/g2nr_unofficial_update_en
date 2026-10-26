
instance DIA_PAL_205_Torwache_EXIT(C_Info)
{
	npc = PAL_205_Torwache;
	nr = 999;
	condition = DIA_Common_EXIT_Condition;
	information = DIA_Common_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


func void B_PAL_205_Torwache_Crimes()
{
	if(B_GetGreatestPetzCrime(self) == CRIME_MURDER)
	{
		AI_Output(self,other,"DIA_PAL_205_Torwache_FirstWarn_12_01");	//I would violate my most sacred duty if I were to grant entrance to a murderer.
	};
	if(B_GetGreatestPetzCrime(self) == CRIME_THEFT)
	{
		AI_Output(self,other,"DIA_PAL_205_Torwache_FirstWarn_12_02");	//You are accused of theft. As long as that is true, you may not enter!
	};
	if(B_GetGreatestPetzCrime(self) == CRIME_ATTACK)
	{
		AI_Output(self,other,"DIA_PAL_205_Torwache_FirstWarn_12_03");	//You are known as a brawler. I shall not let you through.
	};
	AI_Output(self,other,"DIA_PAL_205_Torwache_FirstWarn_12_04");	//Go to Lord Andre and settle the matter!
};

const string PAL_205_Checkpoint = "NW_CITY_CITYHALL_IN";

instance DIA_PAL_205_Torwache_FirstWarn(C_Info)
{
	npc = PAL_205_Torwache;
	nr = 1;
	condition = DIA_PAL_205_Torwache_FirstWarn_Condition;
	information = DIA_PAL_205_Torwache_FirstWarn_Info;
	permanent = TRUE;
	important = TRUE;
};


func int DIA_PAL_205_Torwache_FirstWarn_Condition()
{
	if(B_GetGreatestPetzCrime(self) < CRIME_ATTACK)
	{
		if(VisibleGuild(other) == GIL_MIL)
		{
			return FALSE;
		};
		if(VisibleGuild(other) == GIL_PAL)
		{
			return FALSE;
		};
	}
	else if(Npc_GetDistToWP(other,PAL_205_Checkpoint) <= 550)
	{
		Npc_SetRefuseTalk(self,5);
		return FALSE;
	};
	if((B_GetGreatestPetzCrime(self) >= CRIME_ATTACK) && (PAL_205_schonmalreingelassen == TRUE))
	{
		self.aivar[AIV_PASSGATE] = FALSE;
	}
	else if(PAL_205_schonmalreingelassen == TRUE)
	{
		self.aivar[AIV_PASSGATE] = TRUE;
	};
	if(C_NpcHasGuardStatus(self,PAL_205_Checkpoint,GP_NONE) && !Npc_RefuseTalk(self))
	{
		return TRUE;
	};
};

func void DIA_PAL_205_Torwache_FirstWarn_Info()
{
	AI_Output(self,other,"DIA_PAL_205_Torwache_FirstWarn_12_00");	//HALT!
	if(B_GetGreatestPetzCrime(self) >= CRIME_ATTACK)
	{
		B_PAL_205_Torwache_Crimes();
	}
	else
	{
		AI_Output(self,other,"DIA_PAL_205_Torwache_FirstWarn_12_05");	//Only men who are in service to the king may enter the town hall.
	};
	other.aivar[AIV_LastDistToWP] = Npc_GetDistToWP(other,PAL_205_Checkpoint);
	self.aivar[AIV_Guardpassage_Status] = GP_FirstWarnGiven;
};


instance DIA_PAL_205_Torwache_SecondWarn(C_Info)
{
	npc = PAL_205_Torwache;
	nr = 2;
	condition = DIA_PAL_205_Torwache_SecondWarn_Condition;
	information = DIA_PAL_205_Torwache_SecondWarn_Info;
	permanent = TRUE;
	important = TRUE;
};


func int DIA_PAL_205_Torwache_SecondWarn_Condition()
{
	if(B_GetGreatestPetzCrime(self) < CRIME_ATTACK)
	{
		if(VisibleGuild(other) == GIL_MIL)
		{
			return FALSE;
		};
		if(VisibleGuild(other) == GIL_PAL)
		{
			return FALSE;
		};
	};
	if(C_NpcHasGuardStatus(self,PAL_205_Checkpoint,GP_FirstWarnGiven))
	{
		return TRUE;
	};
};

func void DIA_PAL_205_Torwache_SecondWarn_Info()
{
	AI_Output(self,other,"DIA_PAL_205_Torwache_SecondWarn_12_00");	//If you take one more step forward, by Innos, I shall knock you down!
	other.aivar[AIV_LastDistToWP] = Npc_GetDistToWP(other,PAL_205_Checkpoint);
	self.aivar[AIV_Guardpassage_Status] = GP_SecondWarnGiven;
	AI_StopProcessInfos(self);
};


instance DIA_PAL_205_Torwache_Attack(C_Info)
{
	npc = PAL_205_Torwache;
	nr = 3;
	condition = DIA_PAL_205_Torwache_Attack_Condition;
	information = DIA_PAL_205_Torwache_Attack_Info;
	permanent = TRUE;
	important = TRUE;
};


func int DIA_PAL_205_Torwache_Attack_Condition()
{
	if(B_GetGreatestPetzCrime(self) < CRIME_ATTACK)
	{
		if(VisibleGuild(other) == GIL_MIL)
		{
			return FALSE;
		};
		if(VisibleGuild(other) == GIL_PAL)
		{
			return FALSE;
		};
	};
	if(C_NpcHasGuardStatus(self,PAL_205_Checkpoint,GP_SecondWarnGiven))
	{
		return TRUE;
	};
};

func void DIA_PAL_205_Torwache_Attack_Info()
{
	other.aivar[AIV_LastDistToWP] = 0;
	self.aivar[AIV_Guardpassage_Status] = GP_NONE;
	AI_StopProcessInfos(self);
	B_Attack(self,other,AR_GuardStopsIntruder,0);
};


instance DIA_PAL_205_Torwache_Hagen(C_Info)
{
	npc = PAL_205_Torwache;
	nr = 2;
	condition = DIA_PAL_205_Torwache_Hagen_Condition;
	information = DIA_PAL_205_Torwache_Hagen_Info;
	permanent = TRUE;
	description = "I need to speak to Lord Hagen!";
};


func int DIA_PAL_205_Torwache_Hagen_Condition()
{
	if(PAL_205_schonmalreingelassen == FALSE)
	{
		if(other.guild == GIL_NONE)
		{
			return TRUE;
		};
		if(other.guild == GIL_NOV)
		{
			return TRUE;
		};
	};
};

func void DIA_PAL_205_Torwache_Hagen_Info()
{
	AI_Output(other,self,"DIA_PAL_205_Torwache_Hagen_15_00");	//I need to speak to Lord Hagen!
	AI_Output(self,other,"DIA_PAL_205_Torwache_Hagen_12_01");	//Do you know how often I've heard that? You can't go in. If you try anyway, I'll have to kill you.
	AI_StopProcessInfos(self);
};


func void B_CityHallPass()
{
	self.aivar[AIV_PASSGATE] = TRUE;
	PAL_205_schonmalreingelassen = TRUE;
	STORYPOINT[SP_C1_P3] = TRUE;
	CurrentStoryPoint = SP_C1_P3;
	B_PlayerEnteredCity();
};

instance DIA_PAL_205_Torwache_PassAsArmoredMIL(C_Info)
{
	npc = PAL_205_Torwache;
	nr = 3;
	condition = DIA_PAL_205_Torwache_PassAsArmoredMIL_Condition;
	information = DIA_PAL_205_Torwache_PassAsArmoredMIL_Info;
	important = TRUE;
};


func int DIA_PAL_205_Torwache_PassAsArmoredMIL_Condition()
{
	if(PAL_205_schonmalreingelassen == FALSE)
	{
		if((VisibleGuild(other) == GIL_MIL) && (B_GetGreatestPetzCrime(self) < CRIME_ATTACK))
		{
			return TRUE;
		};
	};
};

func void DIA_PAL_205_Torwache_PassAsArmoredMIL_Info()
{
	AI_Output(self,other,"DIA_PAL_205_Torwache_PassAsMIL_12_01");	//All right, you can go in.
	B_CityHallPass();
	AI_StopProcessInfos(self);
};


instance DIA_PAL_205_Torwache_PassAsMIL(C_Info)
{
	npc = PAL_205_Torwache;
	nr = 3;
	condition = DIA_PAL_205_Torwache_PassAsMIL_Condition;
	information = DIA_PAL_205_Torwache_PassAsMIL_Info;
	permanent = TRUE;
	description = "I am a member of the militia.";
};


func int DIA_PAL_205_Torwache_PassAsMIL_Condition()
{
	if((other.guild == GIL_MIL) && (PAL_205_schonmalreingelassen == FALSE))
	{
		return TRUE;
	};
};

func void DIA_PAL_205_Torwache_PassAsMIL_Info()
{
	AI_Output(other,self,"DIA_PAL_205_Torwache_PassAsMIL_15_00");	//I am a member of the militia.
	if(B_GetGreatestPetzCrime(self) >= CRIME_ATTACK)
	{
		B_PAL_205_Torwache_Crimes();
	}
	else
	{
		AI_Output(self,other,"DIA_PAL_205_Torwache_PassAsMIL_12_01");	//All right, you can go in.
		B_CityHallPass();
	};
	AI_StopProcessInfos(self);
};


instance DIA_PAL_205_Torwache_PassAsMage(C_Info)
{
	npc = PAL_205_Torwache;
	nr = 3;
	condition = DIA_PAL_205_Torwache_PassAsMage_Condition;
	information = DIA_PAL_205_Torwache_PassAsMage_Info;
	permanent = TRUE;
	description = "I am a Fire Magician.";
};


func int DIA_PAL_205_Torwache_PassAsMage_Condition()
{
	if((other.guild == GIL_KDF) && (PAL_205_schonmalreingelassen == FALSE))
	{
		return TRUE;
	};
};

func void DIA_PAL_205_Torwache_PassAsMage_Info()
{
	DIA_Common_IAmFireMage();
	if(B_GetGreatestPetzCrime(self) >= CRIME_ATTACK)
	{
		B_PAL_205_Torwache_Crimes();
	}
	else
	{
		AI_Output(self,other,"DIA_PAL_205_Torwache_PassAsMage_12_01");	//Yes, of course. Forgive me, Chosen One, but I am only doing my duty.
		B_CityHallPass();
	};
	AI_StopProcessInfos(self);
};


instance DIA_PAL_205_Torwache_PassAsSLD(C_Info)
{
	npc = PAL_205_Torwache;
	nr = 3;
	condition = DIA_PAL_205_Torwache_PassAsSLD_Condition;
	information = DIA_PAL_205_Torwache_PassAsSLD_Info;
	permanent = TRUE;
	description = "Let me through, I bear a message from the mercenaries.";
};


func int DIA_PAL_205_Torwache_PassAsSLD_Condition()
{
	if(PAL_205_schonmalreingelassen == FALSE)
	{
		if(Npc_HasItems(other,ItWr_Passage_MIS))
		{
			return TRUE;
		};
	};
};

func void DIA_PAL_205_Torwache_PassAsSLD_Info()
{
	AI_Output(other,self,"DIA_PAL_205_Torwache_PassAsSLD_15_00");	//Let me through, I bear a message from the mercenaries.
	if(B_GetGreatestPetzCrime(self) >= CRIME_ATTACK)
	{
		B_PAL_205_Torwache_Crimes();
	}
	else
	{
		AI_Output(self,other,"DIA_PAL_205_Torwache_PassAsSLD_12_01");	//All right, but I'm warning you. If you cause any trouble here, you won't have time to regret it.
		B_CityHallPass();
	};
	AI_StopProcessInfos(self);
};


instance DIA_PAL_205_Torwache_PERM(C_Info)
{
	npc = PAL_205_Torwache;
	nr = 2;
	condition = DIA_PAL_205_Torwache_PERM_Condition;
	information = DIA_PAL_205_Torwache_PERM_Info;
	permanent = TRUE;
	description = "How's your duty?";
};


func int DIA_PAL_205_Torwache_PERM_Condition()
{
	if(PAL_205_schonmalreingelassen == TRUE)
	{
		if(B_GetGreatestPetzCrime(self) < CRIME_ATTACK)
		{
			return TRUE;
		};
	};
};

func void DIA_PAL_205_Torwache_PERM_Info()
{
	AI_Output(other,self,"DIA_PAL_205_Torwache_PERM_15_00");	//How's duty?
	if((other.guild == GIL_PAL) || (other.guild == GIL_MIL))
	{
		AI_Output(self,other,"DIA_PAL_205_Torwache_PERM_12_01");	//We have everything under control.
	}
	else if(other.guild == GIL_KDF)
	{
		AI_Output(self,other,"DIA_PAL_205_Torwache_PERM_12_02");	//My task fulfills me, Chosen One.
	}
	else if((other.guild == GIL_SLD) || (other.guild == GIL_DJG))
	{
		AI_Output(self,other,"DIA_PAL_205_Torwache_PERM_12_03");	//Go on in and shut up.
	}
	else
	{
		AI_Output(self,other,"DIA_PAL_205_Torwache_PERM_12_04");	//What do you want?
	};
	AI_StopProcessInfos(self);
};

