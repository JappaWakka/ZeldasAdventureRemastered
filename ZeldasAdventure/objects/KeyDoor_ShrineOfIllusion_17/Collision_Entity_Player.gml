if Register_Registered(Registers.KeyDoor_17) = false and global.CurrentKeys > 0
{
	if global.CurrentKeys > 0
	{
		if global.RemasteredMode = true
		{
			audio_play_sound_relative_toplayer(SFX_Pickup_Ruby,999,false)
		}
		global.CurrentKeys -=1
		Register_Add(Registers.KeyDoor_17)
		instance_destroy()
	}
	else
	{
		audio_play_sound_relative_toplayer(SFX_Use_Error,999,false)
	}
}