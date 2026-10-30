
func void Use_Bookstand_Kreise_01_S1()
{
	if(C_NpcIsHero(self))
	{
		nDocID = Doc_Create();
		Doc_SetPages(nDocID,2);
		Doc_SetPage(nDocID,0,"Book_Mage_L.tga",0);
		Doc_SetPage(nDocID,1,"Book_Mage_R.tga",0);
		Doc_SetFont(nDocID,-1,FONT_Book);
		Doc_SetMargins(nDocID,0,275,20,30,20,1);
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,"THE FIRST CIRCLE");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLines(nDocID,0,"The runes of the 1st Circle and the ingredients required to create them.");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_LIGHT,":"));
		Doc_PrintLine(nDocID,0,"- Gold Coin");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_Firebolt,":"));
		Doc_PrintLine(nDocID,0,"- Sulfur");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_Zap,":"));
		Doc_PrintLine(nDocID,0,"- Rock Crystal");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_SummonGoblinSkeleton,":"));
		Doc_PrintLine(nDocID,0,"- Goblin's Bone");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_LightHeal,":"));
		Doc_PrintLine(nDocID,0,"- Healing Plant");
		Doc_SetMargins(nDocID,-1,30,20,275,20,1);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,PRINT_BookstandRunes1);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,PRINT_BookstandRunes2);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,PRINT_BookstandRunes3);
		Doc_Show(nDocID);
		SC_KnowsBlankRuneForFirebolt = TRUE;
	};
};

func void Use_Bookstand_Kreise_02_S1()
{
	if(C_NpcIsHero(self))
	{
		nDocID = Doc_Create();
		Doc_SetPages(nDocID,2);
		Doc_SetPage(nDocID,0,"Book_Mage_L.tga",0);
		Doc_SetPage(nDocID,1,"Book_Mage_R.tga",0);
		Doc_SetFont(nDocID,-1,FONT_Book);
		Doc_SetMargins(nDocID,0,275,20,30,20,1);
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,"THE SECOND CIRCLE");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLines(nDocID,0,"The runes of the 2nd Circle and the ingredients required to create them");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_InstantFireball,":"));
		Doc_PrintLine(nDocID,0,"- Pitch");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_Icebolt,":"));
		Doc_PrintLine(nDocID,0,"- Glacier Quartz");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_SummonWolf,":"));
		Doc_PrintLine(nDocID,0,"- Wolf Skin");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_WINDFIST,":"));
		Doc_PrintLine(nDocID,0,"- Coal");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_Sleep,":"));
		Doc_PrintLine(nDocID,0,"- Swampweed");
		Doc_SetMargins(nDocID,-1,30,20,275,20,1);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,PRINT_BookstandRunes1);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,PRINT_BookstandRunes2);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,PRINT_BookstandRunes3);
		Doc_Show(nDocID);
		SC_KnowsBlankRuneForFirebolt = TRUE;
	};
};

func void Use_Bookstand_Kreise_03_S1()
{
	if(C_NpcIsHero(self))
	{
		nDocID = Doc_Create();
		Doc_SetPages(nDocID,2);
		Doc_SetPage(nDocID,0,"Book_Mage_L.tga",0);
		Doc_SetPage(nDocID,1,"Book_Mage_R.tga",0);
		Doc_SetFont(nDocID,-1,FONT_Book);
		Doc_SetMargins(nDocID,0,275,20,30,20,1);
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,"THE THIRD CIRCLE");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLines(nDocID,0,"The runes of the 3rd Circle and the ingredients required to create them.");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_MediumHeal,":"));
		Doc_PrintLine(nDocID,0,"- Healing Herb");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_Firestorm,":"));
		Doc_PrintLine(nDocID,0,"- Pitch");
		Doc_PrintLine(nDocID,0,"- Sulfur");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_SummonSkeleton,":"));
		Doc_PrintLine(nDocID,0,"- Bone of a Skeleton");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_Fear,":"));
		Doc_PrintLine(nDocID,0,"- Black Pearl");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_IceCube,":"));
		Doc_PrintLine(nDocID,0,"- Glacier Quartz");
		Doc_PrintLine(nDocID,0,"- Aquamarine");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_ChargeZap,":"));
		Doc_PrintLine(nDocID,0,"- Rock Crystal");
		Doc_PrintLine(nDocID,0,"- Sulfur");
		Doc_SetMargins(nDocID,-1,30,20,275,20,1);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,PRINT_BookstandRunes1);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,PRINT_BookstandRunes2);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,PRINT_BookstandRunes3);
		Doc_Show(nDocID);
		SC_KnowsBlankRuneForFirebolt = TRUE;
	};
};

