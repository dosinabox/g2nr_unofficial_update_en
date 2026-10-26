
instance DIA_SLD_820_EXIT(C_Info)
{
	npc = SLD_820_Soeldner;
	nr = 999;
	condition = DIA_Common_EXIT_Condition;
	information = DIA_Common_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


instance DIA_SLD_820_Halt(C_Info)
{
	npc = SLD_820_Soeldner;
	nr = 1;
	condition = DIA_SLD_820_Halt_Condition;
	information = DIA_SLD_820_Halt_Info;
	important = TRUE;
};


func int DIA_SLD_820_Halt_Condition()
{
	if((other.guild != GIL_SLD) && (other.guild != GIL_DJG))
	{
		return TRUE;
	};
};

func void DIA_SLD_820_Halt_Info()
{
	if(Npc_GetDistToWP(other,"NW_BIGFARM_HOUSE_01") >= 500)
	{
		AI_Output(self,other,"DIA_SLD_820_Halt_07_00");	//Where d'you think you're going?
		AI_Output(other,self,"DIA_SLD_820_Halt_15_01");	//To the house, of course.
	};
	AI_Output(self,other,"DIA_SLD_820_Halt_07_02");	//Onar pays us not to let guys like you in here!
	if(VisibleGuild(other) == GIL_MIL)
	{
		AI_Output(self,other,"DIA_SLD_820_Halt_07_03");	//Just don't let any militia in here! - Those were his exact words.
	};
	AI_Output(other,self,"DIA_SLD_820_Halt_15_04");	//I want to talk to Lee!
	AI_Output(self,other,"DIA_SLD_820_Halt_07_05");	//What do you want from him?
	Info_ClearChoices(DIA_SLD_820_Halt);
	Info_AddChoice(DIA_SLD_820_Halt,"He and I go way back ...",DIA_SLD_820_Halt_KenneLee);
	if(other.guild == GIL_NONE)
	{
		Info_AddChoice(DIA_SLD_820_Halt,"I want to join the mercenaries!",DIA_SLD_820_Halt_WannaJoin);
	};
};

func void B_SLD_820_LeeIsRight()
{
	AI_Output(self,other,"B_SLD_820_LeeIsRight_07_00");	//Lee is in the right wing. Don't even think about wandering around anywhere else!
};

func void DIA_SLD_820_Halt_WannaJoin()
{
	AI_Output(other,self,"DIA_SLD_820_Halt_WannaJoin_15_00");	//I want to join the mercenaries!
	AI_Output(self,other,"DIA_SLD_820_Halt_WannaJoin_07_01");	//Ah, fresh cannon fodder! Then go on in.
	B_SLD_820_LeeIsRight();
	AI_Output(self,other,"DIA_SLD_820_Halt_WannaJoin_07_02");	//But above all, leave Onar alone! He doesn't like it when people talk to him without being asked. Especially not guys like you.
	AI_StopProcessInfos(self);
};

func void DIA_SLD_820_Halt_KenneLee()
{
	AI_Output(other,self,"DIA_SLD_820_Halt_KenneLee_15_00");	//He and I go way back...
	AI_Output(self,other,"DIA_SLD_820_Halt_KenneLee_07_01");	//YOU'RE a pal of Lee's? I don't believe a word! But go on in, if he doesn't recognize you, you'll know it ... (laughs)
	B_SLD_820_LeeIsRight();
	AI_StopProcessInfos(self);
};


instance DIA_SLD_820_PERM(C_Info)
{
	npc = SLD_820_Soeldner;
	nr = 1;
	condition = DIA_SLD_820_PERM_Condition;
	information = DIA_SLD_820_PERM_Info;
	permanent = TRUE;
	description = "How's it going?";
};


func int DIA_SLD_820_PERM_Condition()
{
	return TRUE;
};

func void DIA_SLD_820_PERM_Info()
{
	AI_Output(other,self,"DIA_SLD_820_PERM_15_00");	//How's it going?
	AI_Output(self,other,"DIA_SLD_820_PERM_07_01");	//Go on in, if you want, but don't babble at me.
	AI_StopProcessInfos(self);
};

