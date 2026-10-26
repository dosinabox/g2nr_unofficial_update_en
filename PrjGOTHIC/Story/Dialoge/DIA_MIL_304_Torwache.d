
instance DIA_MIL_304_Torwache_EXIT(C_Info)
{
	npc = MIL_304_Torwache;
	nr = 999;
	condition = DIA_Common_EXIT_Condition;
	information = DIA_Common_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


instance DIA_MIL_304_Torwache_WASMACHSTDU(C_Info)
{
	npc = MIL_304_Torwache;
	nr = 3;
	condition = DIA_MIL_304_Torwache_WASMACHSTDU_Condition;
	information = DIA_MIL_304_Torwache_WASMACHSTDU_Info;
	permanent = TRUE;
	description = "How's it going?";
};


func int DIA_MIL_304_Torwache_WASMACHSTDU_Condition()
{
	return TRUE;
};

func void DIA_MIL_304_Torwache_WASMACHSTDU_Info()
{
	AI_Output(other,self,"DIA_MIL_304_Torwache_WASMACHSTDU_15_00");	//So how are things?
	if((other.guild == GIL_PAL) || (other.guild == GIL_KDF))
	{
		AI_Output(self,other,"DIA_MIL_304_Torwache_WASMACHSTDU_08_01");	//I can't complain. I do my duty as Innos expects of me.
	}
	else
	{
		AI_Output(self,other,"DIA_MIL_304_Torwache_WASMACHSTDU_08_02");	//Hey, don't try pulling that 'so how are things' number here. Just get out of my sight, okay?
	};
	AI_StopProcessInfos(self);
};

