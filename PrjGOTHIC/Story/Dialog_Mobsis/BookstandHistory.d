
var int History_1_permanent;
var int History_2_permanent;
var int History_3_permanent;

func void Use_BookstandHistory1_S1()
{
	if(C_NpcIsHero(self))
	{
		nDocID = Doc_Create();
		Doc_SetPages(nDocID,2);
		Doc_SetPage(nDocID,0,"Book_Red_L.tga",0);
		Doc_SetPage(nDocID,1,"Book_Red_R.tga",0);
		Doc_SetFont(nDocID,-1,FONT_Book);
		Doc_SetMargins(nDocID,0,275,20,30,20,1);
		Doc_PrintLine(nDocID,0,"The Way of Battle");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLines(nDocID,0,"The best defense is a good offense, at least against anything non-human. It's useless to parry animals' or monsters' attacks.");
		Doc_PrintLines(nDocID,0,"It's better to keep the foe at bay with well-aimed blows and then launch a surprise combination attack.");
		Doc_SetMargins(nDocID,-1,30,20,275,20,1);
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLine(nDocID,1,"");
		Doc_PrintLines(nDocID,1,"Of course, only experienced fighters can combine their moves. If you become a master in the art of battle, you can even use several combinations.");
		Doc_Show(nDocID);
		if(History_1_permanent == FALSE)
		{
			B_GivePlayerXP(XP_Bookstand);
			History_1_permanent = TRUE;
		};
	};
};

func void Use_BookstandHistory2_S1()
{
	if(C_NpcIsHero(self))
	{
		nDocID = Doc_Create();
		Doc_SetPages(nDocID,2);
		Doc_SetPage(nDocID,0,"Book_Red_L.tga",0);
		Doc_SetPage(nDocID,1,"Book_Red_R.tga",0);
		Doc_SetFont(nDocID,-1,FONT_Book);
		Doc_SetMargins(nDocID,0,275,20,30,20,1);
		Doc_PrintLine(nDocID,0,"The Island");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLines(nDocID,0,"The harbor city of Khorinis lies on an island off the coast of the Kingdom Myrtana.");
		Doc_PrintLines(nDocID,0,"Этот остров известен, прежде всего, своей Долиной Рудников. О ней ходят разные слухи, много лет она была закрыта магическим барьером и служила тюрьмой для всех осужденных королевства.");
		Doc_PrintLines(nDocID,0,"Таким образом, эта долина стала тюремной колонией, где каторжники глубоко под землей добывали магическую руду.");
		Doc_SetMargins(nDocID,-1,30,20,275,20,1);
		Doc_PrintLines(nDocID,1,"Неподалеку от Хориниса находятся несколько ферм, где крестьяне на плодородной почве выращивают пшеницу и репу, а также разводят овец. Уже многие поколения самая большая ферма принадлежит лендлорду, который сдает в аренду прилежащие земли другим фермерам.");
		Doc_PrintLines(nDocID,1,"В центре острова находится древний монастырь Инноса, возглавляемый магами Огня. Они проводят там исследования в области магии и алхимии, а также делают неплохое вино.");
		Doc_Show(nDocID);
		if(History_2_permanent == FALSE)
		{
			B_GivePlayerXP(XP_Bookstand);
			History_2_permanent = TRUE;
		};
	};
};

func void Use_BookstandHistory3_S1()
{
	if(C_NpcIsHero(self))
	{
		nDocID = Doc_Create();
		Doc_SetPages(nDocID,2);
		Doc_SetPage(nDocID,0,"Book_Red_L.tga",0);
		Doc_SetPage(nDocID,1,"Book_Red_R.tga",0);
		Doc_SetFont(nDocID,-1,FONT_Book);
		Doc_SetMargins(nDocID,0,275,20,30,20,1);
		Doc_PrintLine(nDocID,0,"The Law of the Island");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLines(nDocID,0,"Wherever men come together, ways must be found to keep the peace - be it in the monastery, the city or on the landowner's farm.");
		Doc_PrintLines(nDocID,0,"Любое преступление против сообщества подлежит наказанию. Сообщество запрещает нападать на других, а также ввязываться в уже идущую схватку.");
		Doc_PrintLines(nDocID,0,"Воровство также подлежит наказанию. Кроме того, под защитой закона также находятся священные животные - овцы.");
		Doc_SetMargins(nDocID,-1,30,20,275,20,1);
		Doc_PrintLines(nDocID,1,"Если кто-либо ударит другого или убьет его, правосудие обычно вершится на месте. Чтобы избежать подобной судьбы, виновный должен заплатить высокий штраф.");
		Doc_PrintLines(nDocID,1,"Во всех местах скопления народа спокойствие поддерживают судьи. До них доходят сведения обо всех преступлениях, и в их обязанность входит вынесение приговора и восстановление порядка. Жертвы или свидетели обязаны сообщить о преступлении властям.");
		Doc_Show(nDocID);
		if(History_3_permanent == FALSE)
		{
			B_GivePlayerXP(XP_Bookstand);
			History_3_permanent = TRUE;
		};
	};
};

func void Use_BookstandKaserne_S1()
{
	if(C_NpcIsHero(self))
	{
		nDocID = Doc_Create();
		Doc_SetPages(nDocID,2);
		Doc_SetPage(nDocID,0,"Book_Red_L.tga",0);
		Doc_SetPage(nDocID,1,"Book_Red_R.tga",0);
		Doc_SetFont(nDocID,-1,FONT_Book);
		Doc_SetMargins(nDocID,0,275,20,30,20,1);
		Doc_PrintLine(nDocID,0,"Дежурства");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLines(nDocID,0,"Пабло:");
		Doc_PrintLines(nDocID,0,"рыночная площадь (вечер)");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLines(nDocID,0,"Рагнар:");
		Doc_PrintLines(nDocID,0,"площадь правосудия (день)");
		Doc_PrintLine(nDocID,0,"");
		Doc_PrintLines(nDocID,0,"Мика:");
		Doc_PrintLines(nDocID,0,"восточные ворота (день)");
		if(RickReturnedToCity == TRUE)
		{
			Doc_PrintLine(nDocID,0,"");
			Doc_PrintLines(nDocID,0,"Рик:");
			Doc_PrintLines(nDocID,0,"казармы (ночь)");
		};
		if(RumboldReturnedToCity == TRUE)
		{
			Doc_PrintLine(nDocID,0,"");
			Doc_PrintLines(nDocID,0,"Румболд:");
			Doc_PrintLines(nDocID,0,"южные ворота (ночь)");
		};
		Doc_SetMargins(nDocID,-1,30,20,275,20,1);
		Doc_PrintLine(nDocID,1,"");
		Doc_Show(nDocID);
	};
};

