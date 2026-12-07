///@description Path NPC Begin Step Event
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
		if NPCState = NPCStates.StopPath
		{
			NPCState = NPCStates.Idle
		}
		if StartSprite != noone
		{
			sprite_index = StartSprite
		}
	}
	if EnableAnimationAlarm = true and Animating = false
	{
		Animating = true
	}
	image_speed = 0
	if global.RemasteredMode = false
	{
		visible = false
	}
}
