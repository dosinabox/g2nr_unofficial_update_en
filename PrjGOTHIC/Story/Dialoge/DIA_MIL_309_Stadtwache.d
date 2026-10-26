
instance DIA_MIL_309_Stadtwache_EXIT(C_Info)
{
	npc = MIL_309_Stadtwache;
	nr = 999;
	condition = DIA_Common_EXIT_Condition;
	information = DIA_Common_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


instance DIA_MIL_309_Stadtwache_Hallo(C_Info)
{
	npc = MIL_309_Stadtwache;
	nr = 2;
	condition = DIA_MIL_309_Stadtwache_Hallo_Condition;
	information = DIA_MIL_309_Stadtwache_Hallo_Info;
	permanent = TRUE;
	description = "What's the matter?";
};


func int DIA_MIL_309_Stadtwache_Hallo_Condition()
{
	return TRUE;
};

func void DIA_MIL_309_Stadtwache_Hallo_Info()
{
	AI_Output(other,self,"DIA_MIL_309_Stadtwache_Hallo_15_00");	//What's up?
	if((other.guild == GIL_MIL) || (other.guild == GIL_PAL) || (other.guild == GIL_KDF))
	{
		AI_Output(self,other,"DIA_MIL_309_Stadtwache_Hallo_06_01");	//All is quiet. We shall keep our eyes peeled.
	}
	else if(B_GetGreatestPetzCrime(self) >= CRIME_ATTACK)
	{
		AI_Output(self,other,"DIA_MIL_309_Stadtwache_Hallo_06_05");	//Crawl back under your rock, you lowlife!
	}
	else if(Stadtwache_310.aivar[AIV_PASSGATE] == FALSE)
	{
		AI_Output(self,other,"DIA_MIL_309_Stadtwache_Hallo_06_02");	//Now listen. We can't let you into the city.
		AI_Output(self,other,"DIA_MIL_309_Stadtwache_Hallo_06_03");	//But I'll give you a tip, it's completely free of charge.
		AI_Output(self,other,"DIA_MIL_309_Stadtwache_Hallo_06_04");	//Stay well away from the forest in front of us - it's haunted by ferocious monsters.
	}
	else
	{
		if(MIL_309_News == FALSE)
		{
			AI_Output(self,other,"DIA_MIL_309_Stadtwache_Hallo_06_06");	//Listen - you now have access to the city. But that doesn't mean that you can do whatever you want around here.
			AI_Output(self,other,"DIA_MIL_309_Stadtwache_Hallo_06_07");	//If you don't stick to the rules, you'll lose all your rights here!
			MIL_309_News = TRUE;
		}
		else
		{
			AI_Output(self,other,"DIA_MIL_309_Stadtwache_Hallo_06_08");	//Move on - go ahead!
		};
	};
	AI_StopProcessInfos(self);
};

