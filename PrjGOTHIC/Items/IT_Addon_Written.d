
instance ItWr_Addon_Hinweis_02(C_Item)
{
	name = "Important message";
	mainflag = ITEM_KAT_DOCS;
	flags = ITEM_MISSION;
	visual = "ItWr_Scroll_01.3DS";
	material = MAT_LEATHER;
	on_state[0] = Use_Hinweis_02;
	scemeName = "MAP";
	description = name;
	text[0] = "From the tavern in the bandit camp";
	inv_rotz = 180;
	inv_rotx = 90;
	inv_roty = 180;
};


func void Use_Hinweis_02()
{
	nDocID = Doc_Create();
	Doc_SetPages(nDocID,1);
	Doc_SetPage(nDocID,0,"letters.TGA",0);
	Doc_SetFont(nDocID,0,FONT_Book);
	Doc_SetMargins(nDocID,-1,50,50,50,50,1);
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"Hey people,");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"Lou has disappeared in the swamp. He's probably been eaten by swampsharks.");
	Doc_PrintLines(nDocID,0,"Even worse - the key to the door disappeared with him.");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"Find it and you can keep Lou's stuff.");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"Snaf");
	Doc_Show(nDocID);
};


instance ItWr_Addon_Health_04(C_Item)
{
	name = "Pure Healing Recipe";
	mainflag = ITEM_KAT_DOCS;
	flags = 0;
	value = 1000;
	visual = "ItWr_Recipe.3DS";
	material = MAT_LEATHER;
	on_state[0] = Use_Heilrezept_04;
	scemeName = "MAP";
	description = name;
	text[0] = "To make a powerful potion";
	text[1] = "knowledge of elixirs of healing is required for use.";
	text[5] = NAME_Value;
	count[5] = value;
};


func void Use_Heilrezept_04()
{
	nDocID = Doc_Create();
	Doc_SetPages(nDocID,1);
	Doc_SetPage(nDocID,0,"letters.TGA",0);
	Doc_SetFont(nDocID,0,FONT_Book);
	Doc_SetMargins(nDocID,-1,50,50,50,50,1);
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"Creating a healing potion:");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"One meadow knotweed and three essences of healing are required.");
	Doc_PrintLines(nDocID,0,"Pour together and brew according to the recipe for healing elixirs.");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"This potion can only be created by alchemists who know the recipe for healing elixirs.");
	Doc_Show(nDocID);
	if(Npc_IsPlayer(self))
	{
		if((PLAYER_TALENT_ALCHEMY[POTION_Health_03] == TRUE) && (PLAYER_TALENT_ALCHEMY[POTION_Health_04] == FALSE))
		{
			B_LogEntry_Instant(TOPIC_TalentAlchemy,"Ингредиенты для 'ЧИСТОГО ЗДОРОВЬЯ': 1 луговой горец и 3 лечебные эссенции.");
			PLAYER_TALENT_ALCHEMY[POTION_Health_04] = TRUE;
		};
	};
};


instance ItWr_Addon_Mana_04(C_Item)
{
	name = "Pure Mana Recipe";
	mainflag = ITEM_KAT_DOCS;
	flags = 0;
	value = 1500;
	visual = "ItWr_Recipe.3DS";
	material = MAT_LEATHER;
	on_state[0] = Use_Manarezept_04;
	scemeName = "MAP";
	description = name;
	text[0] = "To make a powerful potion";
	text[1] = "knowledge of mana elixirs is required for use.";
	text[5] = NAME_Value;
	count[5] = value;
};


