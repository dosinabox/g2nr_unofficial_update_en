
instance DIA_Sklaven_3_EXIT(C_Info)
{
	nr = 999;
	condition = DIA_Common_EXIT_Condition;
	information = DIA_Common_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


instance DIA_Sklaven_3_STANDARD(C_Info)
{
	nr = 2;
	condition = DIA_Sklaven_3_STANDARD_Condition;
	information = DIA_Sklaven_3_STANDARD_Info;
	permanent = TRUE;
	important = TRUE;
};


func int DIA_Sklaven_3_STANDARD_Condition()
{
	if(Npc_IsInState(self,ZS_Talk))
	{
		return TRUE;
	};
};

func void DIA_Sklaven_3_STANDARD_Info()
{
	var int random;
	random = Hlp_Random(3);
	if(random == 0)
	{
		AI_Output(self,other,"DIA_Addon_Sklaven_3_STANDARD_03_00");	//(scared) What do you want from me? Go away!
	}
	else if(random == 1)
	{
		AI_Output(self,other,"DIA_Addon_Sklaven_3_STANDARD_03_01");	//(nervous) I didn't do anything! Leave me alone.
	}
	else
	{
		AI_Output(self,other,"DIA_Addon_Sklaven_3_STANDARD_03_02");	//(scared) Please don't hit me!
	};
	AI_StopProcessInfos(self);
};

func void B_AssignAmbientInfos_Addon_Sklaven_3(var C_Npc slf)
{
	DIA_Sklaven_3_EXIT.npc = Hlp_GetInstanceID(slf);
	DIA_Sklaven_3_STANDARD.npc = Hlp_GetInstanceID(slf);
};

