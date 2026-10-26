
func void Use_Bookstand_01_S1()
{
	if(C_NpcIsHero(self))
	{
		nDocID = Doc_Create();
		Doc_SetPages(nDocID,2);
		Doc_SetPage(nDocID,0,"Book_Mage_L.tga",0);
		Doc_SetPage(nDocID,1,"Book_Mage_R.tga",0);
		Doc_SetFont(nDocID,-1,FONT_Book);
		Doc_SetMargins(nDocID,0,275,20,30,20,1);
		Doc_PrintLine(nDocID,0,"The Test of Fire");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLines(nDocID,0,"Though a novice may feel ready to submit to the Test of Magic, he may not necessarily be chosen. If, however, he has given his decision ample consideration and if he insists, he is accorded the right to demand the Test and no magician may deny it to him. But not only must he pass the Test of Magic, he must also find enlightenment through the fire. If he insists before the High Council, he shall be submitted to the TEST OF FIRE.");
		Doc_SetMargins(nDocID,-1,30,20,275,20,1);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,"Это Испытание должно позволять дать оценку мудрости, силе и ловкости послушника. Следовательно, он должен пройти три испытания, каждое из которых дается ему одним из магов Высшего Совета, прежде чем ему будет позволено принять Клятву Огня и присоединиться к Соглашению Огня.");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,"Such is the will of Innos and so it shall be done.");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,"The High Council");
		Doc_Show(nDocID);
		if((self.guild == GIL_NOV) && (Knows_Fire_Contest == FALSE))
		{
			Knows_Fire_Contest = TRUE;
			Log_CreateTopic(TOPIC_FireContest,LOG_MISSION);
			Log_SetTopicStatus(TOPIC_FireContest,LOG_RUNNING);
			B_LogEntry_Instant(TOPIC_FireContest,"As a novice, I have a right to demand the Test of Fire. This entails each of the three magicians from the High Council setting me a test. If I pass these trials, I will be accepted into the Circle of Fire.");
		};
	};
};


var int FinalDragonEquipment_Once;