func void Use_Manarezept_04()
{
	nDocID = Doc_Create();
	Doc_SetPages(nDocID,1);
	Doc_SetPage(nDocID,0,"letters.TGA",0);
	Doc_SetFont(nDocID,0,FONT_Book);
	Doc_SetMargins(nDocID,-1,50,50,50,50,1);
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"Creating a mana potion:");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"One meadow knotweed and three essences of magical power are required.");
	Doc_PrintLines(nDocID,0,"Pour together and brew according to the recipe for mana elixirs.");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"This potion can only be created by alchemists who know the recipe for mana elixirs.");
	Doc_Show(nDocID);
	if(Npc_IsPlayer(self))
	{
		if((PLAYER_TALENT_ALCHEMY[POTION_Mana_03] == TRUE) && (PLAYER_TALENT_ALCHEMY[POTION_Mana_04] == FALSE))
		{
			B_LogEntry_Instant(TOPIC_TalentAlchemy,"Ингредиенты для 'ЧИСТОЙ МАНЫ': 1 луговой горец и 3 эссенции маны.");
			PLAYER_TALENT_ALCHEMY[POTION_Mana_04] = TRUE;
		};
	};
};


instance ItWr_Addon_Hinweis_01(C_Item)
{
	name = "Important hint";
	mainflag = ITEM_KAT_DOCS;
	flags = ITEM_MISSION;
	visual = "ItWr_Scroll_01.3DS";
	material = MAT_LEATHER;
	on_state[0] = Use_Hinweis_01;
	scemeName = "MAP";
	description = name;
	text[0] = "Hanging on a hut in the swamp.";
	inv_rotz = 180;
	inv_rotx = 90;
	inv_roty = 180;
};


func void Use_Hinweis_01()
{
	nDocID = Doc_Create();
	Doc_SetPages(nDocID,1);
	Doc_SetPage(nDocID,0,"letters.TGA",0);
	Doc_SetFont(nDocID,0,FONT_Book);
	Doc_SetMargins(nDocID,-1,50,50,50,50,1);
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"Hey people,");
	Doc_PrintLines(nDocID,0,"The stuff in the chests is for emergencies.");
	Doc_PrintLines(nDocID,0,"And it's for EVERYONE. So only take something if you need it.");
	Doc_PrintLines(nDocID,0,"And only take as much as you need.");
	Doc_PrintLines(nDocID,0,"If everybody sticks to this, it will work.");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"Fletcher");
	Doc_Show(nDocID);
};


instance ItWr_Addon_William_01(C_Item)
{
	name = "Note";
	mainflag = ITEM_KAT_DOCS;
	flags = ITEM_MISSION;
	visual = "ItWr_Scroll_01.3DS";
	material = MAT_LEATHER;
	on_state[0] = Use_William_01;
	scemeName = "MAP";
	description = name;
	text[0] = "The fisherman William had this on him.";
	inv_rotz = 180;
	inv_rotx = 90;
	inv_roty = 180;
};


func void Use_William_01()
{
	nDocID = Doc_Create();
	Doc_SetPages(nDocID,1);
	Doc_SetPage(nDocID,0,"letters.TGA",0);
	Doc_SetFont(nDocID,0,FONT_Book);
	Doc_SetMargins(nDocID,-1,50,50,50,50,1);
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"William, ");
	Doc_PrintLines(nDocID,0,"When the moon is full, the watch will be distracted.");
	Doc_PrintLines(nDocID,0,"Sneak out - but be careful!");
	Doc_PrintLines(nDocID,0,"If you follow the log road, you can leave the swamp.");
	Doc_PrintLines(nDocID,0,"The pirate camp is on the other side of the valley far to the west.");
	Doc_PrintLines(nDocID,0,"From there it should be easy to get away with the boat.");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"Желаю удачи.");
	Doc_Show(nDocID);
	if(FoundDeadWilliam == FALSE)
	{
		if(Sklaven_Flucht == FALSE)
		{
			Log_CreateTopic(TOPIC_Addon_MissingPeople,LOG_MISSION);
			Log_SetTopicStatus(TOPIC_Addon_MissingPeople,LOG_RUNNING);
		};
		B_LogEntry_Instant(TOPIC_Addon_MissingPeople,"Рыбак из Хориниса Вильям мертв. Я нашел его тело в Яркендаре.");
		FoundDeadWilliam = TRUE;
	};
};


