if x >= 18 * tileWidth && x < 18 * tileWidth + tileWidth &&
y >= 26 * tileHeight && y < 26 * tileHeight + tileHeight
{
	if Register_Registered(Registers.Key_Vire) = true
	instance_destroy()
}
if x >= 16 * tileWidth && x < 16 * tileWidth + tileWidth &&
y >= 10 * tileHeight && y < 10 * tileHeight + tileHeight
{
	if Register_Registered(Registers.Key_Molluska) = true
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
