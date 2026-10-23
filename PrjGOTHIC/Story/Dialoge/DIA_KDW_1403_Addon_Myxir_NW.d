
instance DIA_Addon_Myxir_EXIT(C_Info)
{
	npc = KDW_1403_Addon_Myxir_NW;
	nr = 999;
	condition = DIA_Addon_Myxir_EXIT_Condition;
	information = DIA_Addon_Myxir_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


func int DIA_Addon_Myxir_EXIT_Condition()
{
	return TRUE;
};

func void DIA_Addon_Myxir_EXIT_Info()
{
	AI_StopProcessInfos(self);
};


instance DIA_Addon_Myxir_Hallo(C_Info)
{
	npc = KDW_1403_Addon_Myxir_NW;
	nr = 5;
	condition = DIA_Addon_Myxir_Hallo_Condition;
	information = DIA_Addon_Myxir_Hallo_Info;
	description = "Everything all right?";
};


func int DIA_Addon_Myxir_Hallo_Condition()
{
	return TRUE;
};

func void DIA_Addon_Myxir_Hallo_Info()
{
	AI_Output(other,self,"DIA_Addon_Myxir_Hallo_15_00");	//Everything all right?
	AI_Output(self,other,"DIA_Addon_Myxir_Hallo_12_01");	//It's very brave of you to just walk in here.
};


instance DIA_Addon_Myxir_WasMachstDu(C_Info)
{
	npc = KDW_1403_Addon_Myxir_NW;
	nr = 5;
	condition = DIA_Addon_Myxir_WasMachstDu_Condition;
	information = DIA_Addon_Myxir_WasMachstDu_Info;
	description = "What are you doing here?";
};


func int DIA_Addon_Myxir_WasMachstDu_Condition()
{
	if(Npc_KnowsInfo(other,DIA_Addon_Myxir_Hallo))
	{
		return TRUE;
	};
};

func void DIA_Addon_Myxir_WasMachstDu_Info()
{
	AI_Output(other,self,"DIA_Addon_Myxir_WasMachstDu_15_00");	//What are you doing here?
	AI_Output(self,other,"DIA_Addon_Myxir_WasMachstDu_12_01");	//I'm studying the language of the builders.
	AI_Output(self,other,"DIA_Addon_Myxir_WasMachstDu_12_02");	//The language is the key to understanding the ancient people.
	AI_Output(self,other,"DIA_Addon_Myxir_WasMachstDu_12_03");	//Each one of us must learn it, or this expedition will be over before it even begins.
	AI_Output(self,other,"DIA_Addon_Myxir_WasMachstDu_12_04");	//The builders used stone tablets to pass on their knowledge. Unfortunately, many of them are broken or were stolen long ago.
};


instance DIA_Addon_Myxir_Steintafeln(C_Info)
{
	npc = KDW_1403_Addon_Myxir_NW;
	nr = 5;
	condition = DIA_Addon_Myxir_Steintafeln_Condition;
	information = DIA_Addon_Myxir_Steintafeln_Info;
	description = "What's on these stone tablets, then?";
};


func int DIA_Addon_Myxir_Steintafeln_Condition()
{
	if(Npc_KnowsInfo(other,DIA_Addon_Myxir_WasMachstDu))
	{
		return TRUE;
	};
};

func void DIA_Addon_Myxir_Steintafeln_Info()
{
	AI_Output(other,self,"DIA_Addon_Myxir_Steintafeln_15_00");	//What's on these stone tablets, then?
	AI_Output(self,other,"DIA_Addon_Myxir_Steintafeln_12_01");	//They contain the collected knowledge of the ancient people.
	AI_Output(self,other,"DIA_Addon_Myxir_Steintafeln_12_02");	//Some of them increase knowledge of combat and magic by magical means.
	AI_Output(self,other,"DIA_Addon_Myxir_Steintafeln_12_03");	//For someone who can read the tablets, they are a real treasure.
	if(TOPIC_End_Stoneplates == FALSE)
	{
		Log_CreateTopic(TOPIC_Addon_Stoneplates,LOG_MISSION);
		Log_SetTopicStatus(TOPIC_Addon_Stoneplates,LOG_RUNNING);
	};
	B_LogEntry(TOPIC_Addon_Stoneplates,"The stone tablets contain the knowledge of the old people of the builders. Some of them magically increase knowledge of combat and magic. However, one has to be able to read them.");
};


instance DIA_Addon_Myxir_WillYouTeachMe(C_Info)
{
	npc = KDW_1403_Addon_Myxir_NW;
	nr = 10;
	condition = DIA_Addon_Myxir_WillYouTeachMe_Condition;
	information = DIA_Addon_Myxir_WillYouTeachMe_Info;
	description = "Can you teach me to read the language?";
};


func int DIA_Addon_Myxir_WillYouTeachMe_Condition()
{
	if(Npc_KnowsInfo(other,DIA_Addon_Myxir_WasMachstDu))
	{
		return TRUE;
	};
};

func void DIA_Addon_Myxir_WillYouTeachMe_Info()
{
	B_Myxir_WillYouTeachMe();
};

