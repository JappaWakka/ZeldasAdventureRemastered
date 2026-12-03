if IsPlayerOnSameTile() = true
{
	if Register_Registered(Registers.Pasquinade_Defeated) = true
	{
		instance_destroy()
	}
	
	if Register_Registered(Registers.Pasquinade_WelcomeMyLovely) = false and global.FadeAlpha < 64
	{
		if global.CurrentDialogue_Asset = Dialog_None
		{
			global.CurrentDialogue_Asset = Dialog_ShrineOfIllusion_24_Pasquinade_WelcomeMyLovely
			global.CurrentDialogue_ID = audio_play_sound(global.CurrentDialogue_Asset,500,false)
			Register_Add(Registers.Pasquinade_WelcomeMyLovely,true)
		}
		
	}
		
	if global.CurrentDialogue_Asset != Dialog_None
	{
		if IsMenuVisible() = false
		{
			if audio_is_paused(global.CurrentDialogue_ID) = true
			{
				audio_resume_sound(global.CurrentDialogue_ID)
			}
			var AudioPosition = audio_sound_get_track_position(global.CurrentDialogue_ID)
			if global.CurrentDialogue_Asset = Dialog_ShrineOfIllusion_24_Pasquinade_WelcomeMyLovely
			{
				global.Subtitle = Subtitle_ShrineOfIllusion_24_Pasquinade_WelcomeMyLovely(AudioPosition)
			}
			
		}
		else
		{
			if audio_is_paused(global.CurrentDialogue_ID) = false
			{
				audio_pause_sound(global.CurrentDialogue_ID)
			}
			global.Subtitle = ""
		}
	}
	else
	{
		if Register_Registered(Registers.Pasquinade_WelcomeMyLovely) = true
		{
			global.SwitchTracks = true
			instance_destroy()
		}
	}
}