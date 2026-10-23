
instance DIA_PAL_269_EXIT(C_Info)
{
	npc = PAL_269_Ritter;
	nr = 999;
	condition = DIA_Common_EXIT_Condition;
	information = DIA_Common_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


var int DIA_PAL_269_HERO_NoPerm;

instance DIA_PAL_269_HERO(C_Info)
{
	npc = PAL_269_Ritter;
	condition = DIA_PAL_269_HERO_Condition;
	information = DIA_PAL_269_HERO_Info;
	important = TRUE;
	permanent = TRUE;
};


func int DIA_PAL_269_HERO_Condition()
{
	if(Npc_IsInState(self,ZS_Talk))
	{
		return TRUE;
	};
};

func void DIA_PAL_269_HERO_Info()
{
	AI_Output(self,other,"DIA_Ritter_HERO_04_00");	//Your appearance here is a sign for all of us. We all draw new courage from it.
	if(DIA_PAL_269_HERO_NoPerm == FALSE)
	{
		AI_Output(self,other,"DIA_Ritter_HERO_04_01");	//We know that our lads in the city have not forgotten us. The Eye of Innos watches over us.
		AI_Output(self,other,"DIA_Ritter_HERO_04_02");	//And if the orcs and dragons storm the gates, we shall meet them upright, to victory or death.
		DIA_PAL_269_HERO_NoPerm = TRUE;
	};
	AI_StopProcessInfos(self);
};

