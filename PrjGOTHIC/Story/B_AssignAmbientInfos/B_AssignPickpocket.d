
func string B_BuildPickpocketString()
{
	var string text;
	text = "(it would be ";
	if(self.aivar[AIV_DexToSteal] <= 20)
	{
		text = ConcatStrings(text,"child's play");
	}
	else if(self.aivar[AIV_DexToSteal] <= 40)
	{
		text = ConcatStrings(text,"simple");
	}
	else if(self.aivar[AIV_DexToSteal] <= 60)
	{
		text = ConcatStrings(text,"risky");
	}
	else if(self.aivar[AIV_DexToSteal] <= 80)
	{
		text = ConcatStrings(text,"difficult");
	}
	else if(self.aivar[AIV_DexToSteal] <= 100)
	{
		text = ConcatStrings(text,"damn difficult");
	}
	else
	{
		text = ConcatStrings(text,"nearly impossible");
	};
	text = ConcatStrings(text," to steal ");
	if(self.aivar[AIV_Gender] == FEMALE)
	{
		text = ConcatStrings(text,"her ");
	}
	else
	{
		text = ConcatStrings(text,"his ");
	};
	Npc_GetInvItem(self,self.aivar[AIV_ItemToSteal]);
	if(Hlp_StrCmp(item.name,NAME_Amulett))
	{
		text = ConcatStrings(text,"amulet");
	}
	else if(Hlp_StrCmp(item.name,NAME_Key) || (self.aivar[AIV_HiddenTradeItem] != 0))
	{
		text = ConcatStrings(text,"key");
	}
	else if(Hlp_StrCmp(item.name,NAME_Trank))
	{
		text = ConcatStrings(text,"potion");
	}
	else if(Hlp_StrCmp(item.name,NAME_InnosStatue))
	{
		text = ConcatStrings(text,"statuette");
	}
	else if(Hlp_StrCmp(item.name,NAME_Spruchrolle))
	{
		text = ConcatStrings(text,"scroll");
	}
	else if(Hlp_IsItem(item,ItMi_Nugget))
	{
		text = ConcatStrings(text,"lump of ore");
	}
	else if(Hlp_IsItem(item,ItWr_Map_OldWorld))
	{
		text = ConcatStrings(text,"map");
	}
	else if(Hlp_IsItem(item,ItWr_Schuldenbuch) || Hlp_IsItem(item,ItWr_CorneliusTagebuch_MIS))
	{
		text = ConcatStrings(text,"book");
	}
	else if(Hlp_IsItem(item,ItWr_Manowar))
	{
		text = ConcatStrings(text,"document");
	}
	else if(Hlp_IsItem(item,ItMi_ArrowPack))
	{
		text = ConcatStrings(text,"quiver");
	}
	else if(Hlp_IsItem(item,ItMi_SilverRing))
	{
		text = ConcatStrings(text,"ring");
	}
	else
	{
		text = ConcatStrings(text,"purse");
	};
	text = ConcatStrings(text,")");
	return text;
};

instance DIA_Pickpocket(C_Info)
{
	nr = 998;
	condition = DIA_Pickpocket_Condition;
	information = DIA_Pickpocket_Info;
	permanent = TRUE;
	description = DIALOG_PICKPOCKET;
};


func int DIA_Pickpocket_Condition()
{
	if(C_CanStealFromNpc())
	{
		DIA_Pickpocket.description = B_BuildPickpocketString();
		return TRUE;
	};
};

func void DIA_Pickpocket_Info()
{
	Info_ClearChoices(DIA_Pickpocket);
	Info_AddChoice(DIA_Pickpocket,Dialog_Back,DIA_Pickpocket_BACK);
	Info_AddChoice(DIA_Pickpocket,DIALOG_PICKPOCKET,DIA_Pickpocket_DoIt);
};

func void DIA_Pickpocket_DoIt()
{
	B_StealItem();
	Info_ClearChoices(DIA_Pickpocket);
};

func void DIA_Pickpocket_BACK()
{
	Info_ClearChoices(DIA_Pickpocket);
};

func void B_AssignPickpocket(var C_Npc slf)
{
	DIA_Pickpocket.npc = Hlp_GetInstanceID(slf);
};

