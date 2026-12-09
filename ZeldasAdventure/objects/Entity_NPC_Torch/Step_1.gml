///@description Torch NPC Step Event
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
if IsPlayerOnSameTile() = true
{
	if Animating = true
	{
		image_speed = d(ImageSpeed)
	}
	else
	{
		image_index = choose(0,1,2)
		image_speed = 0
	}
	
}
else
{
	Animating = true
	image_speed = 0
	image_index = 0
}
