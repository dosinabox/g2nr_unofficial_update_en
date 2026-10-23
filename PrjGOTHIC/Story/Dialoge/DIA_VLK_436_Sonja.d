
instance DIA_Sonja_EXIT(C_Info)
{
	npc = VLK_436_Sonja;
	nr = 999;
	condition = DIA_Sonja_EXIT_Condition;
	information = DIA_Sonja_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


func int DIA_Sonja_EXIT_Condition()
{
	return TRUE;
};

func void DIA_Sonja_EXIT_Info()
{
	AI_StopProcessInfos(self);
};


instance DIA_Sonja_STANDARD(C_Info)
{
	npc = VLK_436_Sonja;
	condition = DIA_Sonja_STANDARD_Condition;
	information = DIA_Sonja_STANDARD_Info;
	important = TRUE;
	permanent = TRUE;
};


func int DIA_Sonja_STANDARD_Condition()
{
	if(Npc_IsInState(self,ZS_Talk))
	{
		return TRUE;
	};
};

func void DIA_Sonja_STANDARD_Info()
{
	if(self.aivar[AIV_TalkedToPlayer] == FALSE)
	{
		AI_Output(self,other,"DIA_Sonja_STANDARD_16_00");	//Talk to Bromor if you want to have some fun.
	}
	else if((other.guild == GIL_DJG) && (Sonja_Says == FALSE))
	{
		AI_Output(self,other,"DIA_Sonja_STANDARD_16_01");	//The problem with you guys is that you'd rather slaughter orcs than screw.
		Sonja_Says = TRUE;
	}
	else
	{
		AI_Output(self,other,"DIA_Sonja_STANDARD_16_02");	//If it's talk you're after, go find yourself a woman and marry her.
	};
	if((MIS_Andre_REDLIGHT != LOG_RUNNING) || (Knows_Borka_Dealer == TRUE))
	{
		AI_StopProcessInfos_Pickpocket();
	};
};

instance DIA_Sonja_WEED(C_Info)
{
	npc = VLK_436_Sonja;
	nr = 2;
	condition = DIA_Sonja_WEED_Condition;
	information = DIA_Sonja_WEED_Info;
	permanent = TRUE;
	description = "Do you know where I can buy some weed?";
};


func int DIA_Sonja_WEED_Condition()
{
	if((MIS_Andre_REDLIGHT == LOG_RUNNING) && (Knows_Borka_Dealer == FALSE))
	{
		return TRUE;
	};
};

func void DIA_Sonja_WEED_Info()
{
	AI_Output(other,self,"DIA_Meldor_Smoke_15_00");	//Do you know where I can buy some weed?
	AI_Output(self,other,"DIA_Babera_DUSTOERST_16_01");	//I'm busy.
	AI_StopProcessInfos(self);
};

