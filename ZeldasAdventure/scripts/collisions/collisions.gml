function collisions(x_target,y_target)
{
	var FreeToMove = true
	////Solid Objects
	if place_meeting(x_target, y_target, Parent_Solid)
	{
		FreeToMove = false
	}
	
	////Objects that only Projectiles can pass through
	if place_meeting(x_target, y_target, Parent_ProjectilesCanPass)
	{
		FreeToMove = false
	}
	
	//Red Boots
	if Item_FindIndex(Treasures.RedBoots,0) = -1
	{
		if place_meeting(x_target, y_target, Parent_UseItem_RedBoots)
		{
			FreeToMove = false
		}
	}
	
	//Fairy Fountains
	if place_meeting(x_target, y_target, Parent_FairyFountain)
	{
		FreeToMove = false
		with Parent_FairyFountain
		{
			if IsPlayerOnSameTile()
			{
				Trigger_Start = true
				
				if global.CurrentHealth = global.MaxHealth and
				CanPlayErrorSound = true and global.CanControlPlayer = true
				{
					audio_play_sound_relative_toplayer(SFX_Use_Error,999,false)
					CanPlayErrorSound = false
					alarm_set(0,60)
				}
			}
		}
	}
	
	return FreeToMove
}