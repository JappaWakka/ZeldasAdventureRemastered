if IsPlayerOnSameTile() = true
{
	if Register_Registered(Registers.WimbichSmithy_Intro) = false
	{
		global.CurrentDialogue_Asset = Dialog_GreatWimbich_Smithy_WhoGoesThere
		global.CurrentDialogue_ID = audio_play_sound_relative(global.CurrentDialogue_Asset,500,false)
		
		if global.RemasteredMode = false
		{
			Register_Add(Registers.WimbichSmithy_Intro,true)
		}
		else
		{
			Register_Add(Registers.WimbichSmithy_Intro)
		}
	}
	else
	{
		if global.RemasteredMode = true and Register_Registered(Registers.LeftSmithy) = true
		{
			if Item_FindIndex(Treasures.Candle,0) = -1
			{
				if Register_Registered(Registers.WimbichSmithy_ChooseItemAndHurry) = false
				{
					global.CurrentDialogue_Asset = Dialog_GreatWimbich_Smithy_ChooseItemAndHurry
					global.CurrentDialogue_ID = audio_play_sound_relative(global.CurrentDialogue_Asset,500,false)
					Register_Add(Registers.WimbichSmithy_ChooseItemAndHurry,true)
				}
			}
			Register_Remove(Registers.LeftSmithy)
		}
	}
	
	if global.CurrentDialogue_Asset != Dialog_None
	{
		if IsMenuVisible() = false
		{
			var AudioPosition = audio_sound_get_track_position(global.CurrentDialogue_ID)
			if global.CurrentDialogue_Asset = Dialog_GreatWimbich_Smithy_WhoGoesThere
			{
				global.Subtitle = Subtitle_GreatWimbich_Smithy_WhoGoesThere(AudioPosition)
			}
			if global.CurrentDialogue_Asset = Dialog_GreatWimbich_Smithy_ChooseItemAndHurry
			{
				global.Subtitle = Subtitle_GreatWimbich_Smithy_ChooseItemAndHurry(AudioPosition)
			}
			if global.CurrentDialogue_Asset = Dialog_GreatWimbich_Smithy_CongratsOnFindingCoal
			{
				global.Subtitle = Subtitle_GreatWimbich_Smithy_CongratsOnFindingCoal(AudioPosition)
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
}
else
{
	if Register_Registered(Registers.WimbichSmithy_Intro) = true
	{
		Register_Add(Registers.LeftSmithy)
	}
}