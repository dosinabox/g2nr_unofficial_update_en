
instance DIA_Vanja_EXIT(C_Info)
{
	npc = VLK_491_Vanja;
	nr = 999;
	condition = DIA_Common_EXIT_Condition;
	information = DIA_Common_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


instance DIA_Vanja_STANDARD(C_Info)
{
	npc = VLK_491_Vanja;
	condition = DIA_Vanja_STANDARD_Condition;
	information = DIA_Vanja_STANDARD_Info;
	important = TRUE;
	permanent = TRUE;
};


func int DIA_Vanja_STANDARD_Condition()
{
	if(Npc_IsInState(self,ZS_Talk))
	{
		return TRUE;
	};
};

func void DIA_Vanja_STANDARD_Info()
{
	AI_Output(self,other,"DIA_Vanja_STANDARD_17_00");	//I'm busy.
	if((MIS_Andre_REDLIGHT != LOG_RUNNING) || (Knows_Borka_Dealer == TRUE))
	{
		AI_StopProcessInfos_Pickpocket();
	};
};


instance DIA_Vanja_DOPE(C_Info)
{
	npc = VLK_491_Vanja;
	nr = 3;
	condition = DIA_Vanja_DOPE_Condition;
	information = DIA_Vanja_DOPE_Info;
	description = "Where can I find myself some weed?";
};


func int DIA_Vanja_DOPE_Condition()
{
	if((MIS_Andre_REDLIGHT == LOG_RUNNING) && (Knows_Borka_Dealer == FALSE))
	{
		return TRUE;
	};
};

func void DIA_Vanja_DOPE_Info()
{
	AI_Output(other,self,"DIA_Vanja_DOPE_15_00");	//Where can I find myself some weed??
	AI_Output(self,other,"DIA_Vanja_DOPE_17_01");	//No idea. Better keep your fingers off of that stuff.
	if(C_LawArmorEquipped(other))
	{
		AI_Output(self,other,"DIA_Vanja_DOPE_17_02");	//Because, if you keep asking about it, you might burn them...
	};
};

