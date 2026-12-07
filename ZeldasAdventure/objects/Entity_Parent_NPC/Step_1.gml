///@description NPC Begin Step Event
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

if IsPlayerOnSameTile_EnemyOrNPC() = true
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
	if IsMenuVisible() = false
	{
		CanContinue = false;
		FrameIndex = 0;
		if NPCState = NPCStates.StopPath
		{
			NPCState = NPCStates.Idle
		}
		x = OriginX;
		y = OriginY;
		image_index = 0;
		direction = 90;
	}
	if EnableAnimationAlarm = true and Animating = false
	{
		Animating = true
	}
	image_speed = 0
}
