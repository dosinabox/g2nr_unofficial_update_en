
var int Animals_1_permanent;
var int Animals_2_permanent;
var int Animals_3_permanent;

func void Use_BookstandAnimals1_S1()
{
	if(C_NpcIsHero(self))
	{
		nDocID = Doc_Create();
		Doc_SetPages(nDocID,2);
		Doc_SetPage(nDocID,0,"Book_Wood_L.tga",0);
		Doc_SetPage(nDocID,1,"Book_Wood_R.tga",0);
		Doc_SetFont(nDocID,-1,FONT_Book);
		Doc_SetMargins(nDocID,0,275,20,30,20,1);
		Doc_PrintLine(nDocID,0,"Hunt and Prey");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLines(nDocID,0,"С каждого зверя или животного можно получить трофеи, приумножающие славу и богатство опытного охотника.");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLines(nDocID,0,"Опытный охотник знает все о трофеях жертвы и их добыче.");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,"Extract Teeth");
		Doc_PrintLines(nDocID,0,"Зубы - оружие многих зверей и животных. Если вы знаете, как изъять их, то волков, снепперов, мракорисов, болотных акул и троллей можно считать лучшими целями.");
		Doc_SetMargins(nDocID,-1,30,20,275,20,1);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLine(nDocID,1,"Skinning");
		Doc_PrintLines(nDocID,1,"Талантливые и опытные охотники высоко ценятся, у них всегда много шкур - например, овец, волков и мракорисов.");
		Doc_PrintLines(nDocID,1,"Очень опытные охотники также могут снимать кожу с болотных акул и различных рептилий.");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLine(nDocID,1,"Extract Claws");
		Doc_PrintLines(nDocID,1,"Это искусство применимо ко всем типам ящеров, снепперам, луркерам и мракорисам.");
		Doc_Show(nDocID);
		if(Animals_1_permanent == FALSE)
		{
			B_GivePlayerXP(XP_Bookstand);
			Animals_1_permanent = TRUE;
		};
	};
};

func void Use_BookstandAnimals2_S1()
{
	if(C_NpcIsHero(self))
	{
		nDocID = Doc_Create();
		Doc_SetPages(nDocID,2);
		Doc_SetPage(nDocID,0,"Book_Wood_L.tga",0);
		Doc_SetPage(nDocID,1,"Book_Wood_R.tga",0);
		Doc_SetFont(nDocID,-1,FONT_Book);
		Doc_SetMargins(nDocID,0,275,20,30,20,1);
		Doc_PrintLine(nDocID,0,"Hunt and Prey");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLines(nDocID,0,"С каждого зверя или животного можно получить трофеи, приумножающие славу и богатство опытного охотника.");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,"Bloodflies");
		Doc_PrintLines(nDocID,0,"Чтобы выпотрошить этих летающих дьяволов, необходимо обладать двумя навыками: у них можно вырезать крылья и жала.");
		Doc_PrintLines(nDocID,0,"Both arts should be used by experienced hunters to claim their trophies.");
		Doc_SetMargins(nDocID,-1,30,20,275,20,1);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,"Полевые хищники и краулеры атакуют при помощи мандибул. Мандибулы краулеров особенно ценятся, так как они содержат железы, повышающие магическую силу.");
		Doc_PrintLines(nDocID,1,"However, it should be used sparingly, as the human body ceases to react to it over time.");
		Doc_PrintLines(nDocID,1,"Панцири краулеров также весьма популярны. Из них можно изготавливать доспехи.");
		Doc_Show(nDocID);
		if(Animals_2_permanent == FALSE)
		{
			B_GivePlayerXP(XP_Bookstand);
			Animals_2_permanent = TRUE;
		};
	};
};

func void Use_BookstandAnimals3_S1()
{
	if(C_NpcIsHero(self))
	{
		nDocID = Doc_Create();
		Doc_SetPages(nDocID,2);
		Doc_SetPage(nDocID,0,"Book_Wood_L.tga",0);
		Doc_SetPage(nDocID,1,"Book_Wood_R.tga",0);
		Doc_SetFont(nDocID,-1,FONT_Book);
		Doc_SetMargins(nDocID,0,275,20,30,20,1);
		Doc_PrintLine(nDocID,0,"Hunt and Prey");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLines(nDocID,0,"С каждого зверя или животного можно получить трофеи, приумножающие славу и богатство опытного охотника.");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,"Fire Lizard");
		Doc_PrintLines(nDocID,0,"This beast is a lizard, but it can spit fire that will kill anyone venturing within a few paces of it.");
		Doc_PrintLines(nDocID,0,"Only those who have protection from fire can fight these beasts and take their valued tongues.");
		Doc_SetMargins(nDocID,-1,30,20,275,20,1);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLine(nDocID,1,"Shadowbeast");
		Doc_PrintLines(nDocID,1,"The shadowbeast is an ancient loner and lives hidden in the woods.");
		Doc_PrintLines(nDocID,1,"There are very few of these creatures left, therefore they are no danger to humans unless they venture into their hunting grounds.");
		Doc_PrintLines(nDocID,1,"The horn on a shadowbeast's head is regarded as a valuable hunting trophy. A hunter must learn how to remove it properly");
		Doc_PrintLines(nDocID,1,"in order to claim this prize.");
		Doc_Show(nDocID);
		if(Animals_3_permanent == FALSE)
		{
			B_GivePlayerXP(XP_Bookstand);
			Animals_3_permanent = TRUE;
		};
	};
};

