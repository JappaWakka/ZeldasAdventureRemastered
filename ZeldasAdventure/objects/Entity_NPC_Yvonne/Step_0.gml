if IsPlayerOnSameTile(true,false) = false
{
	if global.RemasteredMode = false
	{
		if Item_FindIndex(Treasures.Flute,0) <> -1 and global.CameraIsPanning = false
		{
			instance_destroy()
		}
	}
}
