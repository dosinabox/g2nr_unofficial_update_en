
const int STRDEX_PotionOfDeath = 5;
const int AM_AmulettOfDeathProt = 30;

instance ItWr_XardasLetterToOpenBook_MIS(C_Item)
{
	name = "Xardas' Letter";
	mainflag = ITEM_KAT_DOCS;
	flags = ITEM_MISSION;
	value = 0;
	visual = "ItWr_Scroll_01.3DS";
	material = MAT_LEATHER;
	on_state[0] = Use_XardasLetterToOpenBook;
	scemeName = "MAP";
	description = name;
	inv_rotz = 180;
	inv_rotx = 90;
	inv_roty = 180;
};


func void Use_XardasLetterToOpenBook()
{
	nDocID = Doc_Create();
	Doc_SetPages(nDocID,1);
	Doc_SetPage(nDocID,0,"letters.TGA",0);
	Doc_SetFont(nDocID,-1,FONT_Book);
	Doc_SetMargins(nDocID,-1,50,50,50,50,1);
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"I suspected one of the dragons in the Valley of Mines was the source of Evil.");
	Doc_PrintLines(nDocID,0,"I was wrong.");
	Doc_PrintLines(nDocID,0,"Если все прошло так, как я предполагаю, ты сейчас должен искать Чертоги Ирдората.");
	Doc_PrintLines(nDocID,0,"В книге, что ты отдал Пирокару, содержатся все необходимые тебе подсказки.");
	Doc_PrintLines(nDocID,0,"Я должен был догадаться, почему Ищущие так хотели заполучить ее.");
	Doc_PrintLines(nDocID,0,"You must get it back!");
	Doc_PrintLines(nDocID,0,"Эту книгу открывают слова 'ХАРАК БЕНДАРО'. Никому не говори об этом!");
	Doc_PrintLines(nDocID,0,"I will attend to more important things now.");
	Doc_PrintLines(nDocID,0,"I can't help you with your last task. Only you can defeat the source of Evil.");
	Doc_PrintLines(nDocID,0,"We shall meet again!");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"                             Xardas");
	Doc_Show(nDocID);
	if(MIS_Xardas_SCCanOpenIrdorathBook == FALSE)
	{
		B_LogEntry_Instant(TOPIC_BuchHallenVonIrdorath,"In his letter, Xardas informed me what words to speak to open the book THE HALLS OF IRDORATH.");
		MIS_Xardas_SCCanOpenIrdorathBook = TRUE;
	};
};


instance ItKe_MonastarySecretLibrary_MIS(C_Item)
{
	name = NAME_Key;
	mainflag = ITEM_KAT_KEYS;
	flags = ITEM_MISSION;
	value = 0;
	visual = "ItKe_Key_04.3ds";
	material = MAT_METAL;
	description = name;
	text[0] = "From the book 'The Halls of Irdorath'.";
	inv_rotz = -45;
	inv_rotx = -25;
	inv_roty = 0;
	inv_zbias = 190;
};

instance ItWr_HallsOfIrdorath_MIS(C_Item)
{
	name = "The Halls of Irdorath";
	mainflag = ITEM_KAT_DOCS;
	flags = ITEM_MISSION;
	value = 0;
	visual = "ItWr_Book_03_03.3ds";
	material = MAT_LEATHER;
	scemeName = "MAPSEALED";
	description = name;
	on_state[0] = Use_HallsOfIrdorath;
};


func void Use_HallsOfIrdorath()
{
	if(MIS_Xardas_SCCanOpenIrdorathBook == TRUE)
	{
		B_Say(self,self,"$SCOPENSIRDORATHBOOK");
		Wld_PlayEffect("spellFX_LIGHTSTAR_WHITE",self,self,0,0,0,FALSE);
		Snd_Play("SFX_HEALOBSESSION");
		CreateInvItems(self,ItWr_HallsOfIrdorath_Open_MIS,1);
		CreateInvItems(self,ItKe_MonastarySecretLibrary_MIS,1);
		CreateInvItems(self,ItWr_UseLampIdiot_MIS,1);
		Print(PRINT_IrdorathBookHiddenKey);
		ItWr_HallsOfIrdorathIsOpen = TRUE;
		B_LogEntry_Instant(TOPIC_BuchHallenVonIrdorath,"I was able to open Xardas' book. It contained a secret message and a strange key. Who knows what else I might find in the monastery's cellar.");
		B_GivePlayerXP(XP_HallsOfIrdorathIsOpen);
	}
	else
	{
		CreateInvItems(self,ItWr_HallsOfIrdorath_MIS,1);
		Print(PRINT_IrdorathBookDoesntOpen);
		Wld_PlayEffect("spellFX_Fear",self,self,0,0,0,FALSE);
		Snd_Play("MFX_FEAR_CAST");
	};
};


