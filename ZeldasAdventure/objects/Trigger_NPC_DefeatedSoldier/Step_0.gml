if IsPlayerOnSameTile() = true
{
	if Register_Registered(Registers.DefeatedSoldier) = false
	{
		if global.CurrentDialogue_Asset = Dialog_None and place_meeting(x,y,Entity_Player)
		{
			global.CurrentDialogue_Asset = Dialog_PlainOfAndor_MobilinsHeadInn_DefeatedSoldier
			global.CurrentDialogue_ID = audio_play_sound_relative_toentity(Entity_NPC_DefeatedSoldier, global.CurrentDialogue_Asset,500,false)
			Register_Add(Registers.DefeatedSoldier)
		}
		
	}
	if global.CurrentDialogue_Asset != Dialog_None
	{
		if IsMenuVisible() = false
		{
			var AudioPosition = audio_sound_get_track_position(global.CurrentDialogue_ID)
			if global.CurrentDialogue_Asset = Dialog_PlainOfAndor_MobilinsHeadInn_DefeatedSoldier
			{
				global.Subtitle = Subtitle_PlainOfAndor_MobilinsHeadInn_DefeatedSoldier(AudioPosition)
			}
			
		}
	}
}