instance ItWr_Addon_MCELIXIER_01(C_Item)
{
	name = "Recipe for Potion of Mental Alteration";
	mainflag = ITEM_KAT_DOCS;
	flags = ITEM_MISSION;
	value = 250;
	visual = "ItWr_Recipe.3DS";
	material = MAT_LEATHER;
	on_state[0] = Use_MCELIXIER_01;
	scemeName = "MAP";
	description = name;
	text[0] = "This potion helps restore lost memories.";
	text[5] = NAME_Value;
	count[5] = value;
};


func void Use_MCELIXIER_01()
{
	nDocID = Doc_Create();
	Doc_SetPages(nDocID,1);
	Doc_SetPage(nDocID,0,"letters.TGA",0);
	Doc_SetFont(nDocID,0,FONT_Book);
	Doc_SetMargins(nDocID,-1,50,50,50,50,1);
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,NAME_Geist);
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"The secretion from two bloodfly stingers is required to create this potion.");
	Doc_PrintLines(nDocID,0,"Add to that one mana extract and one essence of healing.");
	Doc_PrintLines(nDocID,0,"Finally, stir a bag of red tear-pepper into the boiling decoction.");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"Only an expert alchemist who knows how to extract the secretion from the stingers should try this potion.");
	Doc_Show(nDocID);
	if(Npc_IsPlayer(self))
	{
		if(Knows_MCELIXIER == FALSE)
		{
			Log_CreateTopic(TOPIC_TalentAlchemy,LOG_NOTE);
			B_LogEntry_Instant(TOPIC_TalentAlchemy,"Ингредиенты для 'ЭЛИКСИРА ИЗМЕНЕНИЯ СОЗНАНИЯ': 2 жала кровавой мухи, 1 экстракт маны, 1 лечебная эссенция и 1 красный жгучий перец.");
			Knows_MCELIXIER = TRUE;
		};
	};
};


instance ItWr_Addon_Pirates_01(C_Item)
{
	name = "Greasy note";
	mainflag = ITEM_KAT_DOCS;
	flags = ITEM_MISSION;
	visual = "ItWr_Scroll_01.3DS";
	material = MAT_LEATHER;
	on_state[0] = Use_Pirates_01;
	scemeName = "MAP";
	description = name;
	text[0] = "Angus had this note in his pocket.";
	inv_rotz = 180;
	inv_rotx = 90;
	inv_roty = 180;
};


func void Use_Pirates_01()
{
	nDocID = Doc_Create();
	Doc_SetPages(nDocID,1);
	Doc_SetPage(nDocID,0,"letters.TGA",0);
	Doc_SetFont(nDocID,0,FONT_BookHeadline);
	Doc_SetMargins(nDocID,-1,50,50,50,50,1);
	Doc_PrintLine(nDocID,0,"Pirates, ");
	Doc_SetFont(nDocID,0,FONT_Book);
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"Get the last delivery meant for us.");
	Doc_PrintLines(nDocID,0,"Then bring it to your cave. We'll meet there.");
	Doc_PrintLines(nDocID,0,"I will pay double the value in gold.");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"See you.");
	Doc_PrintLine(nDocID,0,"Tom");
	Doc_Show(nDocID);
};


instance ItWr_Addon_Joint_01(C_Item)
{
	name = "Recipe for 'Green Novice'";
	mainflag = ITEM_KAT_DOCS;
	flags = ITEM_MISSION;
	value = 250;
	visual = "ItWr_Recipe.3DS";
	material = MAT_LEATHER;
	on_state[0] = Use_Joint_Rezept_01;
	scemeName = "MAP";
	description = name;
	text[0] = "From Fortuno's chest.";
	text[5] = NAME_Value;
	count[5] = value;
};