instance ItWr_HallsOfIrdorath_Open_MIS(C_Item)
{
	name = "The Halls of Irdorath";
	mainflag = ITEM_KAT_DOCS;
	flags = ITEM_MISSION;
	value = 0;
	visual = "ItWr_Book_03_03.3ds";
	material = MAT_LEATHER;
	scemeName = "MAP";
	description = name;
	on_state[0] = Use_HallsOfIrdorath_Open;
};


func void Use_HallsOfIrdorath_Open()
{
	nDocID = Doc_Create();
	Doc_SetPages(nDocID,2);
	Doc_SetPage(nDocID,0,"Book_Mage_L.tga",0);
	Doc_SetPage(nDocID,1,"Book_Mage_R.tga",0);
	Doc_SetMargins(nDocID,0,275,20,30,20,1);
	Doc_SetFont(nDocID,0,FONT_Book);
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"... and so I concealed the entrance to the library behind a secret door, to protect my records of Beliar's temples.");
	Doc_PrintLines(nDocID,0,"Если бы мои братья узнали об этих записях, эти идиоты, вероятно, уничтожили бы их.");
	Doc_SetMargins(nDocID,-1,30,20,275,20,1);
	Doc_SetFont(nDocID,1,FONT_Book);
	Doc_PrintLine(nDocID,1,"");
	Doc_PrintLine(nDocID,1,"");
	Doc_PrintLines(nDocID,1,"А теперь они знают только то, что эти храмы когда-то существовали.");
	Doc_PrintLine(nDocID,1,"");
	Doc_PrintLines(nDocID,1,"На всякий случай, я вызвал нескольких слуг охранять эту библиотеку.");
	Doc_PrintLine(nDocID,1,"");
	Doc_PrintLine(nDocID,1,"");
	Doc_PrintLines(nDocID,1,"The key opens the last door.");
	Doc_Show(nDocID);
	if(ItWr_SCReadsHallsOfIrdorath == FALSE)
	{
		B_LogEntry_Instant(TOPIC_BuchHallenVonIrdorath,"I have read Xardas' book. It mentions a secret library. It must be somewhere here in the cellar of the monastery.");
		ItWr_SCReadsHallsOfIrdorath = TRUE;
	};
};


instance ItWr_XardasSeamapBook_MIS(C_Item)
{
	name = "Dusty Book";
	mainflag = ITEM_KAT_DOCS;
	flags = ITEM_MISSION;
	value = 0;
	visual = "ItWr_XardasSeamapBook_MIS.3ds";
	material = MAT_LEATHER;
	scemeName = "MAP";
	description = name;
	inv_rotz = 180;
	inv_rotx = 90;
	inv_roty = 180;
	on_state[0] = Use_XardasSeamapBook_MIS;
};


