if IsPlayerOnSameTile() = true and Register_Registered(Registers.Llort_Defeated) = false and global.PlayerIsDead = false
{
	
	if Register_Registered(Registers.Shurmak_EvilsOfGreed) = false and global.FadeAlpha < 64
	{
		if global.CurrentDialogue_Asset = Dialog_None
		{
			global.CurrentDialogue_Asset = Dialog_ShrineOfEarth_01_Shurmak_EvilsOfGreed
			global.CurrentDialogue_ID = audio_play_sound(global.CurrentDialogue_Asset,500,false)
			Register_Add(Registers.Shurmak_EvilsOfGreed,true)
		}
		
	}
		
	if global.CurrentDialogue_Asset != Dialog_None
	{
		if IsMenuVisible() = false
		{
			var AudioPosition = audio_sound_get_track_position(global.CurrentDialogue_ID)
			if global.CurrentDialogue_Asset = Dialog_ShrineOfEarth_01_Shurmak_EvilsOfGreed
			{
				global.Subtitle = Subtitle_ShrineOfEarth_01_Shurmak_EvilsOfGreed(AudioPosition)
			}
			
		}
	}
	else
	{
		if Register_Registered(Registers.Shurmak_EvilsOfGreed) = true
		{
			global.SwitchTracks = true
			instance_destroy()
		}
	}
}