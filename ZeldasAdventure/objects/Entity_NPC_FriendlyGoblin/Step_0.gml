if IsPlayerOnSameTile(true,false) = false
{
	if Item_FindIndex(Spells.Joust,1) <> -1 and global.CameraIsPanning = false
	{
		instance_destroy()
	}
}
