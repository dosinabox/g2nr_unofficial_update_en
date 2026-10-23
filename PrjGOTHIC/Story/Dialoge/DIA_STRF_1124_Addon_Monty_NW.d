
instance DIA_Addon_Monty_NW_EXIT(C_Info)
{
	npc = STRF_1124_Addon_Monty_NW;
	nr = 999;
	condition = DIA_Addon_Monty_NW_EXIT_Condition;
	information = DIA_Addon_Monty_NW_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


func int DIA_Addon_Monty_NW_EXIT_Condition()
{
	return TRUE;
};

func void DIA_Addon_Monty_NW_EXIT_Info()
{
	AI_StopProcessInfos(self);
};


instance DIA_Addon_Monty_NW_Hi(C_Info)
{
	npc = STRF_1124_Addon_Monty_NW;
	nr = 2;
	condition = DIA_Addon_Monty_NW_Hi_Condition;
	information = DIA_Addon_Monty_NW_Hi_Info;
	description = "And? Back to work, are you?";
};


func int DIA_Addon_Monty_NW_Hi_Condition()
{
	return TRUE;
};

func void DIA_Addon_Monty_NW_Hi_Info()
{
	AI_Output(other,self,"DIA_Addon_Monty_NW_Hi_15_00");	//And? Back to work, are you?
	AI_Output(self,other,"DIA_Addon_Monty_NW_Hi_08_01");	//Oh man - they didn't get anything done while I was gone. Now I have to delve into those construction plans again.
	AI_Output(other,self,"DIA_Addon_Monty_NW_Hi_15_02");	//Oh well. Don't let me keep you, then.
	AI_Output(self,other,"DIA_Addon_Monty_NW_Hi_08_03");	//(laughs) All right. Have a good trip.
};

