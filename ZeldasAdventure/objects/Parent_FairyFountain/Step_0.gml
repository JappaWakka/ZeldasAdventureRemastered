if IsPlayerOnSameTile() = true
{
	if global.CurrentHealth = global.MaxHealth and CanPlayErrorSound = true and
	place_meeting(x,y,Entity_Collision_Player) and global.CanControlPlayer = true
	{
		audio_play_sound_relative_toplayer(SFX_Use_Error,999,false)
		CanPlayErrorSound = false
		alarm_set(0,60)
	}
	if HealingPlayer = true
	{
		if global.CurrentHealth < global.MaxHealth
		{
			global.CanControlPlayer = false
		}
		else
		{
			global.CanControlPlayer = true
			HealingPlayer = false
			CanPlayErrorSound = false
			alarm_set(0,60)
		}
	}
	
	if timeline_position > timeline_max_moment(timeline_index)
	{
		global.CanControlPlayer = true
		Trigger_End = true
	    timeline_running = false
		timeline_position = 0
	}
	else
	{
		if Trigger_Start = true and Trigger_End = false and timeline_running = false
		{
			HealingPlayer = true
			audio_play_sound_relative_toplayer(SFX_FillHearts,999,false)
			FillHP(false,false,true)
			timeline_running = true
		}
	}
}
else
{
	Trigger_Start = false
	Trigger_End = false
	timeline_position = 0
	timeline_running = false
}