func void Use_XardasSeamapBook_MIS()
{
	nDocID = Doc_Create();
	Doc_SetPages(nDocID,2);
	Doc_SetPage(nDocID,0,"Book_Wood_L.tga",0);
	Doc_SetPage(nDocID,1,"Book_Wood_R.tga",0);
	Doc_SetMargins(nDocID,0,275,20,30,20,1);
	Doc_SetFont(nDocID,0,FONT_Book);
	Doc_PrintLines(nDocID,0,"... Теперь я почти уверен, что здание, о котором идет речь - Чертоги Ирдората. Они находятся на острове, недалеко от гавани Хориниса. Интерес Белиара к этим шахтам вполне очевиден ...");
	Doc_PrintLine(nDocID,0,"");
	if(self.guild == GIL_PAL)
	{
		Doc_PrintLines(nDocID,0,"... The stronger they are, the more valuable they seem to be to him as undead servants. These converted paladins are very hard for any warrior to defeat. One of them has fallen into my hands. I only hope the others won't notice his presence down here ...");
		Doc_SetMargins(nDocID,-1,30,20,275,20,1);
		Doc_SetFont(nDocID,1,FONT_Book);
		Doc_PrintLines(nDocID,1,"...the converted paladin no longer seems to react to any stimuli. I have stored his armor and the rest of his belongings in the back room. The door can only be opened from inside. I have built a teleport rune to get into the room. I have placed the instructions for it in the almanac so that the One can find them...");
	}
	else if(self.guild == GIL_KDF)
	{
		Doc_PrintLines(nDocID,0,"... В значении этих знамений невозможно ошибиться! Когда Избранный придет, ему понадобится вся помощь, которую мы сможем дать. Белиар уже очень силен. Мне удалось раздобыть несколько ценных артефактов, которые я схороню здесь, на всякий случай.");
		Doc_SetMargins(nDocID,-1,30,20,275,20,1);
		Doc_SetFont(nDocID,1,FONT_Book);
		Doc_PrintLines(nDocID,1,"Я полагаю, что Избранный будет выходцем из наших рядов, поэтому я записал в этом альманахе инструкции для него.");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,"... I am now certain. We cannot stay the hand of fate. As soon as Beliar feels strong enough, he will arise and seek to rule the world. I must find the One, else we are all doomed.");
	}
	else if(self.guild == GIL_DJG)
	{
		Doc_PrintLines(nDocID,0,"... There will be war, a war for the fate of the world. I seem to be the only one capable of interpreting the signs. All around me seem to ignore them. The One will come, and his coming will herald the beginning of the war. It is a war as old as time itself, but the end appears to be coming into view.");
		Doc_SetMargins(nDocID,-1,30,20,275,20,1);
		Doc_SetFont(nDocID,1,FONT_Book);
		Doc_PrintLines(nDocID,1,"I will not stand idly by and watch as others take the fate of the world into their hands.");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,"... Я изучал древние письмена и нашел в них, как создать легендарное оружие древних Повелителей Драконов. Однако, я понятия не имею, как раздобыть необходимые ингредиенты. Я записал рецепт в альманахе, так, на всякий случай. Кто знает, какие ужасы принесет с собой будущее - может быть, даже драконов.");
	};
	Doc_Show(nDocID);
};


instance ItWr_UseLampIdiot_MIS(C_Item)
{
	name = "Crumpled Letter";
	mainflag = ITEM_KAT_DOCS;
	flags = ITEM_MISSION;
	value = 0;
	visual = "ItWr_Scroll_01.3DS";
	material = MAT_LEATHER;
	on_state[0] = UseItWr_UseLampIdiot_MIS;
	scemeName = "MAP";
	description = name;
	text[0] = "From the book 'The Halls of Irdorath'.";
	inv_rotz = 180;
	inv_rotx = 90;
	inv_roty = 180;
};


func void UseItWr_UseLampIdiot_MIS()
{
	nDocID = Doc_Create();
	Doc_SetPages(nDocID,1);
	Doc_SetPage(nDocID,0,"letters.TGA",0);
	Doc_SetFont(nDocID,-1,FONT_Book);
	Doc_SetMargins(nDocID,-1,50,50,50,50,1);
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"               The lamp carries light");
	Doc_PrintLine(nDocID,0,"               нижним уровням.");
	Doc_Show(nDocID);
};


instance ItWr_Seamap_Irdorath(C_Item)
{
	name = "Sea Chart to Isle of Irdorath";
	mainflag = ITEM_KAT_DOCS;
	flags = ITEM_MISSION;
	value = 50;
	visual = "ItWr_Map_DI.3DS";
	material = MAT_LEATHER;
	scemeName = "MAP";
	on_state[0] = Use_Seamap_Irdorath;
	description = name;
	text[5] = NAME_Value;
	count[5] = value;
	inv_rotz = 180;
	inv_rotx = 90;
	inv_roty = 180;
};


func void Use_Seamap_Irdorath()
{
	nDocID = Doc_CreateMap();
	Doc_SetPages(nDocID,1);
	Doc_SetPage(nDocID,0,"Map_NewWorld_Seamap.tga",TRUE);
	Doc_Show(nDocID);
	if(MIS_SCKnowsWayToIrdorath == FALSE)
	{
		Log_CreateTopic(TOPIC_Crew,LOG_MISSION);
		Log_SetTopicStatus(TOPIC_Crew,LOG_RUNNING);
		B_LogEntries_Instant(TOPIC_Crew,"Для путешествия на корабле и решающего сражения мне нужна команда.");
		Log_CreateTopic(TOPIC_Captain,LOG_MISSION);
		Log_SetTopicStatus(TOPIC_Captain,LOG_RUNNING);
		B_LogNextEntry_Instant(TOPIC_Captain,"Для управления кораблем мне нужен опытный капитан, готовый отправиться со мной в опасное путешествие.");
		if(MIS_ShipIsFree == FALSE)
		{
			Log_CreateTopic(TOPIC_Ship,LOG_MISSION);
			Log_SetTopicStatus(TOPIC_Ship,LOG_RUNNING);
			B_LogNextEntry_Instant(TOPIC_Ship,"Похоже, я должен добраться до этого странного вражеского острова. Но для этого мне нужен корабль.");
		};
		if(Kapitel < 6)
		{
			B_Say(self,self,"$IRDORATHTHEREYOUARE");
		};
		MIS_SCKnowsWayToIrdorath = TRUE;
		STORYPOINT[SP_C5_P2] = TRUE;
		CurrentStoryPoint = SP_C5_P2;
		B_GivePlayerXP(XP_SCKnowsWayToIrdorath);
	};
};


