func void B_Check_Version()
{
	if(FIX_VERSION_SAVE < LEAST_SUPPORTED)
	{
		Hlp_MessageBox("Save file not supported!
Please start a new game or revert the scripts to the previous version:
- delete: scriptpatch_en.mod
- rename: scriptpatch_en_v26.mod -> scriptpatch_en.mod");
		ExitGame();
	}
	else if(C_SaveFileIsOutdated())
	{
		B_SyncItemsToSteal();
	};
};
