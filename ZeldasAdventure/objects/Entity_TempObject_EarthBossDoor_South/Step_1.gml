///@description Boss Barrier NPC Step Event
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
