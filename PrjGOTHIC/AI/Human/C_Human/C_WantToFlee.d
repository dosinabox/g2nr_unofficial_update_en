
func int C_WantToFlee(var C_Npc slf)
{
	if(NpcWantToFlee == TRUE)
	{
		if(C_NpcIsHuman(slf))
		{
			if((slf.guild != GIL_DMT) && (C_NpcIsAmbient(slf) || (slf.fight_tactic == FAI_HUMAN_COWARD)))
			{
				if((slf.fight_tactic == FAI_HUMAN_COWARD) && (slf.attribute[ATR_HITPOINTS] < (slf.attribute[ATR_HITPOINTS_MAX] / 2)))
				{
					return TRUE;
				};
				if((slf.fight_tactic == FAI_HUMAN_NORMAL) && (slf.attribute[ATR_HITPOINTS] < (slf.attribute[ATR_HITPOINTS_MAX] / 4)))
				{
					return TRUE;
				};
				if((slf.aivar[AIV_MagicUser] == MAGIC_ALWAYS) && (slf.attribute[ATR_MANA] < (slf.attribute[ATR_MANA_MAX] / 5)))
				{
					return TRUE;
				};
				if(Npc_IsInFightMode(slf,FMODE_FAR) && (slf.attribute[ATR_HITPOINTS] < (slf.attribute[ATR_HITPOINTS_MAX] / 3)))
				{
					return TRUE;
				};
			};
		}
		else
		{
			if(slf.guild == GIL_SHEEP)
			{
				return TRUE;
			};
			if(slf.attribute[ATR_HITPOINTS] < (slf.attribute[ATR_HITPOINTS_MAX] / 2))
			{
				if((slf.fight_tactic == FAI_SCAVENGER) && (slf.aivar[AIV_MM_REAL_ID] != ID_ORCBITER))
				{
					return TRUE;
				};
				if(slf.fight_tactic == FAI_GIANT_RAT)
				{
					return TRUE;
				};
				if(slf.fight_tactic == FAI_MOLERAT)
				{
					return TRUE;
				};
			};
			if(slf.attribute[ATR_HITPOINTS] < slf.attribute[ATR_HITPOINTS_MAX])
			{
				if(slf.fight_tactic == FAI_MONSTER_COWARD)
				{
					return TRUE;
				};
			};
		};
	}
	else
	{
		if(slf.guild == GIL_SHEEP)
		{
			return TRUE;
		};
	};
	return FALSE;
};

