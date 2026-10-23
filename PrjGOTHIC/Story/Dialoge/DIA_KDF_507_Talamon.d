
instance DIA_Talamon_EXIT(C_Info)
{
	npc = KDF_507_Talamon;
	nr = 999;
	condition = DIA_Common_EXIT_Condition;
	information = DIA_Common_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


const string KDF_507_Checkpoint = "NW_MONASTERY_SEALROOM_01";

instance DIA_KDF_507_Talamon_FirstWarn(C_Info)
{
	npc = KDF_507_Talamon;
	nr = 1;
	condition = DIA_KDF_507_Talamon_FirstWarn_Condition;
	information = DIA_KDF_507_Talamon_FirstWarn_Info;
	permanent = TRUE;
	important = TRUE;
};


func int DIA_KDF_507_Talamon_FirstWarn_Condition()
{
	if(Pyrokar_LetYouPassTalamon == FALSE)
	{
		if(C_NpcHasGuardStatus(self,KDF_507_Checkpoint,GP_NONE))
		{
			return TRUE;
		};
	};
};

func void DIA_KDF_507_Talamon_FirstWarn_Info()
{
	AI_Output(self,other,"DIA_KDF_507_Talamon_FirstWarn_04_00");	//You are not permitted to go farther. Turn back!
	AI_StopProcessInfos(self);
	other.aivar[AIV_LastDistToWP] = Npc_GetDistToWP(other,KDF_507_Checkpoint);
	self.aivar[AIV_Guardpassage_Status] = GP_FirstWarnGiven;
};


instance DIA_KDF_507_Talamon_SecondWarn(C_Info)
{
	npc = KDF_507_Talamon;
	nr = 2;
	condition = DIA_KDF_507_Talamon_SecondWarn_Condition;
	information = DIA_KDF_507_Talamon_SecondWarn_Info;
	permanent = TRUE;
	important = TRUE;
};


func int DIA_KDF_507_Talamon_SecondWarn_Condition()
{
	if(Pyrokar_LetYouPassTalamon == FALSE)
	{
		if(C_NpcHasGuardStatus(self,KDF_507_Checkpoint,GP_FirstWarnGiven))
		{
			return TRUE;
		};
	};
};

func void DIA_KDF_507_Talamon_SecondWarn_Info()
{
	AI_Output(self,other,"DIA_KDF_507_Talamon_SecondWarn_04_00");	//Innos will turn his wrath upon you if you do not turn back!
	other.aivar[AIV_LastDistToWP] = Npc_GetDistToWP(other,KDF_507_Checkpoint);
	self.aivar[AIV_Guardpassage_Status] = GP_SecondWarnGiven;
	AI_StopProcessInfos(self);
};


instance DIA_KDF_507_Talamon_Attack(C_Info)
{
	npc = KDF_507_Talamon;
	nr = 3;
	condition = DIA_KDF_507_Talamon_Attack_Condition;
	information = DIA_KDF_507_Talamon_Attack_Info;
	permanent = TRUE;
	important = TRUE;
};


func int DIA_KDF_507_Talamon_Attack_Condition()
{
	if(Pyrokar_LetYouPassTalamon == FALSE)
	{
		if(C_NpcHasGuardStatus(self,KDF_507_Checkpoint,GP_SecondWarnGiven))
		{
			return TRUE;
		};
	};
};

func void DIA_KDF_507_Talamon_Attack_Info()
{
	other.aivar[AIV_LastDistToWP] = 0;
	self.aivar[AIV_Guardpassage_Status] = GP_NONE;
	AI_StopProcessInfos(self);
	B_Attack(self,other,AR_GuardStopsIntruder,1);
};


instance DIA_Talamon_KAP5_Stop(C_Info)
{
	npc = KDF_507_Talamon;
	nr = 50;
	condition = DIA_Talamon_KAP5_Stop_Condition;
	information = DIA_Talamon_KAP5_Stop_Info;
	important = TRUE;
};


func int DIA_Talamon_KAP5_Stop_Condition()
{
	if(Pyrokar_LetYouPassTalamon == TRUE)
	{
		return TRUE;
	};
};

func void DIA_Talamon_KAP5_Stop_Info()
{
	AI_Output(self,other,"DIA_Talamon_KAP5_Stop_04_00");	//You are not permitted to go farther. Turn back!
	AI_Output(other,self,"DIA_Talamon_KAP5_Stop_15_01");	//Pyrokar says I'm allowed to examine Xardas' book.
	AI_Output(self,other,"DIA_Talamon_KAP5_Stop_04_02");	//So, he says that. All right, you may enter. The book you are looking for is over there on the alchemist's bench.
	self.aivar[AIV_PASSGATE] = TRUE;
	self.aivar[AIV_NewsOverride] = FALSE;
	self.flags = 0;
	Npc_ExchangeRoutine(self,"PASSGRANTED");
	B_LogEntry(TOPIC_BuchHallenVonIrdorath,"Talamon kept Xardas' book on an alchemist's bench in the cellar.");
};


instance DIA_Talamon_FoundSecretDoor(C_Info)
{
	npc = KDF_507_Talamon;
	nr = 51;
	condition = DIA_Talamon_FoundSecretDoor_Condition;
	information = DIA_Talamon_FoundSecretDoor_Info;
	description = "I found a secret door.";
};


func int DIA_Talamon_FoundSecretDoor_Condition()
{
	if(SecretLibraryIsOpen == TRUE)
	{
		return TRUE;
	};
};

func void DIA_Talamon_FoundSecretDoor_Info()
{
	AI_Output(other,self,"DIA_Talamon_FoundSecretDoor_15_00");	//I found a secret door.
	AI_Output(self,other,"DIA_Talamon_FoundSecretDoor_04_01");	//(surprised) What? Where?
	AI_Output(other,self,"DIA_Talamon_FoundSecretDoor_15_02");	//Behind a bookshelf.
	AI_Output(self,other,"DIA_Talamon_FoundSecretDoor_04_03");	//What's behind it?
	AI_Output(other,self,"DIA_Talamon_FoundSecretDoor_15_04");	//It looks like an old underground vault.
	AI_Output(self,other,"DIA_Talamon_FoundSecretDoor_04_05");	//That is important news, I shall inform Pyrokar of it immediately.
	AI_Output(self,other,"DIA_Talamon_FoundSecretDoor_04_06");	//Meanwhile, you must find out what is in this cellar.
	MIS_ScoutLibrary = LOG_RUNNING;
};


instance DIA_Talamon_ScoutSecretLibrary(C_Info)
{
	npc = KDF_507_Talamon;
	nr = 51;
	condition = DIA_Talamon_ScoutSecretLibrary_Condition;
	information = DIA_Talamon_ScoutSecretLibrary_Info;
	permanent = TRUE;
	description = "I've been to the vault.";
};


func int DIA_Talamon_ScoutSecretLibrary_Condition()
{
	if((MIS_ScoutLibrary == LOG_RUNNING) && (HeroWasInLibrary == TRUE))
	{
		return TRUE;
	};
};

func void DIA_Talamon_ScoutSecretLibrary_Info()
{
	AI_Output(other,self,"DIA_Talamon_ScoutSecretLibrary_15_00");	//I've been to the vault.
	AI_Output(self,other,"DIA_Talamon_ScoutSecretLibrary_04_01");	//And what did you find?
	if(Npc_IsDead(SecretLibrarySkeleton))
	{
		AI_Output(other,self,"DIA_Talamon_ScoutSecretLibrary_15_02");	//There was a skeleton warrior down there, guarding a door. I killed him.
		AI_Output(self,other,"DIA_Talamon_ScoutSecretLibrary_04_03");	//Well done.
		AI_Output(self,other,"DIA_Talamon_ScoutSecretLibrary_04_04");	//We shall deal with the vault once we have conquered Evil.
		MIS_ScoutLibrary = LOG_SUCCESS;
		B_GivePlayerXP(XP_ScoutSecretLibrary);
	}
	else
	{
		AI_Output(other,self,"DIA_Talamon_ScoutSecretLibrary_15_05");	//It's teeming with monsters down there.
		AI_Output(self,other,"DIA_Talamon_ScoutSecretLibrary_04_06");	//There must be something, keep looking. And show no mercy to those beasts.
	};
};

