
var int EnterDI_Kapitel6;

func void Enter_DI_FirstTime_Trigger()
{
	if(EnterDI_Kapitel6 == FALSE)
	{
		var C_Npc player;
		player = Hlp_GetNpc(PC_Hero);
		if(player.guild == GIL_PAL)
		{
			CreateInvItems(Archol,ItRu_PalDestroyEvil,1);
		};
		if(!Npc_HasItems(player,ItMi_InnosEye_MIS))
		{
			Wld_InsertItem(ItMi_Flask,"FP_ITEM_SHIP_06");
			if(!Npc_HasItems(player,ItMi_InnosEye_Discharged_MIS))
			{
				Wld_InsertItem(ItSe_XardasNotfallBeutel_MIS,"FP_ITEM_SHIP_12");
				SC_InnosEyeVergessen_DI = TRUE;
				B_LogEntry_Instant(TOPIC_HallenVonIrdorath,"Last night I had a dream. Xardas was talking to me, he asked me to go to the alchemist's bench on the ship to collect something there. This was very strange, but I actually hadn't drunk anything last night.");
			};
			if(!C_SCHasAnyDragonHeart(player))
			{
				CreateInvItems(AntiPaladin_DI,ItAt_RockdragonHeart,1);
			};
		};
		if(PedroGotLostInnosStatue == TRUE)
		{
			CreateInvItems(AntiPaladin_DI,ItMi_LostInnosStatue_Daron,1);
		};
		Log_CreateTopic(TOPIC_MyCrew,LOG_NOTE);
		if(JorgenIsCaptain == TRUE)
		{
			Log_AddEntry(TOPIC_MyCrew,"Jorgen, my captain, will wait here on the ship until I get back.");
		}
		else if(TorlofIsCaptain == TRUE)
		{
			Log_AddEntry(TOPIC_MyCrew,"Torlof, my captain, will remain here on the ship to defend it as long as I am on the island. With him I can improve my dexterity and strength.");
		}
		else if(JackIsCaptain == TRUE)
		{
			Log_AddEntry(TOPIC_MyCrew,"Jack, my captain, will wait here on the ship until I get back. He seems a little bit scared. I hope he'll calm down in time. I need him.");
		};
		if(Lee_IsOnBoard == LOG_SUCCESS)
		{
			Log_AddEntry(TOPIC_MyCrew,"Lee will take command of the ship during my absence. With his help I can improve my abilities with one and two-handed-weapons.");
		};
		if(MiltenNW_IsOnBoard == LOG_SUCCESS)
		{
			if(player.guild == GIL_KDF)
			{
				Log_AddEntry(TOPIC_MyCrew,"Милтен может помочь мне с повышением маны и созданием новых рун.");
			}
			else
			{
				Log_AddEntry(TOPIC_MyCrew,"With Milten I can increase my mana.");
			};
		};
		if(Lester_IsOnBoard == LOG_SUCCESS)
		{
			Log_AddEntry(TOPIC_MyCrew,"I get the impression Lester's state has gotten even worse on the strange island.");
		};
		if(Mario_IsOnBoard == LOG_SUCCESS)
		{
			Log_AddEntry(TOPIC_MyCrew,"Mario is a little bit strange. He just sat in the stern throughout the crossing and hasn't said a word since.");
		};
		if(Wolf_IsOnBoard == LOG_SUCCESS)
		{
			Log_AddEntry(TOPIC_MyCrew,"Wolf can teach me to shoot the crossbow and bow.");
		};
		if(Vatras_IsOnBoard == LOG_SUCCESS)
		{
			if(player.guild == GIL_KDF)
			{
				Log_AddEntry(TOPIC_MyCrew,"Ватрас удалился в каюту магов. Он может лечить меня и знает множество рецептов приготовления зелий. Также с его помощью я смогу повысить свой Круг магии.");
			}
			else
			{
				Log_AddEntry(TOPIC_MyCrew,"Vatras has retired into the Magicians' cabin. He can heal me and teach me a lot about brewing potions.");
			};
		};
		if(Bennet_IsOnBoard == LOG_SUCCESS)
		{
			Log_AddEntry(TOPIC_MyCrew,"Беннет обучит меня кузнечному делу, если я захочу. Также он может помочь мне повысить мою силу.");
		};
		if(Diego_IsOnBoard == LOG_SUCCESS)
		{
			Log_AddEntry(TOPIC_MyCrew,"Diego will help me on if I don't know what to do, and he's got ammunition for me. From him I can learn how to pick locks or to shoot bows or crossbows.");
		};
		if(Gorn_IsOnBoard == LOG_SUCCESS)
		{
			Log_AddEntry(TOPIC_MyCrew,"Горн ни разу не прилег за время нашего путешествия. Он будет присматривать за кораблем. Я думаю, корабль будет в надежных руках. Также Горн может помочь мне научиться лучше владеть двуручным оружием.");
		};
		if(Lares_IsOnBoard == LOG_SUCCESS)
		{
			Log_AddEntry(TOPIC_MyCrew,"Lares has promised to teach me sneaking and one-handed combat. Apart from that he can improve my dexterity.");
		};
		if(Biff_IsOnBoard == LOG_SUCCESS)
		{
			Log_AddEntry(TOPIC_MyCrew,"Biff is so keen on money that it hurts. It will be hard to control him.");
		};
		if(Angar_IsOnBoard == LOG_SUCCESS)
		{
			Log_AddEntry(TOPIC_MyCrew,"Angar appears very restless. I get the impression that it won't be much longer before he goes to battle on his own.");
		};
		if(Girion_IsOnBoard == LOG_SUCCESS)
		{
			Log_AddEntry(TOPIC_MyCrew,"Girion is holding back a lot. His patience is admirable. And he's a fighting instructor. That might benefit me in the end.");
		};
		IntroduceChapter(KapWechsel_6,KapWechsel_6_Text,"chapter6.tga","chapter_01.wav",6000);
		EnterDI_Kapitel6 = TRUE;
	};
};