func void Use_Joint_Rezept_01()
{
	nDocID = Doc_Create();
	Doc_SetPages(nDocID,1);
	Doc_SetPage(nDocID,0,"letters.TGA",0);
	Doc_SetFont(nDocID,0,FONT_BookHeadline);
	Doc_SetMargins(nDocID,-1,50,50,50,50,1);
	Doc_PrintLine(nDocID,0,"Green Novice");
	Doc_SetFont(nDocID,0,FONT_Book);
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"(...) The reefers roll really well, but what we had in the Swamp Camp was of a whole different caliber.");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"Если я возьму эссенцию двух болотных трав и добавлю луговой горец, получится косяк с эффектом 'Зеленого послушника'.");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"'Зеленый послушник' помогает от любой боли и просветляет разум.");
	Doc_Show(nDocID);
	if(Npc_IsPlayer(self))
	{
		if(Green_Extrem == FALSE)
		{
			Log_CreateTopic(TOPIC_TalentAlchemy,LOG_NOTE);
			B_LogEntry_Instant(TOPIC_TalentAlchemy,"Ингредиенты для 'ЗЕЛЕНОГО ПОСЛУШНИКА': 2 болотные травы и 1 луговой горец.");
			Green_Extrem = TRUE;
		};
	};
};


instance ItWr_Addon_Lou_Rezept(C_Item)
{
	name = "Recipe for 'Lou's Hammer'";
	mainflag = ITEM_KAT_DOCS;
	flags = 0;
	value = 70;
	visual = "ItWr_Recipe.3DS";
	material = MAT_LEATHER;
	on_state[0] = UseLouRezept;
	scemeName = "MAP";
	description = name;
	text[0] = PRINT_RequiresAlchemyTalent;
	text[5] = NAME_Value;
	count[5] = value;
};


func void UseLouRezept()
{
	nDocID = Doc_Create();
	Doc_SetPages(nDocID,1);
	Doc_SetPage(nDocID,0,"letters.TGA",0);
	Doc_SetFont(nDocID,0,FONT_BookHeadline);
	Doc_SetMargins(nDocID,-1,50,50,50,50,1);
	Doc_PrintLine(nDocID,0,"Lou's Hammer");
	Doc_SetFont(nDocID,0,FONT_Book);
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"Ingredients for brewing a Hammer:");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"Take a water bottle, two turnips and a decent portion of swampweed.");
	Doc_PrintLines(nDocID,0,"Add the ground teeth of a swampshark.");
	Doc_PrintLines(nDocID,0,"Put it all in the bottle and boil with a shot of rum.");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"Ваше здоровье.");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"Слепой старик, рассказавший мне этот рецепт, предупреждал, что лучше не дышать испарениями этого пойла!");
	Doc_Show(nDocID);
	if(Npc_IsPlayer(self))
	{
		if(Npc_GetTalentSkill(hero,NPC_TALENT_ALCHEMY) && (Knows_LousHammer == FALSE))
		{
			B_LogEntry_Instant(TOPIC_TalentAlchemy,"Ингредиенты для 'МОЛОТА ЛУ': 1 вода, 2 репы, 1 болотная трава, 1 зуб болотной акулы и 1 ром.");
			Knows_LousHammer = TRUE;
		};
		Opened_LousHammer = TRUE;
	};
};


instance ItWr_Addon_Lou_Rezept2(C_Item)
{
	name = "Recipe for 'Lou's Double Hammer'";
	mainflag = ITEM_KAT_DOCS;
	flags = 0;
	value = 140;
	visual = "ItWr_Recipe.3DS";
	material = MAT_LEATHER;
	on_state[0] = UseLouRezept2;
	scemeName = "MAP";
	description = name;
	text[0] = PRINT_RequiresAlchemyTalent;
	text[5] = NAME_Value;
	count[5] = value;
};


