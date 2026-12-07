///@description Solid NPC Begin Step Event
if global.RemasteredMode = true
{
	visible = true
}
else
{
	if global.CameraIsPanning = true or IsPlayerOnSameTile() = false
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
	if Animating = true and IsMenuVisible() = false
	{
		image_speed = d(ImageSpeed)
	}
	else
	{
		image_index = 0
		image_speed = 0
	}
	
}
else
{
	Animating = true
	image_speed = 0
	image_index = 0
}
