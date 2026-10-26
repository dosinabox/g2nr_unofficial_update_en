
func void Bookstand_Milten_03_S1()
{
	if(C_NpcIsHero(self))
	{
		nDocID = Doc_Create();
		Doc_SetPages(nDocID,2);
		Doc_SetPage(nDocID,0,"Book_Wood_L.tga",0);
		Doc_SetPage(nDocID,1,"Book_Wood_R.tga",0);
		Doc_SetFont(nDocID,-1,FONT_Book);
		Doc_SetMargins(nDocID,0,275,20,30,20,1);
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLines(nDocID,0,"It's late.");
		Doc_PrintLines(nDocID,0,"Обрушение старой шахты вызвало сильное недовольство рудных баронов.");
		Doc_PrintLines(nDocID,0,"Гомез похож на пороховую бочку, которая вот-вот взорвется.");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,"Corristo");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLines(nDocID,0,"Он думает, что в обрушении шахты виноват этот новый парень. Этот человек действительно необычен. Но лучше ему больше здесь не появляться.");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,"Corristo");
		Doc_SetMargins(nDocID,-1,30,20,275,20,1);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,"Гомез готов со злости разнести все вокруг, и я догадываюсь, что он планирует. Мы должны предупредить магов Воды, пока еще не слишком поздно.");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLine(nDocID,1,"Corristo");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,"Возможно, нам удастся избежать катастрофы. Невыносимо думать о том, что произойдет, если у него будет Свободная шахта ...");
		Doc_Show(nDocID);
	};
};

func void Bookstand_Milten_02_S1()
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
		Doc_PrintLines(nDocID,0,"I've taken the liberty of making myself more comfortable. Who'd have thought I would someday be the only mage in the camp?");
		Doc_PrintLines(nDocID,0,"Ну, не могу сказать, что я рад возвращению. На самом деле мне очень хочется убраться отсюда.");
		Doc_PrintLines(nDocID,0,"This expedition just isn't having any success.");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,"");
		Doc_SetMargins(nDocID,-1,30,20,275,20,1);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,"Старатели ушли вчера. Они взяли с собой Диего - не удивлюсь, если он сбежит.");
		Doc_PrintLines(nDocID,1,"Не думаю, что ему понравится махать киркой.");
		Doc_PrintLines(nDocID,1,"Ну, а я использую свободное время для более углубленного изучения алхимии.");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLine(nDocID,1,"Milten");
		Doc_Show(nDocID);
		if((Knows_Diego == TRUE) && (MIS_SearchForDiego == FALSE))
		{
			MIS_SearchForDiego = LOG_RUNNING;
		};
	};
};

func void Bookstand_Milten_01_S1()
{
	if(C_NpcIsHero(self))
	{
		nDocID = Doc_CreateMap();
		Doc_SetPages(nDocID,1);
		Doc_SetPage(nDocID,0,"Map_OldWorld.tga",TRUE);
		Doc_SetLevel(nDocID,"OldWorld\OldWorld.zen");
		Doc_SetLevelCoords(nDocID,-78500,47500,54000,-53000);
		Doc_Show(nDocID);
	};
};

func void Bookstand_Engor_01_S1()
{
	if(C_NpcIsHero(self))
	{
		nDocID = Doc_Create();
		Doc_SetPages(nDocID,2);
		Doc_SetPage(nDocID,0,"Book_Red_L.tga",0);
		Doc_SetPage(nDocID,1,"Book_Red_R.tga",0);
		Doc_SetFont(nDocID,-1,FONT_Book);
		Doc_SetMargins(nDocID,0,275,20,30,20,1);
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,"Stock");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLines(nDocID,0,"We found some stuff - nothing much useable. Remainder as follows:");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLines(nDocID,0,"3 crates of old rags");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLines(nDocID,0,"8 crates of rusty iron");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLines(nDocID,0,"4 ящика с разбитыми доспехами");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLines(nDocID,0,"5 crates of (stinking) leather and pelts");
		Doc_PrintLine(nDocID,0,"");
		Doc_SetMargins(nDocID,-1,30,20,275,20,1);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,"2 crates of pickaxes");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,"3 crates of tools");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,"16 crates of rocks (ore virtually nil)");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,"1 crate of rusty razor blades");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,"4 ящика с разбитой посудой");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,"56 water barrels");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,"1 crate of something swampy (whatever it was, it's rotted)");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLine(nDocID,1,"Engor");
		Doc_Show(nDocID);
	};
};

