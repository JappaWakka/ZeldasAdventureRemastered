if Item_FindValue(CelestialSigns.Illusion,2) <> -1
{
	instance_destroy()
}

if IsMenuVisible(false) = false
{
	if global.RemasteredMode = true
	{
		visible = true
	}
	else
	{
		if global.CameraIsPanning = true or IsPlayerOnSameTile_EnemyOrNPC() = false
		{
			visible = false
		}
		else
		{
			visible = true
		}
	}
}
else
{
	visible = false
}