
instance DIA_Addon_Skinner_EXIT(C_Info)
{
	npc = BDT_1082_Addon_Skinner;
	nr = 999;
	condition = DIA_Common_EXIT_Condition;
	information = DIA_Common_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


func void DIA_Addon_Skinner_ATTENTAT_ADDON_CONTRA()
{
	AI_Output(other,self,"DIA_Addon_Skinner_ATTENTAT_ADDON_CONTRA_15_00");	//I want to get Esteban out of the way.
	AI_Output(self,other,"DIA_Addon_Skinner_ATTENTAT_ADDON_CONTRA_08_01");	//Super.
	AI_StopProcessInfos_Pickpocket();
};

func void DIA_Addon_Skinner_ATTENTAT_ADDON_PRO()
{
	AI_Output(other,self,"DIA_Addon_Skinner_ATTENTAT_ADDON_PRO_15_00");	//I want to track down the traitor.
	AI_Output(self,other,"DIA_Addon_Skinner_ATTENTAT_ADDON_PRO_08_01");	//Shit.
	AI_StopProcessInfos_Pickpocket();
};

var int Skinner_ToldAboutAttack;

instance DIA_Addon_Skinner_Hi(C_Info)
{
	npc = BDT_1082_Addon_Skinner;
	nr = 2;
	condition = DIA_Addon_Skinner_Hi_Condition;
	information = DIA_Addon_Skinner_Hi_Info;
	permanent = TRUE;
	important = TRUE;
};


func int DIA_Addon_Skinner_Hi_Condition()
{
	if(Npc_IsInState(self,ZS_Talk))
	{
		return TRUE;
	};
};

func void DIA_Addon_Skinner_Hi_Info()
{
	AI_Output(self,other,"DIA_Addon_Skinner_Hi_08_00");	//Why did you wake me, eh? I bet you don't even know...
	if((MIS_Judas == LOG_RUNNING) && (Skinner_ToldAboutAttack == FALSE))
	{
		AI_Output(other,self,"DIA_Addon_Skinner_Attentat_15_00");	//About the attack...
		AI_Output(self,other,"DIA_Addon_Skinner_Attentat_08_01");	//What do you want?
		Skinner_ToldAboutAttack = TRUE;
		Info_ClearChoices(DIA_Addon_Skinner_Hi);
		Info_AddChoice(DIA_Addon_Skinner_Hi,"I want to get Esteban out of the way.",DIA_Addon_Skinner_ATTENTAT_ADDON_CONTRA);
		Info_AddChoice(DIA_Addon_Skinner_Hi,"I want to track down the traitor.",DIA_Addon_Skinner_ATTENTAT_ADDON_PRO);
	}
	else
	{
		AI_Output(self,other,"DIA_Addon_Skinner_Hi_08_01");	//No - don't say anything. It's too late for excuses.
		AI_Output(self,other,"DIA_Addon_Skinner_Hi_08_02");	//Now you have two choices. You can fight me and my Betty. Or you can try to run away.
		AI_Output(self,other,"DIA_Addon_Skinner_Hi_08_03");	//In your place, I'd run...
		AI_StopProcessInfos(self);
		B_Attack(self,other,AR_NONE,1);
	};
};

