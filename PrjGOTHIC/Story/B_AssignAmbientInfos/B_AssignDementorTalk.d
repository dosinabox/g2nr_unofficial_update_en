
instance DIA_AmbientDementor_EXIT(C_Info)
{
	nr = 999;
	condition = DIA_AmbientDementor_EXIT_Condition;
	information = DIA_AmbientDementor_EXIT_Info;
	permanent = TRUE;
	description = Dialog_Ende;
};


func int DIA_AmbientDementor_EXIT_Condition()
{
	return TRUE;
};

func void DIA_AmbientDementor_EXIT_Info()
{
	Wld_StopEffect("DEMENTOR_FX");
	AI_StopProcessInfos(self);
	B_SCIsObsessed(self);
	Npc_SetRefuseTalk(self,5);
	Snd_Play("MFX_FEAR_CAST");
	if(self.aivar[AIV_SubGuild] == GIL_SUB_VinoRitual)
	{
		if(!Npc_IsDead(DMT_Vino1))
		{
			DMT_Vino1.aivar[AIV_EnemyOverride] = FALSE;
		};
		if(!Npc_IsDead(DMT_Vino2))
		{
			DMT_Vino2.aivar[AIV_EnemyOverride] = FALSE;
		};
		if(!Npc_IsDead(DMT_Vino3))
		{
			DMT_Vino3.aivar[AIV_EnemyOverride] = FALSE;
		};
		if(!Npc_IsDead(DMT_Vino4))
		{
			DMT_Vino4.aivar[AIV_EnemyOverride] = FALSE;
		};
		if(!Npc_IsDead(Vino))
		{
			Npc_SetTarget(Vino,other);
			AI_StartState(Vino,ZS_Flee,0,"");
		};
	}
	else
	{
		B_Attack(self,other,AR_SuddenEnemyInferno,1);
	};
};


instance DIA_AmbientDementor(C_Info)
{
	nr = 1;
	condition = DIA_AmbientDementor_Condition;
	information = DIA_AmbientDementor_Info;
	important = TRUE;
	permanent = TRUE;
};


func int DIA_AmbientDementor_Condition()
{
	if(!Npc_RefuseTalk(self))
	{
		return TRUE;
	};
};

func void DIA_AmbientDementor_Info()
{
	var int randy;
	Wld_PlayEffect("DEMENTOR_FX",hero,hero,0,0,0,FALSE);
	Wld_PlayEffect("spellFX_Fear",self,self,0,0,0,FALSE);
	AI_PlayAni(self,"T_PRACTICEMAGIC5");
	if((self.aivar[AIV_SubGuild] == GIL_SUB_VinoRitual) && !Npc_IsDead(Vino))
	{
		AI_Output(self,other,"DIA_VinoDementor_19_00");	//Have you come to disrupt our ritual? His soul belongs to us. You cannot save him now, magician.
		if(!Npc_IsDead(DMT_Vino4))
		{
			DMT_Vino4.start_aistate = ZS_Stand_Dementor;
		};
		B_StartOtherRoutine(Vino,"RUNFROMRITUAL");
		AI_EquipBestMeleeWeapon(Vino);
	}
	else if(CurrentLevel == DRAGONISLAND_ZEN)
	{
		if(C_IsNpc(self,DragonIsle_Keymaster))
		{
			AI_Output(self,other,"DIA_AmbientDementor_19_01");	//(laughs) You came in order to challenge me and my work? You are doomed to fail.
			AI_Output(self,other,"DIA_AmbientDementor_19_02");	//No one has ever succeeded in getting past my crypt. Turn back, for you too shall never reach the sacred Halls of Irdorath.
		}
		else
		{
			randy = Hlp_Random(4);
			if(randy == 0)
			{
				AI_Output(self,other,"DIA_AmbientDementor_19_03");	//You have already come much too far, lowly worm. You shall never reach our inner sanctuary.
			}
			else if(randy == 1)
			{
				AI_Output(self,other,"DIA_AmbientDementor_19_04");	//Stay where you are. Not another step!
			}
			else if(randy == 2)
			{
				AI_Output(self,other,"DIA_AmbientDementor_19_05");	//You have come this far, but you cannot get past me.
			}
			else
			{
				AI_Output(self,other,"DIA_AmbientDementor_19_06");	//You came to challenge the Master, but you must get past me first.
			};
		};
	}
	else if(hero.guild == GIL_KDF)
	{
		randy = Hlp_Random(4);
		if(randy == 0)
		{
			AI_Output(self,other,"DIA_AmbientDementor_19_07");	//Weak little mageling, you will never be able to match the power of the Master.
		}
		else if(randy == 1)
		{
			AI_Output(self,other,"DIA_AmbientDementor_19_08");	//You chose the path of magic to conquer us. A clever move. But even that will do you no good.
		}
		else if(randy == 2)
		{
			AI_Output(self,other,"DIA_AmbientDementor_19_09");	//Even as a magician you cannot stop us.
		}
		else
		{
			AI_Output(self,other,"DIA_AmbientDementor_19_10");	//My Master shall destroy you. Your pathetic parlor magic cannot save you.
		};
	}
	else
	{
		randy = Hlp_Random(4);
		if(randy == 0)
		{
			AI_Output(self,other,"DIA_AmbientDementor_19_11");	//Surrender while you still can. There is no escape for you.
		}
		else if(randy == 1)
		{
			AI_Output(self,other,"DIA_AmbientDementor_19_12");	//Now you shall feel the power of the Master. You cannot elude it.
		}
		else if(randy == 2)
		{
			AI_Output(self,other,"DIA_AmbientDementor_19_13");	//The Master wants your head. No one can save you now.
		}
		else
		{
			AI_Output(self,other,"DIA_AmbientDementor_19_14");	//We have caught you in our trap, and now we shall destroy you.
		};
	};
	if(DementorsDialogeAutoEndDisabled == FALSE)
	{
		AI_StartState(self,DIA_AmbientDementor_EXIT_Info,1,"");
	};
};

func void B_AssignDementorTalk(var C_Npc slf)
{
	if((slf.guild == GIL_DMT) && (slf.npcType == NPCTYPE_AMBIENT))
	{
		DIA_AmbientDementor_EXIT.npc = Hlp_GetInstanceID(slf);
		DIA_AmbientDementor.npc = Hlp_GetInstanceID(slf);
	};
};

