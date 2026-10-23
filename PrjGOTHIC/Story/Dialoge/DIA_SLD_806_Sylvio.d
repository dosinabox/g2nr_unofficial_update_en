
instance DIA_Sylvio_EXIT(C_Info)
{
	npc = SLD_806_Sylvio;
	nr = 999;
	condition = DIA_Common_EXIT_Condition;
	information = DIA_Common_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


instance DIA_Sylvio_Hallo(C_Info)
{
	npc = SLD_806_Sylvio;
	nr = 1;
	condition = DIA_Sylvio_Hallo_Condition;
	information = DIA_Sylvio_Hallo_Info;
	permanent = TRUE;
	description = "What's up?";
};


func int DIA_Sylvio_Hallo_Condition()
{
	return TRUE;
};

func void DIA_Sylvio_Hallo_Info()
{
	AI_Output(other,self,"DIA_Sylvio_Hallo_15_00");	//How's it going?
	AI_Output(self,other,"DIA_Sylvio_Hallo_09_01");	//Have I given you permission to address me?
	self.aivar[AIV_Nerver] += 1;
	AI_StopProcessInfos(self);
};


instance DIA_Sylvio_Thekla(C_Info)
{
	npc = SLD_806_Sylvio;
	nr = 2;
	condition = DIA_Sylvio_Thekla_Condition;
	information = DIA_Sylvio_Thekla_Info;
	description = "Thekla has a problem with you.";
};


func int DIA_Sylvio_Thekla_Condition()
{
	if(Npc_KnowsInfo(other,DIA_Thekla_Problem))
	{
		return TRUE;
	};
};

func void DIA_Sylvio_Thekla_Info()
{
	AI_Output(other,self,"DIA_Sylvio_Thekla_15_00");	//Thekla has a problem with you.
	AI_Output(self,other,"DIA_Sylvio_Thekla_09_01");	//So? What is the dear lady's problem? And why doesn't she come herself?
	AI_Output(other,self,"DIA_Sylvio_Thekla_15_02");	//You know that damn well ...
	if(!Npc_IsDead(Bullco) && (SLD_Bullco_Defeated == FALSE))
	{
		AI_Output(self,other,"DIA_Sylvio_Thekla_09_03");	//(cynically friendly) Why don't you go discuss that with my friend Bullco for a while?
	}
	else
	{
		B_Say(self,other,"$GETOUTOFHERE");
	};
	self.aivar[AIV_Nerver] += 1;
	AI_StopProcessInfos(self);
};


instance DIA_Sylvio_Gossip(C_Info)
{
	npc = SLD_806_Sylvio;
	nr = 3;
	condition = DIA_Sylvio_Gossip_Condition;
	information = DIA_Sylvio_Gossip_Info;
	description = "A lot of people talk about you...";
};


func int DIA_Sylvio_Gossip_Condition()
{
	return TRUE;
};

func void DIA_Sylvio_Gossip_Info()
{
	AI_Output(other,self,"DIA_Sylvio_Gossip_15_00");	//A lot of people talk about you...
	AI_Output(self,other,"DIA_Sylvio_Gossip_09_01");	//A lot of people talk too much.
	self.aivar[AIV_Nerver] += 1;
	AI_StopProcessInfos(self);
};


instance DIA_Sylvio_AboutLee(C_Info)
{
	npc = SLD_806_Sylvio;
	nr = 4;
	condition = DIA_Sylvio_AboutLee_Condition;
	information = DIA_Sylvio_AboutLee_Info;
	description = "What do you think of Lee?";
};


func int DIA_Sylvio_AboutLee_Condition()
{
	return TRUE;
};

func void DIA_Sylvio_AboutLee_Info()
{
	AI_Output(other,self,"DIA_Sylvio_AboutLee_15_00");	//What do you think of Lee?
	AI_Output(self,other,"DIA_Sylvio_AboutLee_09_01");	//(lightly ironic) Oh, he's a good fighter. I wouldn't ever want to pick a fight with him.
	AI_Output(self,other,"DIA_Sylvio_AboutLee_09_02");	//(cold) Unless, of course, it couldn't be avoided.
	self.aivar[AIV_Nerver] += 1;
	AI_StopProcessInfos(self);
};


instance DIA_Sylvio_MenDefeated(C_Info)
{
	npc = SLD_806_Sylvio;
	nr = 5;
	condition = DIA_Sylvio_MenDefeated_Condition;
	information = DIA_Sylvio_MenDefeated_Info;
	important = TRUE;
};


func int DIA_Sylvio_MenDefeated_Condition()
{
	if(C_SylvioMenDefeated() >= 2)
	{
		return TRUE;
	};
};

func void DIA_Sylvio_MenDefeated_Info()
{
	AI_Output(self,other,"DIA_Sylvio_MenDefeated_09_00");	//It has come to my attention that you have it in for my boys!
	if(!Npc_IsDead(Lee))
	{
		if(Lee.aivar[AIV_TalkedToPlayer] == TRUE)
		{
			AI_Output(self,other,"DIA_Sylvio_MenDefeated_09_01");	//And as far as I know, you're one of Lee's proteges.
		};
	};
	AI_Output(self,other,"DIA_Sylvio_MenDefeated_09_02");	//I'm warning you! A few things are going to be different around here soon, and we'll talk about this again then!
	Sylvio_MenDefeated = TRUE;
	AI_StopProcessInfos(self);
};


instance DIA_Sylvio_Asshole(C_Info)
{
	npc = SLD_806_Sylvio;
	nr = 2;
	condition = DIA_Sylvio_Asshole_Condition;
	information = DIA_Sylvio_Asshole_Info;
	description = "Hey, asshole...";
};


func int DIA_Sylvio_Asshole_Condition()
{
	if(self.aivar[AIV_Nerver] >= 1)
	{
		return TRUE;
	};
};

func void DIA_Sylvio_Asshole_Info()
{
	AI_Output(other,self,"DIA_Sylvio_Asshole_15_00");	//Hey, asshole...
	AI_Output(self,other,"DIA_Sylvio_Asshole_09_01");	//You don't actually think I'd get involved in a duel with you?
	AI_Output(self,other,"DIA_Sylvio_Asshole_09_02");	//Go crawl back under your rock.
	self.aivar[AIV_Nerver] += 1;
	AI_StopProcessInfos(self);
};