instance ItWr_ForgedShipLetter_MIS(C_Item)
{
	name = "Ship Bill";
	mainflag = ITEM_KAT_DOCS;
	flags = ITEM_MISSION;
	value = 0;
	visual = "ItWr_Scroll_02.3DS";
	material = MAT_LEATHER;
	on_state[0] = UseItWr_ForgedShipLetter_MIS;
	scemeName = "MAP";
	description = name;
	text[0] = "Letter of Authorization";
	text[1] = "for the paladins' ship.";
};


func void UseItWr_ForgedShipLetter_MIS()
{
	nDocID = Doc_Create();
	Doc_SetPages(nDocID,1);
	Doc_SetPage(nDocID,0,"letters.TGA",0);
	Doc_SetFont(nDocID,-1,FONT_BookHeadline);
	Doc_SetMargins(nDocID,-1,50,50,50,50,1);
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"Letter of Authorization");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_SetFont(nDocID,0,FONT_Book);
	Doc_PrintLines(nDocID,0,"Этот документ наделяет предъявителя правом свободно распоряжаться королевской военной галерой лорда Хагена в течение неограниченного периода времени.");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"    Royal Seal");
	Doc_Show(nDocID);
};


instance ItKe_OC_MainGate_MIS(C_Item)
{
	name = NAME_Key;
	mainflag = ITEM_KAT_KEYS;
	flags = ITEM_MISSION;
	value = 0;
	visual = "ItKe_Key_01.3ds";
	material = MAT_METAL;
	description = name;
	text[0] = "Main Gate Guard's Tower Key.";
	inv_rotz = -45;
	inv_rotx = -25;
	inv_roty = 0;
	inv_zbias = 145;
};

instance ItKe_Ship_Levelchange_MIS(C_Item)
{
	name = NAME_Key;
	mainflag = ITEM_KAT_KEYS;
	flags = ITEM_MISSION;
	value = 0;
	visual = "ItKe_Key_03.3ds";
	material = MAT_METAL;
	description = name;
	text[0] = "Key to Captain's Quarters.";
	inv_rotz = -45;
	inv_rotx = -25;
	inv_roty = 0;
	inv_zbias = 145;
};

instance ItPo_PotionOfDeath_01_MIS(C_Item)
{
	name = NAME_Trank;
	mainflag = ITEM_KAT_POTIONS;
	flags = ITEM_MULTI;
	value = 0;
	visual = "ItPo_Special_03.3ds";
	material = MAT_GLAS;
	on_state[0] = UseItPo_PotionOfDeath;
	scemeName = "POTIONFAST";
	wear = WEAR_EFFECT;
	effect = "SPELLFX_ITEMGLIMMER";
	description = "The Tears of Innos";
	text[1] = PRINT_UnknownEffect;
};


func void UseItPo_PotionOfDeath()
{
	if(self.guild == GIL_KDF)
	{
		if(C_NpcIsHero(self))
		{
			ATR_PermBonus[ATR_STRENGTH] += STRDEX_PotionOfDeath;
			ATR_PermBonus[ATR_DEXTERITY] += STRDEX_PotionOfDeath;
		};
		self.attribute[ATR_STRENGTH] += STRDEX_PotionOfDeath;
		PrintScreen(ConcatStrings(PRINT_LearnSTR,IntToString(STRDEX_PotionOfDeath)),-1,43,FONT_Screen,3);
		self.attribute[ATR_DEXTERITY] += STRDEX_PotionOfDeath;
		PrintScreen(ConcatStrings(PRINT_LearnDEX,IntToString(STRDEX_PotionOfDeath)),-1,48,FONT_Screen,3);
		self.attribute[ATR_MANA] = self.attribute[ATR_MANA_MAX];
		self.attribute[ATR_HITPOINTS] = self.attribute[ATR_HITPOINTS_MAX];
		PrintScreen(PRINT_FullyHealed,-1,53,FONT_Screen,3);
		Mdl_ApplyOverlayMdsTimed(self,"Humans_Sprint.mds",Time_Speed);
		Wld_PlayEffect("spellFX_LIGHTSTAR_BLUE",self,self,0,0,0,FALSE);
		Snd_Play("SFX_HEALOBSESSION");
	}
	else
	{
		self.aivar[AIV_ReadyForPainfulDeath] = TRUE;
		AI_StartState(self,ZS_MagicFreeze,0,"");
	};
};


