
instance DIA_Addon_BanditGuard_EXIT(C_Info)
{
	npc = BDT_1064_Bandit_L;
	nr = 999;
	condition = DIA_BanditGuard_EXIT_Condition;
	information = DIA_BanditGuard_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


func int DIA_BanditGuard_EXIT_Condition()
{
	return TRUE;
};

func void DIA_BanditGuard_EXIT_Info()
{
	AI_StopProcessInfos(self);
};


const string BDT_1064_Checkpoint = "NW_CASTLEMINE_TOWER_05";

instance DIA_BDT_1064_BanditGuard_FirstWarn(C_Info)
{
	npc = BDT_1064_Bandit_L;
	nr = 1;
	condition = DIA_BDT_1064_BanditGuard_FirstWarn_Condition;
	information = DIA_BDT_1064_BanditGuard_FirstWarn_Info;
	permanent = TRUE;
	important = TRUE;
};


func int DIA_BDT_1064_BanditGuard_FirstWarn_Condition()
{
	if(Npc_GetDistToWP(other,BDT_1064_Checkpoint) <= 800)
	{
		Npc_SetRefuseTalk(self,5);
		return FALSE;
	};
	if(B_Greg_ComesToDexter_OneTime == TRUE)
	{
		return FALSE;
	};
	if(C_NpcHasGuardStatus(self,BDT_1064_Checkpoint,GP_NONE) && !Npc_RefuseTalk(self))
	{
		return TRUE;
	};
};

func void DIA_BDT_1064_BanditGuard_FirstWarn_Info()
{
	AI_Output(self,other,"DIA_Addon_Dexwache_Add_04_00");	//There is only one way for you to get into our camp alive, and that's over the bridge.
	other.aivar[AIV_LastDistToWP] = Npc_GetDistToWP(other,BDT_1064_Checkpoint);
	self.aivar[AIV_Guardpassage_Status] = GP_FirstWarnGiven;
	AI_StopProcessInfos(self);
};


instance DIA_BDT_1064_BanditGuard_SecondWarn(C_Info)
{
	npc = BDT_1064_Bandit_L;
	nr = 2;
	condition = DIA_BDT_1064_BanditGuard_SecondWarn_Condition;
	information = DIA_BDT_1064_BanditGuard_SecondWarn_Info;
	permanent = TRUE;
	important = TRUE;
};


func int DIA_BDT_1064_BanditGuard_SecondWarn_Condition()
{
	if(B_Greg_ComesToDexter_OneTime == TRUE)
	{
		return FALSE;
	};
	if(C_NpcHasGuardStatus(self,BDT_1064_Checkpoint,GP_FirstWarnGiven))
	{
		return TRUE;
	};
};

func void DIA_BDT_1064_BanditGuard_SecondWarn_Info()
{
	AI_Output(self,other,"DIA_Addon_Dexwache_Add_04_01");	//Do you need it pounded into you? Take ONE step further and I'll throw you down the cliff!
	other.aivar[AIV_LastDistToWP] = Npc_GetDistToWP(other,BDT_1064_Checkpoint);
	self.aivar[AIV_Guardpassage_Status] = GP_SecondWarnGiven;
	AI_StopProcessInfos(self);
};


instance DIA_BDT_1064_BanditGuard_Attack(C_Info)
{
	npc = BDT_1064_Bandit_L;
	nr = 3;
	condition = DIA_BDT_1064_BanditGuard_Attack_Condition;
	information = DIA_BDT_1064_BanditGuard_Attack_Info;
	permanent = TRUE;
	important = TRUE;
};


func int DIA_BDT_1064_BanditGuard_Attack_Condition()
{
	if(B_Greg_ComesToDexter_OneTime == TRUE)
	{
		return FALSE;
	};
	if(C_NpcHasGuardStatus(self,BDT_1064_Checkpoint,GP_SecondWarnGiven))
	{
		return TRUE;
	};
};

func void DIA_BDT_1064_BanditGuard_Attack_Info()
{
	other.aivar[AIV_LastDistToWP] = 0;
	self.aivar[AIV_Guardpassage_Status] = GP_NONE;
	AI_Output(self,other,"DIA_Addon_Dexwache_Add_04_02");	//If that's the way you want it...
	AI_StopProcessInfos(self);
	B_Attack(self,other,AR_GuardStopsIntruder,1);
};


instance DIA_Addon_BanditGuard_PERM(C_Info)
{
	npc = BDT_1064_Bandit_L;
	nr = 99;
	condition = DIA_BanditGuard_PERM_Condition;
	information = DIA_BanditGuard_PERM_Info;
	permanent = TRUE;
	important = TRUE;
};


func int DIA_BanditGuard_PERM_Condition()
{
	if(B_Greg_ComesToDexter_OneTime == TRUE)
	{
		return FALSE;
	}
	else if(Npc_IsInState(self,ZS_Talk) && (self.aivar[AIV_TalkedToPlayer] == TRUE))
	{
		return TRUE;
	};
};

func void DIA_BanditGuard_PERM_Info()
{
	AI_Output(self,other,"DIA_Addon_Dexwache_Add_04_03");	//Don't babble at me!
	AI_StopProcessInfos(self);
};

