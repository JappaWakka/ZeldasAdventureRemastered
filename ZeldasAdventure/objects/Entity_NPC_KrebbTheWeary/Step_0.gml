if IsPlayerOnSameTile_EnemyOrNPC() = false
{
	if Item_FindIndex(Spells.Dagger,1) <> -1 and IsPlayerOnSameTile(true,false) = false and global.CameraIsPanning = false
	{
		instance_destroy()
	}	
}
