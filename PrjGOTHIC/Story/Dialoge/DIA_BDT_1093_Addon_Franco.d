
instance DIA_Addon_Franco_EXIT(C_Info)
{
	npc = BDT_1093_Addon_Franco;
	nr = 999;
	condition = DIA_Addon_Franco_EXIT_Condition;
	information = DIA_Addon_Franco_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


func int DIA_Addon_Franco_EXIT_Condition()
{
	return TRUE;
};

func void DIA_Addon_Franco_EXIT_Info()
{
	if((Franco_Exit == FALSE) && (MIS_HlpLogan == LOG_RUNNING))
	{
		AI_Output(self,other,"DIA_Addon_Franco_EXIT_08_00");	//Don't get lost or you'll wind up as food for the sharks.
		Franco_Exit = TRUE;
	};
	AI_StopProcessInfos(self);
};


instance DIA_Addon_Franco_HI(C_Info)
{
	npc = BDT_1093_Addon_Franco;
	nr = 1;
	condition = DIA_Addon_Franco_HI_Condition;
	information = DIA_Addon_Franco_HI_Info;
	important = TRUE;
};


func int DIA_Addon_Franco_HI_Condition()
{
	return TRUE;
};

func void DIA_Addon_Franco_HI_Info()
{
	AI_Output(self,other,"DIA_Addon_Franco_HI_08_00");	//Hey, what are you doing here? Do you want to get into the camp.
	AI_Output(other,self,"DIA_Addon_Franco_HI_15_01");	//Yes, I am...
	AI_Output(self,other,"DIA_Addon_Franco_HI_08_02");	//I don't care who you are. I'm Franco, I'm the leader here.
	AI_Output(self,other,"DIA_Addon_Franco_HI_08_03");	//So, if you do a good job out here, I'll take you into the camp.
	Log_CreateTopic(TOPIC_Addon_Franco,LOG_MISSION);
	Log_SetTopicStatus(TOPIC_Addon_Franco,LOG_RUNNING);
	B_LogEntry(TOPIC_Addon_Franco,"If I do a good job for Franco, he will get me into the camp.");
	if(Ramon_News == FALSE)
	{
		AI_Output(self,other,"DIA_Addon_Franco_HI_08_04");	//Ramon, the gatekeeper, will tell you if they need new people in the camp. Talk to him.
		Log_AddEntry(TOPIC_Addon_Franco,"I'm supposed to ask Ramon the gatekeeper if they need new people in the camp.");
	};
};


instance DIA_Addon_Franco_Hai(C_Info)
{
	npc = BDT_1093_Addon_Franco;
	nr = 2;
	condition = DIA_Addon_Franco_Hai_Condition;
	information = DIA_Addon_Franco_Hai_Info;
	description = "Thorus needs a new man.";
};


func int DIA_Addon_Franco_Hai_Condition()
{
	if(Ramon_News == TRUE)
	{
		return TRUE;
	};
};

func void DIA_Addon_Franco_Hai_Info()
{
	AI_Output(other,self,"DIA_Addon_Franco_Hai_15_00");	//Thorus needs a new man.
	AI_Output(self,other,"DIA_Addon_Franco_Hai_08_01");	//Good. I'll take care of it.
	AI_Output(other,self,"DIA_Addon_Franco_Hai_15_02");	//Wait a minute, what about me?
	AI_Output(self,other,"DIA_Addon_Franco_Hai_08_03");	//You haven't done anything yet.
	AI_Output(other,self,"DIA_Addon_Franco_Hai_15_04");	//I've done a lot, only YOU don't know about it.
	AI_Output(self,other,"DIA_Addon_Franco_Hai_08_05");	//Okay, you want a chance? You'll get your chance. Move your butt to Logan. The swampsharks are breathing down his neck.
	AI_Output(self,other,"DIA_Addon_Franco_Hai_08_06");	//Help him finish off the beasts and you're as good as in the camp.
	B_LogEntry(TOPIC_Addon_Franco,"Franco wants me to help Logan before he sends me to the camp.");
};


instance DIA_Addon_Franco_Wo(C_Info)
{
	npc = BDT_1093_Addon_Franco;
	nr = 3;
	condition = DIA_Addon_Franco_Wo_Condition;
	information = DIA_Addon_Franco_Wo_Info;
	description = "Where do I find Logan?";
};


func int DIA_Addon_Franco_Wo_Condition()
{
	if(Npc_KnowsInfo(other,DIA_Addon_Franco_Hai) && (MIS_HlpLogan == FALSE))
	{
		if(!Npc_IsDead(Logan))
		{
			return TRUE;
		};
	};
};

func void DIA_Addon_Franco_Wo_Info()
{
	AI_Output(other,self,"DIA_Addon_Franco_Wo_15_00");	//Where do I find Logan?
	AI_Output(self,other,"DIA_Addon_Franco_Wo_08_01");	//If you're standing in front of the camp entrance, follow the rock wall to the left. It's a bit farther into the swamp.
	AI_StopProcessInfos(self);
};


func void B_LoganIsDead()
{
	AI_Output(self,other,"DIA_Addon_Franco_Tot_08_01");	//Damn. He was the best hunter we had out here. Cursed nuisance.
	AI_Output(self,other,"DIA_Addon_Franco_Tot_08_02");	//Be that as it may, I already sent someone else into the camp.
};

instance DIA_Addon_Franco_Tot(C_Info)
{
	npc = BDT_1093_Addon_Franco;
	nr = 5;
	condition = DIA_Addon_Franco_Tot_Condition;
	information = DIA_Addon_Franco_Tot_Info;
	description = "Logan is dead.";
};


func int DIA_Addon_Franco_Tot_Condition()
{
	if((MIS_HlpLogan != LOG_SUCCESS) && Npc_KnowsInfo(other,DIA_Addon_Franco_Hai))
	{
		if(Npc_IsDead(Logan))
		{
			return TRUE;
		};
	};
};

func void DIA_Addon_Franco_Tot_Info()
{
	AI_Output(other,self,"DIA_Addon_Franco_Tot_15_00");	//Logan is dead.
	B_LoganIsDead();
	if(MIS_HlpLogan == LOG_RUNNING)
	{
		MIS_HlpLogan = LOG_OBSOLETE;
		B_CheckLog();
	};
};


instance DIA_Addon_Franco_HaiSuccess(C_Info)
{
	npc = BDT_1093_Addon_Franco;
	nr = 6;
	condition = DIA_Addon_Franco_HaiSuccess_Condition;
	information = DIA_Addon_Franco_HaiSuccess_Info;
	description = "I helped Logan...";
};


func int DIA_Addon_Franco_HaiSuccess_Condition()
{
	if((MIS_HlpLogan == LOG_SUCCESS) && Npc_KnowsInfo(other,DIA_Addon_Franco_Hai))
	{
		return TRUE;
	};
};

func void DIA_Addon_Franco_HaiSuccess_Info()
{
	AI_Output(other,self,"DIA_Addon_Franco_HaiSuccess_15_00");	//I helped Logan...
	if(Npc_IsDead(Logan))
	{
		AI_Output(other,self,"DIA_Addon_Franco_HaiSuccess_15_01");	//... but he didn't survive.
		B_LoganIsDead();
	};
	AI_Output(self,other,"DIA_Addon_Franco_HaiSuccess_08_02");	//Okay, so you fought the swampsharks - you're useful - at least more so than most of the guys here.
	B_GivePlayerXP(XP_Addon_HlpLogan);
	B_LogEntry(TOPIC_Addon_Franco,"Helping Logan wasn't enough for Franco to send me into the camp.");
};


instance DIA_Addon_Franco_MIS2(C_Info)
{
	npc = BDT_1093_Addon_Franco;
	nr = 7;
	condition = DIA_Addon_Franco_MIS2_Condition;
	information = DIA_Addon_Franco_MIS2_Info;
	description = "So can I go to the camp now?";
};


func int DIA_Addon_Franco_MIS2_Condition()
{
	if(Npc_KnowsInfo(other,DIA_Addon_Franco_HaiSuccess) || Npc_KnowsInfo(other,DIA_Addon_Franco_Tot))
	{
		return TRUE;
	};
};

func void DIA_Addon_Franco_MIS2_Info()
{
	AI_Output(other,self,"DIA_Addon_Franco_MIS2_15_00");	//So can I go to the camp now?
	AI_Output(self,other,"DIA_Addon_Franco_MIS2_08_01");	//Listen - there's another thing I need you for.
	AI_Output(self,other,"DIA_Addon_Franco_MIS2_08_02");	//A few days ago, I sent Edgor into the swamp.
	AI_Output(self,other,"DIA_Addon_Franco_MIS2_08_03");	//He was supposed to get me an old stone tablet - but he hasn't been seen since.
	AI_Output(self,other,"DIA_Addon_Franco_MIS2_08_04");	//See what he's doing and bring me that damned stone tablet.
	MIS_HlpEdgor = LOG_RUNNING;
	Log_CreateTopic(TOPIC_Addon_Stoneplate,LOG_MISSION);
	Log_SetTopicStatus(TOPIC_Addon_Stoneplate,LOG_RUNNING);
	B_LogEntries(TOPIC_Addon_Stoneplate,"Franco wants a stone tablet that Edgor was supposed to bring him. Now I am supposed to take care of it.");
	B_LogNextEntry(TOPIC_Addon_Franco,"Franco wants me to help Edgor before he sends me to the camp.");
};


instance DIA_Addon_Franco_While(C_Info)
{
	npc = BDT_1093_Addon_Franco;
	nr = 8;
	condition = DIA_Addon_Franco_While_Condition;
	information = DIA_Addon_Franco_While_Info;
	description = "What about gold?";
};


func int DIA_Addon_Franco_While_Condition()
{
	if(Npc_KnowsInfo(other,DIA_Addon_Franco_HaiSuccess))
	{
		return TRUE;
	};
};

func void DIA_Addon_Franco_While_Info()
{
	AI_Output(other,self,"DIA_Addon_Franco_While_15_00");	//What about gold?
	AI_Output(self,other,"DIA_Addon_Franco_While_08_01");	//What?
	AI_Output(other,self,"DIA_Addon_Franco_While_15_02");	//Do I get anything for my work here in the swamp?
	AI_Output(self,other,"DIA_Addon_Franco_While_08_03");	//(extremely friendly) You want gold? Sure, how much do you want? Fifty gold nuggets? A hundred? I'll give you as much gold as you can carry...
	AI_Output(self,other,"DIA_Addon_Franco_While_08_04");	//(loudly) Who do you think you are? Are you trying to make a fool out of me?
	AI_Output(self,other,"DIA_Addon_Franco_While_08_05");	//Now push off and do something! Otherwise, you won't get so much as one CRUMB OF GOLD!!
	AI_StopProcessInfos(self);
};


instance DIA_Addon_Franco_WOEDGOR(C_Info)
{
	npc = BDT_1093_Addon_Franco;
	nr = 9;
	condition = DIA_Addon_Franco_WOEDGOR_Condition;
	information = DIA_Addon_Franco_WOEDGOR_Info;
	permanent = TRUE;
	description = "So WHERE can I find this Edgor?";
};


func int DIA_Addon_Franco_WOEDGOR_Condition()
{
	if(MIS_HlpEdgor == LOG_RUNNING)
	{
		if(!Npc_HasItems(other,ItMi_Addon_Stone_04))
		{
			return TRUE;
		};
	};
};

func void DIA_Addon_Franco_WOEDGOR_Info()
{
	AI_Output(other,self,"DIA_Addon_Franco_WOEDGOR_15_00");	//(sighs) So, WHERE do I find this Edgor?
	AI_Output(self,other,"DIA_Addon_Franco_WOEDGOR_08_01");	//Do you want the easy way or the fast way?
	Info_ClearChoices(DIA_Addon_Franco_WOEDGOR);
	Info_AddChoice(DIA_Addon_Franco_WOEDGOR,"I'll take the fast way.",DIA_Addon_Franco_WOEDGOR_Fast);
	Info_AddChoice(DIA_Addon_Franco_WOEDGOR,"Tell me the easy way.",DIA_Addon_Franco_WOEDGOR_Easy);
};

func void B_Addon_Franco_There()
{
	AI_Output(self,other,"DIA_Addon_Franco_There_08_00");	//There are ruins everywhere. He's sitting around somewhere there.
	AI_Output(self,other,"DIA_Addon_Franco_There_08_01");	//I assume he was smart enough to build himself a fire. You should be able to find THAT.
};

func void DIA_Addon_Franco_WOEDGOR_Easy()
{
	AI_Output(other,self,"DIA_Addon_Franco_WOEDGOR_Easy_15_00");	//Tell me the easy way.
	AI_Output(self,other,"DIA_Addon_Franco_WOEDGOR_Easy_08_01");	//Follow the path to the front gate. Sancho should be standing there.
	AI_Output(self,other,"DIA_Addon_Franco_WOEDGOR_Easy_08_02");	//Go left from there and follow the boardwalk
	B_Addon_Franco_There();
	Info_ClearChoices(DIA_Addon_Franco_WOEDGOR);
};

func void DIA_Addon_Franco_WOEDGOR_Fast()
{
	AI_Output(other,self,"DIA_Addon_Franco_WOEDGOR_Fast_15_00");	//I'll take the fast way.
	AI_Output(self,other,"DIA_Addon_Franco_WOEDGOR_Fast_08_01");	//Okay. From here go diagonally left past the boardwalk, into the swamp.
	B_Addon_Franco_There();
	Info_ClearChoices(DIA_Addon_Franco_WOEDGOR);
};


instance DIA_Addon_Franco_Tafel(C_Info)
{
	npc = BDT_1093_Addon_Franco;
	nr = 10;
	condition = DIA_Addon_Franco_Tafel_Condition;
	information = DIA_Addon_Franco_Tafel_Info;
	description = "Here's the stone tablet.";
};


func int DIA_Addon_Franco_Tafel_Condition()
{
	if(MIS_HlpEdgor == LOG_RUNNING)
	{
		if(Npc_HasItems(other,ItMi_Addon_Stone_04))
		{
			return TRUE;
		};
	};
};

func void DIA_Addon_Franco_Tafel_Info()
{
	AI_Output(other,self,"DIA_Addon_Franco_Tafel_15_00");	//Here's the stone tablet.
	B_GiveInvItems(other,self,ItMi_Addon_Stone_04,1);
	AI_Output(self,other,"DIA_Addon_Franco_Tafel_08_01");	//Good, very good. Raven will be pleased with you.
	MIS_HlpEdgor = LOG_SUCCESS;
	B_GivePlayerXP(XP_Addon_HlpEdgor);
	B_LogEntry(TOPIC_Addon_Franco,"I brought Franco the stone tablet that he wanted.");
};


instance DIA_Addon_Franco_JemandAnderen(C_Info)
{
	npc = BDT_1093_Addon_Franco;
	nr = 11;
	condition = DIA_Addon_Franco_JemandAnderen_Condition;
	information = DIA_Addon_Franco_JemandAnderen_Info;
	description = "What about the camp now? Can I finally go in?";
};


func int DIA_Addon_Franco_JemandAnderen_Condition()
{
	if(Npc_KnowsInfo(other,DIA_Addon_Franco_Tafel))
	{
		return TRUE;
	};
};

func void DIA_Addon_Franco_JemandAnderen_Info()
{
	AI_Output(other,self,"DIA_Addon_Franco_JemandAnderen_15_00");	//What about the camp now? Can I finally go in?
	if(!Npc_IsDead(Logan))
	{
		AI_Output(self,other,"DIA_Addon_Franco_JemandAnderen_08_01");	//No, I already sent Logan in. He was ahead of you in the list.
		Logan_Inside = TRUE;
		AI_Teleport(Logan,"BL_INN_03_B");
		B_StartOtherRoutine(Logan,"LAGER");
	}
	else
	{
		AI_Output(self,other,"DIA_Addon_Franco_JemandAnderen_08_02");	//No, I already sent someone else in.
	};
	AI_Output(self,other,"DIA_Addon_Franco_JemandAnderen_08_03");	//And at the moment, there's no need for another man in the camp.
	AI_Output(self,other,"DIA_Addon_Franco_JemandAnderen_08_04");	//Besides, I can really use you here, (grins) now that Logan isn't here any more.
	B_LogEntry(TOPIC_Addon_Franco,"Franco won't send me to the camp. I think I will have to take care of the Franco problem...");
};


instance DIA_Addon_Franco_Fight(C_Info)
{
	npc = BDT_1093_Addon_Franco;
	nr = 12;
	condition = DIA_Addon_Franco_Fight_Condition;
	information = DIA_Addon_Franco_Fight_Info;
	permanent = TRUE;
	description = "Send me in NOW!";
};


func int DIA_Addon_Franco_Fight_Condition()
{
	if(!Npc_IsDead(Ramon))
	{
		return TRUE;
	};
};

func void DIA_Addon_Franco_Fight_Info()
{
	AI_Output(other,self,"DIA_Addon_Franco_Fight_15_00");	//Send me in NOW!
	AI_Output(self,other,"DIA_Addon_Franco_Fight_08_01");	//(dangerously friendly) And what if I say no?
	Info_ClearChoices(DIA_Addon_Franco_Fight);
	Info_AddChoice(DIA_Addon_Franco_Fight,"Then I'll just wait a bit...",DIA_Addon_Franco_Fight_Nothing);
	Info_AddChoice(DIA_Addon_Franco_Fight,"Then you'll simply regret it.",DIA_Addon_Franco_Fight_Duel);
};

func void DIA_Addon_Franco_Fight_Duel()
{
	AI_Output(other,self,"DIA_Addon_Franco_Fight_Duel_15_00");	//Then you'll simply regret it.
	AI_Output(self,other,"DIA_Addon_Franco_Fight_Duel_08_01");	//Are you threatening me? YOU? Want to threaten ME? - It's time for a lesson...
	Info_ClearChoices(DIA_Addon_Franco_Fight);
	AI_StopProcessInfos(self);
	B_Attack(self,other,AR_NONE,1);
};

func void DIA_Addon_Franco_Fight_Nothing()
{
	AI_Output(other,self,"DIA_Addon_Franco_Fight_Nothing_15_00");	//Then I'll just wait a bit...
	AI_Output(self,other,"DIA_Addon_Franco_Fight_Nothing_08_01");	//(mockingly) Exactly.
	Info_ClearChoices(DIA_Addon_Franco_Fight);
	AI_StopProcessInfos(self);
};


instance DIA_Addon_Franco_Pig(C_Info)
{
	npc = BDT_1093_Addon_Franco;
	nr = 13;
	condition = DIA_Addon_Franco_Pig_Condition;
	information = DIA_Addon_Franco_Pig_Info;
	permanent = TRUE;
	description = "You swine! I'll get you!";
};


func int DIA_Addon_Franco_Pig_Condition()
{
	if(Npc_KnowsInfo(other,DIA_Addon_Franco_JemandAnderen))
	{
		if(!Npc_IsDead(Ramon))
		{
			return TRUE;
		};
	};
};

func void DIA_Addon_Franco_Pig_Info()
{
	AI_Output(other,self,"DIA_Addon_Franco_Pig_15_00");	//You swine! I'll get you!
	AI_Output(self,other,"DIA_Addon_Franco_Pig_08_01");	//(strained) You miserable little wretch, you want to mess with ME? Just you wait!
	AI_StopProcessInfos(self);
	B_Attack(self,other,AR_NONE,1);
};

