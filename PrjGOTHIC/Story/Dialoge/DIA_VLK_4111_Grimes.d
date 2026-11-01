
instance DIA_Grimes_EXIT(C_Info)
{
	npc = VLK_4111_Grimes;
	nr = 999;
	condition = DIA_Common_EXIT_Condition;
	information = DIA_Common_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


instance DIA_Grimes_Hallo(C_Info)
{
	npc = VLK_4111_Grimes;
	nr = 2;
	condition = DIA_Grimes_Hallo_Condition;
	information = DIA_Grimes_Hallo_Info;
	important = TRUE;
};


func int DIA_Grimes_Hallo_Condition()
{
	if(Npc_IsInState(self,ZS_Talk))
	{
		return TRUE;
	};
};

func void DIA_Grimes_Hallo_Info()
{
	AI_Output(self,other,"DIA_Grimes_Hallo_05_00");	//You? Who would have thought we'd see each other again.
	AI_Output(self,other,"DIA_Grimes_Hallo_05_01");	//So it looks like we both know how to stay alive, and as you can see I've stuck with prospecting.
	Wld_InsertNpc(Snapper,"OW_PATH_148_A");
	Wld_InsertNpc(Snapper,"OW_PATH_146");
	Wld_InsertNpc(Snapper,"OW_PATH_147");
	Wld_InsertNpc(Snapper,"OW_PATH_148");
	Wld_InsertNpc(Snapper,"OW_PATH_264");
};


instance DIA_Grimes_Erz(C_Info)
{
	npc = VLK_4111_Grimes;
	nr = 2;
	condition = DIA_Grimes_Erz_Condition;
	information = DIA_Grimes_Erz_Info;
	description = "How much ore have you already mined?";
};


func int DIA_Grimes_Erz_Condition()
{
	if((Kapitel == 2) && (MIS_ScoutMine == LOG_RUNNING))
	{
		return TRUE;
	};
};

func void DIA_Grimes_Erz_Info()
{
	AI_Output(other,self,"DIA_Grimes_Erz_15_00");	//How much ore have you already mined?
	AI_Output(self,other,"DIA_Grimes_Erz_05_01");	//A few chests. But there's nothing of that left here.
	AI_Output(self,other,"DIA_Grimes_Erz_05_02");	//Paladin Marcos decided to take the ore to the castle, because we were constantly being attacked by orcs.
};


instance DIA_Grimes_Weg(C_Info)
{
	npc = VLK_4111_Grimes;
	nr = 3;
	condition = DIA_Grimes_Weg_Condition;
	information = DIA_Grimes_Weg_Info;
	description = "Do you know which way Marcos went?";
};


func int DIA_Grimes_Weg_Condition()
{
	if(Npc_KnowsInfo(other,DIA_Grimes_Erz) && !Npc_KnowsInfo(other,DIA_Marcos_Garond))
	{
		return TRUE;
	};
};

func void DIA_Grimes_Weg_Info()
{
	AI_Output(other,self,"DIA_Grimes_Weg_15_00");	//Do you know which way Marcos went?
	AI_Output(self,other,"DIA_Grimes_Weg_05_01");	//He didn't take the direct route - instead he wanted to cross the river where it was frozen.
	AI_Output(self,other,"DIA_Grimes_Weg_05_02");	//He wanted to cut around and approach the castle from the west.
	B_LogEntry(TOPIC_ScoutMine,"Marcos and his group crossed the frozen river and took a detour to approach the castle.");
};


instance DIA_Grimes_Grimes(C_Info)
{
	npc = VLK_4111_Grimes;
	nr = 2;
	condition = DIA_Grimes_Grimes_Condition;
	information = DIA_Grimes_Grimes_Info;
	description = "Don't you want to leave the valley?";
};


func int DIA_Grimes_Grimes_Condition()
{
	return TRUE;
};

func void DIA_Grimes_Grimes_Info()
{
	AI_Output(other,self,"DIA_Grimes_Grimes_15_00");	//Don't you want to leave the valley?
	AI_Output(self,other,"DIA_Grimes_Grimes_05_01");	//No, I'll keep on mining ore.
	AI_Output(self,other,"DIA_Grimes_Grimes_05_02");	//I'm not going to let a few orcs stop me - I've been through a lot more than that.
	AI_Output(self,other,"DIA_Grimes_Grimes_05_03");	//Back then when we were digging in the old mine, and suddenly the water broke in ...
	AI_Output(self,other,"DIA_Grimes_Grimes_05_04");	//But those are old stories.
};


instance DIA_Grimes_PERM(C_Info)
{
	npc = VLK_4111_Grimes;
	nr = 2;
	condition = DIA_Grimes_PERM_Condition;
	information = DIA_Grimes_PERM_Info;
	permanent = TRUE;
	description = "How's your work?";
};


func int DIA_Grimes_PERM_Condition()
{
	return TRUE;
};

func void DIA_Grimes_PERM_Info()
{
	AI_Output(other,self,"DIA_Grimes_PERM_15_00");	//How's your work?
	AI_Output(self,other,"DIA_Grimes_PERM_05_01");	//This rock is damn stubborn - almost like it was trying to prevent us from taking the ore.
};

