
func void EVT_Ornament_Switch_BigFarm_01_Func()
{
	if(Ornament_Switched_Bigfarm == FALSE)
	{
		Wld_InsertNpc(Stoneguardian_Ornament,"FP_EVENT_SPAWN_STONEGUARDIAN_ORNAMENT_BIGFARM_01");
		Wld_InsertItem(ItMi_OrnamentEffekt_BIGFARM_Addon,"FP_EVENT_STONEGUARDIAN_ORNAMENT_EFFECT_BIGFARM_01");
		Wld_PlayEffect("FX_EarthQuake",hero,hero,0,0,0,FALSE);
		Wld_PlayEffect("spellFX_INCOVATION_WHITE",ItMi_OrnamentEffekt_BIGFARM_Addon,ItMi_OrnamentEffekt_BIGFARM_Addon,0,0,0,FALSE);
		Snd_Play("RAVENS_EARTHQUAKE4");
		Snd_Play("RAVENS_EARTHQUAKE2");
		Snd_Play("THRILLJINGLE_02");
		Wld_PlayEffect("spellFX_LIGHTSTAR_RingRitual",ItMi_OrnamentEffekt_BIGFARM_Addon,ItMi_OrnamentEffekt_BIGFARM_Addon,0,0,0,FALSE);
		Log_CreateTopic(TOPIC_Addon_Ornament,LOG_MISSION);
		Log_SetTopicStatus(TOPIC_Addon_Ornament,LOG_RUNNING);
		B_LogEntry_Instant(TOPIC_Addon_Ornament,"I activated the mechanism of the stone circle near Sekob's farm. There was a big bang, and a stone sentinel tried to kill me.");
		Ornament_Switched_Bigfarm = TRUE;
	};
};

func void EVT_Ornament_Switch_Farm_01_Func()
{
	if(Ornament_Switched_Farm == FALSE)
	{
		Wld_PlayEffect("FX_EarthQuake",hero,hero,0,0,0,FALSE);
		Log_CreateTopic(TOPIC_Addon_Ornament,LOG_MISSION);
		Log_SetTopicStatus(TOPIC_Addon_Ornament,LOG_RUNNING);
		B_LogEntry_Instant(TOPIC_Addon_Ornament,"I activated the mechanism of the stone circle near Lobart's farm. There was a tremor, but nothing else happened.");
		Ornament_Switched_Farm = TRUE;
	};
};

func void EVT_Ornament_Switch_Forest_01_Func()
{
	if(Ornament_Switched_Forest == FALSE)
	{
		Wld_InsertNpc(Stoneguardian_Ornament,"FP_EVENT_SPAWN_STONEGUARDIAN_ORNAMENT_FOREST_01");
		Wld_InsertItem(ItMi_OrnamentEffekt_FOREST_Addon,"FP_EVENT_STONEGUARDIAN_ORNAMENT_EFFECT_FOREST_01");
		Wld_PlayEffect("FX_EarthQuake",hero,hero,0,0,0,FALSE);
		Wld_PlayEffect("spellFX_INCOVATION_WHITE",ItMi_OrnamentEffekt_FOREST_Addon,ItMi_OrnamentEffekt_FOREST_Addon,0,0,0,FALSE);
		Snd_Play("RAVENS_EARTHQUAKE4");
		Snd_Play("RAVENS_EARTHQUAKE2");
		Snd_Play("THRILLJINGLE_02");
		Wld_PlayEffect("spellFX_LIGHTSTAR_RingRitual",ItMi_OrnamentEffekt_FOREST_Addon,ItMi_OrnamentEffekt_FOREST_Addon,0,0,0,FALSE);
		Log_CreateTopic(TOPIC_Addon_Ornament,LOG_MISSION);
		Log_SetTopicStatus(TOPIC_Addon_Ornament,LOG_RUNNING);
		B_LogEntry_Instant(TOPIC_Addon_Ornament,"I activated the mechanism of the stone circle in the northern forest. A large stone sentinel appeared. He was in a rotten mood.");
		Ornament_Switched_Forest = TRUE;
	};
};