func void Use_FINALDRAGONEQUIPMENT_S1()
{
	if(C_NpcIsHero(self))
	{
		nDocID = Doc_Create();
		Doc_SetPages(nDocID,2);
		Doc_SetPage(nDocID,0,"Book_Mage_L.tga",0);
		Doc_SetPage(nDocID,1,"Book_Mage_R.tga",0);
		Doc_SetFont(nDocID,-1,FONT_Book);
		Doc_SetMargins(nDocID,0,275,20,30,20,1);
		Doc_PrintLines(nDocID,0,"... Я надеюсь, что этот купол защитит руду от коварства Белиара. Король настолько наивен, что верит, что мы строим этот купол для предотвращения побегов. Что ж, пока эта уловка позволяет нам следовать нашей высшей цели, пусть так и будет. Мне остается только надеяться, что у нас остается достаточно времени, чтобы подготовиться к битве. Как только купол вокруг Долины Рудников будет воздвигнут, я соберу все имеющиеся в моем распоряжении силы, чтобы принять участие в грядущей битве.");
		if(self.guild == GIL_KDF)
		{
			Doc_SetMargins(nDocID,-1,30,20,275,20,1);
			Doc_PrintLines(nDocID,1,"... Я следовал инструкциям и просто окропил святой водой чистый рунный камень, лежащий на рунном столе. Рунный камень был уничтожен. Я подозреваю, что это заклинание подвластно только Избранному.");
			Doc_PrintLines(nDocID,1,"Я оставил священную ауру Инноса под защитой монастыря. Настоятель позаботится о ней до тех пор, пока не объявится Избранный.");
			Doc_PrintLines(nDocID,1,"Слезы Инноса, вероятно, будут играть важную роль в грядущей битве. Но слишком опасно оставлять их у всех на виду. Я лучше спрячу их здесь.");
			Doc_Show(nDocID);
			PlayerGetsAmulettOfDeath = TRUE;
			if(FinalDragonEquipment_Once == FALSE)
			{
				PLAYER_TALENT_RUNES[SPL_MasterOfDisaster] = TRUE;
				PrintScreen(PRINT_LearnRunes,-1,-1,FONT_Screen,4);
				Log_CreateTopic(TOPIC_TalentRunes,LOG_NOTE);
				B_LogEntry_Instant(TOPIC_TalentRunes,"Ингредиенты для руны 'Святой удар': 1 святая вода. Свиток не нужен.");
			};
		}
		else if(self.guild == GIL_PAL)
		{
			Doc_SetMargins(nDocID,-1,30,20,275,20,1);
			Doc_PrintLines(nDocID,1,"You have to create a teleportation rune to reach the secret place. For that you need a blank runestone and a small bottle of holy water. You can use the rune to teleport into the room.");
			Doc_PrintLines(nDocID,1,"Теперь я уверен, что это Слезы Инноса - то, что древние паладины использовали в давно забытом ритуале 'Освящение Меча'. Это значит, что при помощи обнаруженного мною флакона можно придать дополнительную силу освящаемому оружию.");
			Doc_Show(nDocID);
			PAL_KnowsAbout_FINAL_BLESSING = TRUE;
			if(FinalDragonEquipment_Once == FALSE)
			{
				PLAYER_TALENT_RUNES[SPL_PalTeleportSecret] = TRUE;
				PrintScreen(PRINT_LearnPalTeleportSecret,-1,-1,FONT_Screen,4);
				Log_CreateTopic(TOPIC_TalentRunes,LOG_NOTE);
				B_LogEntry_Instant(TOPIC_TalentRunes,"To create a rune I need certain ingredients for each one. Using those ingredients and a blank runestone I can create the desired rune at a rune table.");
				Log_AddEntry(TOPIC_TalentRunes,"Ингредиенты для руны 'Секретный телепорт': 1 святая вода.");
			};
		}
		else
		{
			Doc_SetMargins(nDocID,-1,30,20,275,20,1);
			Doc_PrintLines(nDocID,1,"From: Weapons of the dragon lord.");
			Doc_PrintLines(nDocID,1,"To make an armor of dragon scales as hard as possible, the scales may be coated with the ore mined in the valley on the isle of Karynis.");
			Doc_PrintLine(nDocID,1,"");
			Doc_PrintLines(nDocID,1,"Чтобы изготовить меч, достойный повелителя драконов, этот меч должен быть закален в драконьей крови. 5 мензурок крови могут придать стали непревзойденную остроту и прочность.");
			Doc_PrintLine(nDocID,1,"");
			Doc_PrintLines(nDocID,1,"Note: 'Karynis' probably refers to what is now known as Khorinis.");
			Doc_Show(nDocID);
			PlayerGetsFinalDJGArmor = TRUE;
			if(FinalDragonEquipment_Once == FALSE)
			{
				if(Npc_GetTalentSkill(self,NPC_TALENT_SMITH) == 0)
				{
					Npc_SetTalentSkill(self,NPC_TALENT_SMITH,1);
					Log_CreateTopic(TOPIC_TalentSmith,LOG_NOTE);
					B_LogEntry_Instant(TOPIC_TalentSmith,PRINT_LearnSmithLog);
				};
				PLAYER_TALENT_SMITH[WEAPON_1H_Special_04] = TRUE;
				PLAYER_TALENT_SMITH[WEAPON_2H_Special_04] = TRUE;
				PrintScreen(PRINT_LearnSmith,-1,-1,FONT_Screen,4);
				B_LogEntry_Instant(TOPIC_TalentSmith,"Если я добавлю 4 куска руды и 5 пробирок драконьей крови, то смогу выковать рудный клинок 'УБИЙЦА ДРАКОНОВ'.");
				Log_AddEntry(TOPIC_TalentSmith,"Если я добавлю 5 кусков руды и 5 пробирок драконьей крови, то смогу выковать большой рудный клинок 'УБИЙЦА ДРАКОНОВ'.");
			};
		};
		if(FinalDragonEquipment_Once == FALSE)
		{
			B_GivePlayerXP(XP_FinalDragonEquipment);
			FinalDragonEquipment_Once = TRUE;
		};
	};
};

