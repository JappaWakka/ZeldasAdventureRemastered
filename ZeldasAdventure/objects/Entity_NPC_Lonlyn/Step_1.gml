///@description Lonlyn NPC Begin Step Event
if IsMenuVisible(false) = false
{
	if global.RemasteredMode = true and Register_Registered(Registers.Gwynla_YouLookTiredMyLady) = true and Item_FindIndex(Spells.Noise,1) <> -1 and instance_exists(Entity_NPC_Gwynla) = 0 and IsPlayerOnSameTile(true,false) = false
	{
		visible = true
	}
	else
	{
		if global.CameraIsPanning = true or IsPlayerOnSameTile_EnemyOrNPC() = false
		{
			visible = false
		}
		else if Register_Registered(Registers.Gwynla_YouLookTiredMyLady) = true and Item_FindIndex(Spells.Noise,1) <> -1 and instance_exists(Entity_NPC_Gwynla) = 0 and IsPlayerOnSameTile(true,false) = false
		{
			visible = true
		}
	}
}
else
{
	visible = false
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
		if NPCState = NPCStates.StopPath
		{
			NPCState = NPCStates.Idle
		}
		image_index = 0;
		direction = 90;
	}
	if EnableAnimationAlarm = true and Animating = false
	{
		Animating = true
	}
	image_speed = 0
}