func void UseLouRezept2()
{
	nDocID = Doc_Create();
	Doc_SetPages(nDocID,1);
	Doc_SetPage(nDocID,0,"letters.TGA",0);
	Doc_SetFont(nDocID,0,FONT_BookHeadline);
	Doc_SetMargins(nDocID,-1,50,50,50,50,1);
	Doc_PrintLine(nDocID,0,"Двойной 'Молот Лу'");
	Doc_SetFont(nDocID,0,FONT_Book);
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"Возьмите старый добрый 'Молот Лу' и перегоните его еще раз.");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"This mixture should only be made by experienced boozemakers.");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"Если за это возьмется дилетант, он рискует ослепнуть и даже лишиться жизни.");
	Doc_Show(nDocID);
	if(Npc_IsPlayer(self))
	{
		if(Npc_GetTalentSkill(hero,NPC_TALENT_ALCHEMY) && (Knows_Schlafhammer == FALSE))
		{
			B_LogEntry_Instant(TOPIC_TalentAlchemy,"Ингредиенты для двойного 'МОЛОТА ЛУ': 1 'Молот Лу' и 1 ром.");
			Knows_Schlafhammer = TRUE;
		};
		Opened_Schlafhammer = TRUE;
	};
};


instance ItWr_Addon_Piratentod(C_Item)
{
	name = "Recipe for 'Hasty Herring'";
	mainflag = ITEM_KAT_DOCS;
	flags = 0;
	value = 250;
	visual = "ItWr_Recipe.3DS";
	material = MAT_LEATHER;
	on_state[0] = UseRezeptPiratentod;
	scemeName = "MAP";
	description = name;
	text[0] = PRINT_RequiresAlchemyTalent;
	text[5] = NAME_Value;
	count[5] = value;
};


func void UseRezeptPiratentod()
{
	nDocID = Doc_Create();
	Doc_SetPages(nDocID,1);
	Doc_SetPage(nDocID,0,"letters.TGA",0);
	Doc_SetFont(nDocID,0,FONT_BookHeadline);
	Doc_SetMargins(nDocID,-1,50,50,50,50,1);
	Doc_PrintLine(nDocID,0,"Hasty Herring");
	Doc_SetFont(nDocID,0,FONT_Book);
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"Small pick-me-up for real men");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"As usual, you need a water bottle. Fill this with a measure of rum and add a fresh fish.");
	Doc_PrintLines(nDocID,0,"Как только жидкость станет желтой, выньте рыбу и добавьте пучок свежесорванной снеппер-травы.");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"Careful. The stuff has a powerful kick.");
	Doc_Show(nDocID);
	if(Npc_IsPlayer(self))
	{
		if(Npc_GetTalentSkill(hero,NPC_TALENT_ALCHEMY) && (Knows_SchnellerHering == FALSE))
		{
			B_LogEntry_Instant(TOPIC_TalentAlchemy,"Ингредиенты для 'БЫСТРОЙ СЕЛЕДКИ': 1 вода, 1 ром, 1 рыба и 1 снеппер-трава.");
			Knows_SchnellerHering = TRUE;
		};
		Opened_SchnellerHering = TRUE;
	};
};


instance ItWr_MushroomMana(C_Item)
{
	name = "Mushroom Extract Recipe";
	mainflag = ITEM_KAT_DOCS;
	flags = 0;
	value = 50;
	visual = "ItWr_Recipe.3DS";
	material = MAT_LEATHER;
	on_state[0] = UseMushroomManaRecipe;
	scemeName = "MAP";
	description = name;
	text[0] = PRINT_RequiresAlchemyTalent;
	text[5] = NAME_Value;
	count[5] = value;
};