instance ItPo_PotionOfDeath_02_MIS(C_Item)
{
	name = NAME_Trank;
	mainflag = ITEM_KAT_POTIONS;
	flags = ITEM_MULTI;
	value = 0;
	visual = "ItPo_Special_03.3ds";
	material = MAT_GLAS;
	on_state[0] = UseItPo_PotionOfDeath;
	scemeName = "POTIONFAST";
	wear = WEAR_EFFECT;
	effect = "SPELLFX_ITEMGLIMMER";
	description = "The Tears of Innos";
	text[0] = "The potion lends Fire Mages special powers.";
	text[1] = "Any other user will find his death in it.";
};

instance ItAm_AmulettOfDeath_MIS(C_Item)
{
	name = NAME_Amulett;
	mainflag = ITEM_KAT_MAGIC;
	flags = ITEM_AMULET;
	value = 1000;
	visual = "ItAm_AmulettOfDeath_MIS.3ds";
	visual_skin = 0;
	material = MAT_METAL;
	on_equip = Equip_ItAm_AmulettOfDeath_MIS;
	on_unequip = UnEquip_ItAm_AmulettOfDeath_MIS;
	wear = WEAR_EFFECT;
	effect = "SPELLFX_ITEMGLIMMER";
	description = "The divine aura of Innos.";
	text[0] = "This amulet protects the bearer from all forms of damage.";
	text[1] = NAME_Prot_Edge;
	count[1] = AM_AmulettOfDeathProt;
	text[2] = NAME_Prot_Point;
	count[2] = AM_AmulettOfDeathProt;
	text[3] = NAME_Prot_Fire;
	count[3] = AM_AmulettOfDeathProt;
	text[4] = NAME_Prot_Magic;
	count[4] = AM_AmulettOfDeathProt;
	text[5] = NAME_Value;
	count[5] = value;
	inv_zbias = INVCAM_ENTF_AMULETTE_STANDARD;
};


func void Equip_ItAm_AmulettOfDeath_MIS()
{
	self.protection[PROT_EDGE] += AM_AmulettOfDeathProt;
	self.protection[PROT_BLUNT] += AM_AmulettOfDeathProt;
	self.protection[PROT_POINT] += AM_AmulettOfDeathProt;
	self.protection[PROT_FIRE] += AM_AmulettOfDeathProt;
	self.protection[PROT_MAGIC] += AM_AmulettOfDeathProt;
	Wld_PlayEffect("spellFX_LIGHTSTAR_WHITE",self,self,0,0,0,FALSE);
	Wld_PlayEffect("FX_EarthQuake",self,self,0,0,0,FALSE);
	Wld_PlayEffect("spellFX_INCOVATION_WHITE",self,self,0,0,0,FALSE);
	AI_PlayAni(self,"T_MAGRUN_2_HEASHOOT");
	AI_Standup(self);
	Snd_Play("MFX_FIRERAIN_INVEST");
};

func void UnEquip_ItAm_AmulettOfDeath_MIS()
{
	self.protection[PROT_EDGE] -= AM_AmulettOfDeathProt;
	self.protection[PROT_BLUNT] -= AM_AmulettOfDeathProt;
	self.protection[PROT_POINT] -= AM_AmulettOfDeathProt;
	self.protection[PROT_FIRE] -= AM_AmulettOfDeathProt;
	self.protection[PROT_MAGIC] -= AM_AmulettOfDeathProt;
};


instance ItPo_HealRandolph_MIS(C_Item)
{
	name = NAME_Trank;
	mainflag = ITEM_KAT_POTIONS;
	flags = ITEM_MULTI | ITEM_MISSION;
	value = 300;
	visual = "ItPo_HealRandolph.3ds";
	material = MAT_GLAS;
	on_state[0] = Use_HealRandolph;
	scemeName = "POTIONFAST";
	wear = WEAR_EFFECT;
	effect = "SPELLFX_ITEMGLIMMER";
	description = "Healing of Addiction";
	text[1] = NAME_Bonus_HP;
	count[1] = HP_Essenz;
	text[5] = NAME_Value;
	count[5] = value;
};


func void Use_HealRandolph()
{
	Npc_ChangeAttribute(self,ATR_HITPOINTS,HP_Essenz);
};

