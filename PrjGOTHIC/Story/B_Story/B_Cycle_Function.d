
func void B_Cycle_Function()
{
	if(CurrentLevel == NEWWORLD_ZEN)
	{
		if(MIS_PickedUpUndeadSword == FALSE)
		{
			if(Npc_HasItems(hero,ItMw_Drachenschneide))
			{
				if(C_WorldIsFixed())
				{
					if(Npc_GetDistToWP(hero,"NW_TROLLAREA_TROLLROCKCAVE_06") <= 1000)
					{
						Wld_SendTrigger("EVT_TROLL_GRAVE_TRIGGERLIST_01");
					};
				};
				MIS_PickedUpUndeadSword = TRUE;
			};
		};
		if(MIS_PickedUpInnosEye == FALSE)
		{
			if(MIS_OLDWORLD == LOG_SUCCESS)
			{
				if(Npc_HasItems(hero,ItMi_InnosEye_Broken_MIS))
				{
					if(Pedro_Traitor == TRUE)
					{
						B_LogEntries_Instant(TOPIC_INNOSEYE,"Those sinister guys are getting on my nerves. They destroyed the Eye of Innos. I've no idea how I'm supposed to fix it.");
						B_LogNextEntry_Instant(TOPIC_TraitorPedro,"I found the Eye of Innos. But there hasn't been a trace of Pedro anywhere so far. Those black magicians are in cahoots with him.");
					}
					else
					{
						B_LogEntry_Instant(TOPIC_INNOSEYE,"Those sinister guys are getting on my nerves. They destroyed the Eye of Innos. I've no idea how I'm supposed to fix it.");
					};
					B_GivePlayerXP(XP_SCKnowsInnosEyeIsBroken);
					MIS_SCKnowsInnosEyeIsBroken = TRUE;
					MIS_PickedUpInnosEye = TRUE;
				};
			};
		};
		if((MIS_PickedUpUndeadSword == FALSE) || (MIS_PickedUpInnosEye == FALSE))
		{
			Wld_SendTrigger("CYCLE_TRIGGER");
		};
	}
	else if(CurrentLevel == ADDONWORLD_ZEN)
	{
		if(BloodwynIsHeadless == FALSE)
		{
			if(Npc_HasItems(hero,ItMi_Addon_Bloodwyn_Kopf))
			{
				if(Hlp_IsValidNpc(Bloodwyn))
				{
					if(Npc_IsDead(Bloodwyn) && (Npc_GetDistToNpc(hero,Bloodwyn) <= 1000))
					{
						Snd_Play("CS_IAM_ME_FL_A3");
						Mdl_SetVisualBody(Bloodwyn,"hum_body_Bloodwyn_Headless",1,0,"Hum_Headless",0,DEFAULT,NO_ARMOR);
						AI_UnequipArmor(Bloodwyn);
					};
				};
				BloodwynIsHeadless = TRUE;
			}
			else
			{
				Wld_SendTrigger("CYCLE_TRIGGER");
			};
		};
	};
};

