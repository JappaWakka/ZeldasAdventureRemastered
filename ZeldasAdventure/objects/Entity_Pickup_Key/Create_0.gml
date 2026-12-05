PathHasEnded = false
path_start(Path_Pickup_Spawn, 2.8, path_action_stop, false)

if x >= 16 * tileWidth && x < 16 * tileWidth + tileWidth &&
y >= 10 * tileHeight && y < 10 * tileHeight + tileHeight
{
	if Register_Registered(Registers.Key_Molluska) = true
	{
		instance_destroy()
	}
}
if x >= 18 * tileWidth && x < 18 * tileWidth + tileWidth &&
y >= 26 * tileHeight && y < 26 * tileHeight + tileHeight
{
	if Register_Registered(Registers.Key_Vire) = true
	{
		instance_destroy()
	}
}