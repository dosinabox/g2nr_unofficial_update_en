
instance DIA_328_Miliz_EXIT(C_Info)
{
	npc = MIL_328_Miliz;
	nr = 999;
	condition = DIA_Common_EXIT_Condition;
	information = DIA_Common_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


const string MIL_328_Checkpoint = "NW_CITY_HABOUR_HUT_03_IN_06";

instance DIA_328_Miliz_Hi(C_Info)
{
	npc = MIL_328_Miliz;
	nr = 1;
	condition = DIA_328_Miliz_Hi_Condition;
	information = DIA_328_Miliz_Hi_Info;
	important = TRUE;
};


func int DIA_328_Miliz_Hi_Condition()
{
	return TRUE;
};

func void DIA_328_Miliz_Hi_Info()
{
	B_PlayerEnteredCity();
	AI_Output(self,other,"DIA_328_Miliz_Hi_08_00");	//Hey, you've got no business here, understand?
	if(Npc_GetDistToWP(other,MIL_328_Checkpoint) <= 600)
	{
		AI_StopProcessInfos(self);
		B_Attack(self,other,AR_KILL,1);
	}
	else
	{
		AI_Output(other,self,"DIA_328_Miliz_Hi_15_01");	//Who are you?
		AI_Output(self,other,"DIA_328_Miliz_Hi_08_02");	//That's none of your business! I'm the boss here, okay?
		AI_Output(other,self,"DIA_328_Miliz_Hi_15_03");	//The boss? Of what? Of those chests?
		AI_Output(self,other,"DIA_328_Miliz_Hi_08_04");	//Hey, the storeroom is under my supervision, got it? So piss off, or else I'll bash in your skull.
		other.aivar[AIV_LastDistToWP] = Npc_GetDistToWP(other,MIL_328_Checkpoint);
		AI_StopProcessInfos_Pickpocket();
		Npc_SetRefuseTalk(self,20);
	};
};


instance DIA_328_Miliz_Kill(C_Info)
{
	npc = MIL_328_Miliz;
	nr = 2;
	condition = DIA_328_Miliz_Kill_Condition;
	information = DIA_328_Miliz_Kill_Info;
	permanent = TRUE;
	important = TRUE;
};


func int DIA_328_Miliz_Kill_Condition()
{
	if(Npc_KnowsInfo(other,DIA_328_Miliz_Hi))
	{
		if(Npc_IsInState(self,ZS_Talk))
		{
			return TRUE;
		};
		if(!Npc_RefuseTalk(self))
		{
			return TRUE;
		};
		if(Npc_GetDistToWP(other,MIL_328_Checkpoint) < (other.aivar[AIV_LastDistToWP] - 50))
		{
			return TRUE;
		};
	};
};

func void DIA_328_Miliz_Kill_Info()
{
	AI_Output(self,other,"DIA_328_Miliz_Kill_08_00");	//Hey, you're still here. Didn't I tell you to piss off?
	AI_Output(self,other,"DIA_328_Miliz_Kill_08_01");	//Now I'll show you who's boss around here!
	AI_StopProcessInfos(self);
	B_Attack(self,other,AR_KILL,1);
};

