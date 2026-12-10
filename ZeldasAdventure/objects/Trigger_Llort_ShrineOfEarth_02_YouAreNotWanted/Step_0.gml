if IsPlayerOnSameTile() = true
{
	if Register_Registered(Registers.Llort_YouAreNotWanted) = false and global.FadeAlpha < 64
	{
		if global.CurrentDialogue_Asset = Dialog_None
		{
			global.CurrentDialogue_Asset = Dialog_ShrineOfEarth_02_Llort_YouAreNotWanted
			global.CurrentDialogue_ID = audio_play_sound(global.CurrentDialogue_Asset,500,false)
			Register_Add(Registers.Llort_YouAreNotWanted,true)
		}
		
	}
			
	if global.CurrentDialogue_Asset != Dialog_None
	{
		if IsMenuVisible() = false
		{
			var AudioPosition = audio_sound_get_track_position(global.CurrentDialogue_ID)
			if global.CurrentDialogue_Asset = Dialog_ShrineOfEarth_02_Llort_YouAreNotWanted
			{
				global.Subtitle = Subtitle_ShrineOfEarth_02_Llort_YouAreNotWanted(AudioPosition)
			}
			
		}
	}
}