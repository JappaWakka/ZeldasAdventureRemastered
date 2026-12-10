if IsPlayerOnSameTile() = true
{
	if Register_Registered(Registers.Shurmak_Introduction) = false
	{
		if global.CurrentDialogue_Asset = Dialog_None
		{
			global.CurrentDialogue_Asset = Dialog_VisionHenge_04_Shurmak_Introduction
			global.CurrentDialogue_ID = audio_play_sound(global.CurrentDialogue_Asset,500,false)
			Register_Add(Registers.Shurmak_Introduction)
		}
		
	}
	
	if global.CurrentDialogue_Asset != Dialog_None
	{
		if IsMenuVisible() = false
		{
			var AudioPosition = audio_sound_get_track_position(global.CurrentDialogue_ID)
			if global.CurrentDialogue_Asset = Dialog_VisionHenge_04_Shurmak_Introduction
			{
				global.Subtitle = Subtitle_VisionHenge_04_Shurmak_Introduction(AudioPosition)
			}
			
		}
	}
}