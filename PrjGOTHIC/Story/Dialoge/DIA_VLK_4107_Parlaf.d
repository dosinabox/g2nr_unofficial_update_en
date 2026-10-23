
instance DIA_Parlaf_EXIT(C_Info)
{
	npc = VLK_4107_Parlaf;
	nr = 999;
	condition = DIA_Parlaf_EXIT_Condition;
	information = DIA_Parlaf_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


func int DIA_Parlaf_EXIT_Condition()
{
	return TRUE;
};

func void DIA_Parlaf_EXIT_Info()
{
	AI_StopProcessInfos(self);
};


instance DIA_Parlaf_HALLO(C_Info)
{
	npc = VLK_4107_Parlaf;
	nr = 1;
	condition = DIA_Parlaf_HALLO_Condition;
	information = DIA_Parlaf_HALLO_Info;
	description = "Hey, how are you?";
};


func int DIA_Parlaf_HALLO_Condition()
{
	return TRUE;
};

func void DIA_Parlaf_HALLO_Info()
{
	AI_Output(other,self,"DIA_Parlaf_HALLO_15_00");	//Hey, how are you?
	AI_Output(self,other,"DIA_Parlaf_HALLO_03_01");	//How do you think I'm doing? I spend the whole day at the grindstone, sharpening blades.
	if(!Npc_IsDead(Engor))
	{
		AI_Output(self,other,"DIA_Parlaf_HALLO_03_02");	//And yesterday Engor shortened our rations again. If it goes on like this, we're all going to starve.
		AI_Output(self,other,"DIA_Parlaf_HALLO_03_03");	//Or we'll all be killed by orcs. Not a pleasant prospect.
	};
};


instance DIA_Parlaf_ENGOR(C_Info)
{
	npc = VLK_4107_Parlaf;
	nr = 2;
	condition = DIA_Parlaf_ENGOR_Condition;
	information = DIA_Parlaf_ENGOR_Info;
	description = "Who is Engor?";
};


func int DIA_Parlaf_ENGOR_Condition()
{
	if(Npc_KnowsInfo(other,DIA_Parlaf_HALLO))
	{
		if(!Npc_IsDead(Engor))
		{
			return TRUE;
		};
	};
};

func void DIA_Parlaf_ENGOR_Info()
{
	AI_Output(other,self,"DIA_Parlaf_ENGOR_15_00");	//Who is Engor?
	AI_Output(self,other,"DIA_Parlaf_ENGOR_03_01");	//Engor manages the provisions and shares out the rations. And they get smaller every week.
	AI_Output(self,other,"DIA_Parlaf_ENGOR_03_02");	//Sure, you can bargain with him, but only for cold, hard cash.
	AI_Output(other,self,"DIA_Parlaf_ENGOR_15_03");	//And you can't afford that?
	AI_Output(self,other,"DIA_Parlaf_ENGOR_03_04");	//The most I can get for the lousy pay we collect is a couple of turnips!
	B_EngorTradeLog();
};


instance DIA_Parlaf_Wo(C_Info)
{
	npc = VLK_4107_Parlaf;
	nr = 3;
	condition = DIA_Parlaf_Wo_Condition;
	information = DIA_Parlaf_Wo_Info;
	description = "Where can I find this Engor?";
};


func int DIA_Parlaf_Wo_Condition()
{
	if(Npc_KnowsInfo(other,DIA_Parlaf_ENGOR))
	{
		if(!Npc_IsDead(Engor))
		{
			return TRUE;
		};
	};
};

func void DIA_Parlaf_Wo_Info()
{
	AI_Output(other,self,"DIA_Parlaf_Wo_15_00");	//Where can I find this Engor?
	AI_Output(self,other,"DIA_Parlaf_Wo_03_01");	//In the knights' house. Just go through the open entryway next to the smithy.
};


var int DIA_Parlaf_SATT_OneTime;

instance DIA_Parlaf_HUNGRIG(C_Info)
{
	npc = VLK_4107_Parlaf;
	nr = 2;
	condition = DIA_Parlaf_HUNGRIG_Condition;
	information = DIA_Parlaf_HUNGRIG_Info;
	permanent = TRUE;
	description = "What's new?";
};


func int DIA_Parlaf_HUNGRIG_Condition()
{
	if(Npc_KnowsInfo(other,DIA_Parlaf_HALLO))
	{
		return TRUE;
	};
};

func void DIA_Parlaf_HUNGRIG_Info()
{
	AI_Output(other,self,"DIA_Parlaf_HUNGRIG_15_00");	//What's up?
	if(!Npc_IsDead(Engor) && (MIS_Engor_BringMeat != LOG_SUCCESS))
	{
		AI_Output(self,other,"DIA_Parlaf_HUNGRIG_03_01");	//That damned Engor should hand out more rations!
	}
	else if(!Npc_IsDead(Engor) && (MIS_Engor_BringMeat == LOG_SUCCESS) && (DIA_Parlaf_SATT_OneTime == FALSE))
	{
		AI_Output(self,other,"DIA_Parlaf_SATT_03_01");	//Engor handed out a new ration of meat. Man, was that badly needed.
		DIA_Parlaf_SATT_OneTime = TRUE;
	}
	else
	{
		AI_Output(self,other,"DIA_Parlaf_SATT_03_02");	//Your arrival is the only news that's really new.
	};
};

