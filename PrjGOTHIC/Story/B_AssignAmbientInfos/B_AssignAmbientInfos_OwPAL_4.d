
instance DIA_OWPAL_4_EXIT(C_Info)
{
	nr = 999;
	condition = DIA_OWPAL_4_EXIT_Condition;
	information = DIA_OWPAL_4_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


func int DIA_OWPAL_4_EXIT_Condition()
{
	return TRUE;
};

func void DIA_OWPAL_4_EXIT_Info()
{
	AI_StopProcessInfos(self);
};


instance DIA_OWPAL_4_STANDARD(C_Info)
{
	nr = 2;
	condition = DIA_OWPAL_4_STANDARD_Condition;
	information = DIA_OWPAL_4_STANDARD_Info;
	permanent = TRUE;
	important = TRUE;
};


func int DIA_OWPAL_4_STANDARD_Condition()
{
	if(Npc_IsInState(self,ZS_Talk))
	{
		return TRUE;
	};
};

func void DIA_OWPAL_4_STANDARD_Info()
{
	var int randy;
	randy = Hlp_Random(3);
	if(randy == 0)
	{
		AI_Output(self,other,"DIA_OWPAL_4_STANDARD_04_00");	//Innos is my honor and my honor is my life.
	}
	else if(randy == 1)
	{
		AI_Output(self,other,"DIA_OWPAL_4_STANDARD_04_01");	//We shall stand firm here as long as Innos holds his light over us.
	}
	else
	{
		AI_Output(self,other,"DIA_OWPAL_4_STANDARD_04_02");	//With the help of Innos we shall keep the evil creatures away from here.
	};
	AI_StopProcessInfos(self);
};

func void B_AssignAmbientInfos_OWPAL_4(var C_Npc slf)
{
	DIA_OWPAL_4_EXIT.npc = Hlp_GetInstanceID(slf);
	DIA_OWPAL_4_STANDARD.npc = Hlp_GetInstanceID(slf);
};