func void UseMushroomManaRecipe()
{
	nDocID = Doc_Create();
	Doc_SetPages(nDocID,1);
	Doc_SetPage(nDocID,0,"letters.TGA",0);
	Doc_SetFont(nDocID,0,FONT_Book);
	Doc_SetMargins(nDocID,-1,50,50,50,50,1);
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"Создание грибного экстракта:");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"Черные грибы полезны сами по себе, но нехитрая обработка позволит усилить их свойства и создать более эффективный жидкий концентрат.");
	Doc_PrintLines(nDocID,0,"Необходимо 50 черных грибов и одна луговая ягода.");
	Doc_PrintLines(nDocID,0,"Грибы очищаются от грязи и варятся около часа. Полученный отвар охлаждается и в него добавляется высушенная и измельченная луговая ягода.");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"Если после добавления ягоды в емкости не выпал осадок, то все сделано правильно.");
	Doc_Show(nDocID);
	if(Npc_IsPlayer(self))
	{
		if(Npc_GetTalentSkill(hero,NPC_TALENT_ALCHEMY) && (Knows_MushroomMana == FALSE))
		{
			B_LogEntry_Instant(TOPIC_TalentAlchemy,"Ингредиенты для 'ГРИБНОГО ЭКСТРАКТА': 50 черных грибов и 1 луговая ягода.");
			Knows_MushroomMana = TRUE;
		};
		Opened_MushroomMana = TRUE;
	};
};


instance ItWr_AppleSTR(C_Item)
{
	name = "Рецепт яблочного экстракта";
	mainflag = ITEM_KAT_DOCS;
	flags = 0;
	value = 50;
	visual = "ItWr_Recipe.3DS";
	material = MAT_LEATHER;
	on_state[0] = UseAppleSTRRecipe;
	scemeName = "MAP";
	description = name;
	text[0] = PRINT_RequiresAlchemyTalent;
	text[5] = NAME_Value;
	count[5] = value;
};


func void UseAppleSTRRecipe()
{
	nDocID = Doc_Create();
	Doc_SetPages(nDocID,1);
	Doc_SetPage(nDocID,0,"letters.TGA",0);
	Doc_SetFont(nDocID,0,FONT_Book);
	Doc_SetMargins(nDocID,-1,50,50,50,50,1);
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"Создание яблочного экстракта:");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"Конечно, яблоки сами по себе полезны для здоровья, но алхимик или опытный повар могут усилить их свойства и создать на их основе особый экстракт.");
	Doc_PrintLines(nDocID,0,"Необходимо 25 яблок и одна лесная ягода.");
	Doc_PrintLines(nDocID,0,"Яблоки очищаются от кожуры и семечек, разрезаются на мелкие дольки и варятся около получаса. Затем в отвар надо добавить сок свежесорванной лесной ягоды.");
	Doc_Show(nDocID);
	if(Npc_IsPlayer(self))
	{
		if(Npc_GetTalentSkill(hero,NPC_TALENT_ALCHEMY) && (Knows_AppleSTR == FALSE))
		{
			B_LogEntry_Instant(TOPIC_TalentAlchemy,"Ингредиенты для 'ЯБЛОЧНОГО ЭКСТРАКТА': 25 яблок и 1 лесная ягода.");
			Knows_AppleSTR = TRUE;
		};
		Opened_AppleSTR = TRUE;
	};
};


instance ItWr_Addon_AxtAnleitung(C_Item)
{
	name = "Instructions for a Bandit Axe";
	mainflag = ITEM_KAT_DOCS;
	flags = 0;
	value = 250;
	visual = "ItWr_Scroll_02.3DS";
	material = MAT_LEATHER;
	on_state[0] = UseAxtAnleitung;
	scemeName = "MAP";
	description = name;
	text[0] = "Requires elementary forging skills.";
	text[1] = "";
	text[5] = NAME_Value;
	count[5] = value;
};