func void Use_Bookstand_Kreise_04_S1()
{
	if(C_NpcIsHero(self))
	{
		nDocID = Doc_Create();
		Doc_SetPages(nDocID,2);
		Doc_SetPage(nDocID,0,"Book_Mage_L.tga",0);
		Doc_SetPage(nDocID,1,"Book_Mage_R.tga",0);
		Doc_SetFont(nDocID,-1,FONT_Book);
		Doc_SetMargins(nDocID,0,275,20,30,20,1);
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,"THE FOURTH CIRCLE");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLines(nDocID,0,"The runes of the 4th Circle and the ingredients required to create them.");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_ChargeFireball,":"));
		Doc_PrintLine(nDocID,0,"- Sulfur");
		Doc_PrintLine(nDocID,0,"- Pitch");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_LightningFlash,":"));
		Doc_PrintLine(nDocID,0,"- Rock Crystal");
		Doc_PrintLine(nDocID,0,"- Glacier Quartz");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_SummonGolem,":"));
		Doc_PrintLine(nDocID,0,"- Heart of a Stone Golem");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_DestroyUndead,":"));
		Doc_PrintLine(nDocID,0,"- Holy Water");
		Doc_SetMargins(nDocID,-1,30,20,275,20,1);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,PRINT_BookstandRunes1);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,PRINT_BookstandRunes2);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,PRINT_BookstandRunes3);
		Doc_Show(nDocID);
		SC_KnowsBlankRuneForFirebolt = TRUE;
	};
};

func void Use_Bookstand_Kreise_05_S1()
{
	if(C_NpcIsHero(self))
	{
		nDocID = Doc_Create();
		Doc_SetPages(nDocID,2);
		Doc_SetPage(nDocID,0,"Book_Mage_L.tga",0);
		Doc_SetPage(nDocID,1,"Book_Mage_R.tga",0);
		Doc_SetFont(nDocID,-1,FONT_Book);
		Doc_SetMargins(nDocID,0,275,20,30,20,1);
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,"THE FIFTH CIRCLE");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLines(nDocID,0,"The runes of the 5th Circle and the ingredients required to create them.");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_IceWave,":"));
		Doc_PrintLine(nDocID,0,"- Glacier Quartz");
		Doc_PrintLine(nDocID,0,"- Aquamarine");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_Pyrokinesis,":"));
		Doc_PrintLine(nDocID,0,"- Sulfur");
		Doc_PrintLine(nDocID,0,"- Tongue of Fire");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_SummonDemon,":"));
		Doc_PrintLine(nDocID,0,"- Heart of a Demon");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_FullHeal,":"));
		Doc_PrintLine(nDocID,0,"- Healing Root");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_Shrink,":"));
		Doc_PrintLine(nDocID,0,"- Goblin's Bone");
		Doc_PrintLine(nDocID,0,"- Troll Tusk");
		Doc_SetMargins(nDocID,-1,30,20,275,20,1);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,PRINT_BookstandRunes1);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,PRINT_BookstandRunes2);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,PRINT_BookstandRunes3);
		Doc_Show(nDocID);
		SC_KnowsBlankRuneForFirebolt = TRUE;
	};
};

func void Use_Bookstand_Kreise_06_S1()
{
	if(C_NpcIsHero(self))
	{
		nDocID = Doc_Create();
		Doc_SetPages(nDocID,2);
		Doc_SetPage(nDocID,0,"Book_Mage_L.tga",0);
		Doc_SetPage(nDocID,1,"Book_Mage_R.tga",0);
		Doc_SetFont(nDocID,-1,FONT_Book);
		Doc_SetMargins(nDocID,0,275,20,30,20,1);
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,"THE SIXTH CIRCLE");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLines(nDocID,0,"The runes of the 6th Circle and the ingredients required to create them.");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_Firerain,":"));
		Doc_PrintLine(nDocID,0,"- Pitch");
		Doc_PrintLine(nDocID,0,"- Sulfur");
		Doc_PrintLine(nDocID,0,"- Tongue of Fire");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_BreathOfDeath,":"));
		Doc_PrintLine(nDocID,0,"- Coal");
		Doc_PrintLine(nDocID,0,"- Black Pearl");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_MassDeath,":"));
		Doc_PrintLine(nDocID,0,"- Skeleton's Bone");
		Doc_PrintLine(nDocID,0,"- Black Pearl");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,ConcatStrings(NAME_SPL_ArmyOfDarkness,":"));
		Doc_PrintLine(nDocID,0,"- Skeleton's Bone");
		Doc_PrintLine(nDocID,0,"- Black Pearl");
		Doc_PrintLine(nDocID,0,"- Heart of a Stone Golem");
		Doc_PrintLine(nDocID,0,"- Heart of a Demon");
		Doc_SetMargins(nDocID,-1,30,20,275,20,1);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,PRINT_BookstandRunes1);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,PRINT_BookstandRunes2);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,PRINT_BookstandRunes3);
		Doc_Show(nDocID);
		SC_KnowsBlankRuneForFirebolt = TRUE;
	};
};

