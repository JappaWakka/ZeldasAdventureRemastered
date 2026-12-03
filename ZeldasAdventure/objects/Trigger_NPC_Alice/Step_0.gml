if IsPlayerOnSameTile() = true
{
	if global.RemasteredMode = true
	{
		if global.FadeAlpha = 0
		{
			if HasTalked = false
			{
				if AliceDialogue = 0
				{
					if Register_Registered(Registers.Alice_DoneTalking) = false
					{
						if place_meeting(x,y,Entity_Player)
						{
							if global.CurrentDialogue_Asset = Dialog_None
							{
								global.CurrentDialogue_Asset = Dialog_GreatWimbich_Alice_MyGoodness
								global.CurrentDialogue_ID = audio_play_sound_relative_toentity(Entity_NPC_Alice,global.CurrentDialogue_Asset,500,false)
								HasTalked = true
							}
						}
					}
					else
					{
						if global.CurrentDialogue_Asset = Dialog_None and place_meeting(x,y,Entity_Player) and Register_Registered(Registers.Alice_Greeting) = false
						{
							global.CurrentDialogue_Asset = Dialog_GreatWimbich_Alice_RealNice
							global.CurrentDialogue_ID = audio_play_sound_relative_toentity(Entity_NPC_Alice,global.CurrentDialogue_Asset,500,false)
							HasTalked = true
							AliceDialogue = 4
						}
					}
				}
				if Register_Registered(Registers.Alice_DoneTalking) = false
				{
					if AliceDialogue = 1
					{
						if global.CurrentDialogue_Asset = Dialog_None
						{
							global.CurrentDialogue_Asset = Dialog_GreatWimbich_Alice_PeculiarLittleTown
							global.CurrentDialogue_ID = audio_play_sound_relative_toentity(Entity_NPC_Alice,global.CurrentDialogue_Asset,500,false)
							HasTalked = true
						}
					}
					if AliceDialogue = 2
					{
						if global.CurrentDialogue_Asset = Dialog_None
						{
							global.CurrentDialogue_Asset = Dialog_GreatWimbich_Alice_IfYaLikeMusic
							global.CurrentDialogue_ID = audio_play_sound_relative_toentity(Entity_NPC_Alice,global.CurrentDialogue_Asset,500,false)
							HasTalked = true
						}
					}
					if AliceDialogue = 3
					{
						if global.CurrentDialogue_Asset = Dialog_None
						{
							global.CurrentDialogue_Asset = Dialog_GreatWimbich_Alice_NothingMoreToSay
							global.CurrentDialogue_ID = audio_play_sound_relative_toentity(Entity_NPC_Alice,global.CurrentDialogue_Asset,500,false)
							HasTalked = true
						}
					}
				}
			}
			if place_meeting(x,y,Entity_Player) = false
			{
				AliceDialogue = 0
				HasTalked = false
			}
		}
	}
	else
	{
		if global.FadeAlpha = 0 and Register_Registered(Registers.Alice_DoneTalking) = false
		{
			if global.CurrentDialogue_Asset = Dialog_None and place_meeting(x,y,Entity_Player)
			{
				global.CurrentDialogue_Asset = Dialog_GreatWimbich_Alice_PeculiarLittleTown
				global.CurrentDialogue_ID = audio_play_sound_relative_toentity(Entity_NPC_Alice,global.CurrentDialogue_Asset,500,false)
				Register_Add(Registers.Alice_DoneTalking)
				HasTalked = true
			}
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
			if global.CurrentDialogue_Asset = Dialog_GreatWimbich_Alice_MyGoodness
			{
				global.Subtitle = Subtitle_GreatWimbich_Alice_MyGoodness(AudioPosition)
			}
			if global.CurrentDialogue_Asset = Dialog_GreatWimbich_Alice_PeculiarLittleTown
			{
				global.Subtitle = Subtitle_GreatWimbich_Alice_PeculiarLittleTown(AudioPosition)
			}
			if global.CurrentDialogue_Asset = Dialog_GreatWimbich_Alice_IfYaLikeMusic
			{
				global.Subtitle = Subtitle_GreatWimbich_Alice_IfYaLikeMusic(AudioPosition)
			}
			if global.CurrentDialogue_Asset = Dialog_GreatWimbich_Alice_NothingMoreToSay
			{
				global.Subtitle = Subtitle_GreatWimbich_Alice_NothingMoreToSay(AudioPosition)
			}
			if global.CurrentDialogue_Asset = Dialog_GreatWimbich_Alice_RealNice
			{
				global.Subtitle = Subtitle_GreatWimbich_Alice_RealNice(AudioPosition)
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
		if global.RemasteredMode = true and global.FadeAlpha < 64
		{
			if HasTalked = true
			{
				if Register_Registered(Registers.Alice_Greeting) = false
				{
					switch AliceDialogue
					{
						case 0:
							AliceDialogue = 1
							HasTalked = false
							break
						case 1:
							AliceDialogue = 2
							HasTalked = false
							break
						case 2:
							AliceDialogue = 3
							HasTalked = false
							break
						case 3:
							Register_Add(Registers.Alice_DoneTalking)
							break
						case 4:
							Register_Add(Registers.Alice_Greeting,true)
							instance_destroy()
							break
					}
				}
				else
				{
					instance_destroy()
				}
			}
			
		}
		else
		{
			if HasTalked = true
			{
				if Register_Registered(Registers.Alice_DoneTalking) = true and global.FadeAlpha < 64
				{
					instance_destroy()
				}
			}
		}
	}
}
else
{
	HasTalked = false
	AliceDialogue = 0
}