func void UseAxtAnleitung()
{
	nDocID = Doc_Create();
	Doc_SetPages(nDocID,1);
	Doc_SetPage(nDocID,0,"letters.TGA",0);
	Doc_SetFont(nDocID,0,FONT_BookHeadline);
	Doc_SetMargins(nDocID,-1,50,50,50,50,1);
	Doc_PrintLine(nDocID,0,NAME_ItMw_Banditenaxt);
	Doc_SetFont(nDocID,0,FONT_Book);
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"Anyone who knows the basics of forging can make a special axe.");
	Doc_PrintLines(nDocID,0,"Необходимы два куска раскаленной сырой стали, один кусок руды и три зуба волка, снеппера или подобного им зверя.");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"Перекуйте на наковальне руду и зубы вместе со сталью.");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLine(nDocID,0,"");
	Doc_PrintLines(nDocID,0,"An axe like this is very easy to use and does significant damage.");
	Doc_Show(nDocID);
	if(Npc_IsPlayer(self))
	{
		if((Npc_GetTalentSkill(self,NPC_TALENT_SMITH) > 0) && (Knows_Banditenaxt == FALSE))
		{
			B_LogEntry_Instant(TOPIC_TalentSmith,"Для бандитского топора мне нужен 1 кусок руды, 3 зуба и 1 дополнительная стальная заготовка.");
			Knows_Banditenaxt = TRUE;
		};
		Opened_Banditenaxt = TRUE;
	};
};


instance ItWr_Addon_SUMMONANCIENTGHOST(C_Item)
{
	name = "Summoning 'Quarhodron'";
	mainflag = ITEM_KAT_DOCS;
	flags = ITEM_MISSION;
	visual = "ItWr_Scroll_02.3DS";
	material = MAT_LEATHER;
	on_state[0] = UseSummonAncientGhost;
	scemeName = "MAP";
	description = name;
	text[0] = "This spell scroll can be used to summon Quarhodron.";
};


func void UseSummonAncientGhost()
{
	if(SC_SummonedAncientGhost == FALSE)
	{
		B_Say(self,self,"$ADDON_SUMMONANCIENTGHOST");
		if(CurrentLevel != ADDONWORLD_ZEN)
		{
			B_CannotUse_Addon();
			B_Say(self,self,"$ADDON_ANCIENTGHOST_NOTNEAR");
		}
		else if(Npc_GetDistToWP(self,"ADW_ANCIENTGHOST") > 1000)
		{
			B_CannotUse_Addon();
			B_Say(self,self,"$ADDON_ANCIENTGHOST_NOTNEAR");
		}
		else
		{
			Wld_InsertNpc(NONE_ADDON_111_Quarhodron,"ADW_ANCIENTGHOST");
			B_InitNpcGlobals();
			Wld_PlayEffect("SPELLFX_MAYA_GHOST",Quarhodron,Quarhodron,0,0,0,FALSE);
			Wld_PlayEffect("SPELLFX_LIGHTSTAR_WHITE",Quarhodron,Quarhodron,0,0,0,FALSE);
			Snd_Play("MFX_GHOSTVOICE");
			Snd_Play("MFX_FIRESTORM_CAST");
			Snd_Play("MFX_LIGHTNING_ORIGIN");
			SC_SummonedAncientGhost = TRUE;
		};
	};
};


instance ItWr_Map_AddonWorld(C_Item)
{
	name = "The forgotten Valley of the Builders.";
	mainflag = ITEM_KAT_DOCS;
	flags = ITEM_MISSION | ITEM_MULTI;
	value = 250;
	visual = "ItWr_Map_AW.3DS";
	material = MAT_LEATHER;
	scemeName = "MAP";
	on_state[0] = Use_Map_AddonWorld;
	description = name;
	text[5] = NAME_Value;
	count[5] = value;
	inv_rotz = 180;
	inv_rotx = 90;
	inv_roty = 180;
};


func void Use_Map_AddonWorld()
{
	if(Npc_IsPlayer(self))
	{
		B_SetPlayerMap(ItWr_Map_AddonWorld);
	};
	nDocID = Doc_CreateMap();
	Doc_SetPages(nDocID,1);
	Doc_SetPage(nDocID,0,"Map_AddonWorld.tga",TRUE);
	Doc_SetLevel(nDocID,"Addon\AddonWorld.zen");
	Doc_SetLevelCoords(nDocID,-47783,36300,43949,-32300);
	Doc_Show(nDocID);
};

