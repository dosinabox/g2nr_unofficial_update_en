
func void B_RavensEscapeIntoTempelAVI()
{
	if(RavenIsInTempel == FALSE)
	{
		PlayVideoEx("PORTAL_RAVEN.BIK",TRUE,FALSE);
		Log_CreateTopic(TOPIC_Addon_RavenKDW,LOG_MISSION);
		Log_SetTopicStatus(TOPIC_Addon_RavenKDW,LOG_RUNNING);
		B_LogEntry_Instant(TOPIC_Addon_RavenKDW,"I entered Raven's rooms, only to see him disappear behind a large door. I could not follow him. I assume that the door must lead to the temple of Adanos. I need to report this to Saturas.");
		RavenIsInTempel = TRUE;
	};
};

