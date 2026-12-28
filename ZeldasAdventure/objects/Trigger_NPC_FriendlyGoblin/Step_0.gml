if IsPlayerOnSameTile() = true
{
	if Item_FindIndex(Spells.Joust,1) = -1
	{
		if global.FadeAlpha = 0
		{
			if Register_Registered(Registers.FriendlyGoblin_GiveJoust) = false
			{
				if HasTalked = false
				{
					if global.CurrentDialogue_Asset = Dialog_None
					{
						global.CurrentDialogue_Asset = Dialog_ForestOfCanvula_16_FriendlyGoblin_GiveJoust
						global.CurrentDialogue_ID = audio_play_sound_relative_toentity(Entity_NPC_SirBasil,global.CurrentDialogue_Asset,500,false)
						HasTalked = true
					}
				}
			}
			else if Item_FindIndex(Spells.Joust,1) = -1 and instance_exists(Entity_Pickup_Joust) = false
			{
				instance_create_layer(2791,2030,"Temporary_AboveForeground",Entity_Pickup_Joust)
			}
		}
	}
		
	if global.CurrentDialogue_Asset != Dialog_None
	{
		if IsMenuVisible() = false
		{
			var AudioPosition = audio_sound_get_track_position(global.CurrentDialogue_ID)
			if global.CurrentDialogue_Asset = Dialog_ForestOfCanvula_16_FriendlyGoblin_GiveJoust
			{
				global.Subtitle = Subtitle_ForestOfCanvula_16_FriendlyGoblin_GiveJoust(AudioPosition)
			}
		}
	}
	else
	{
		if global.FadeAlpha = 0
		{
			if HasTalked = true and Register_Registered(Registers.FriendlyGoblin_GiveJoust) = false
			{
				if Item_FindIndex(Spells.Joust,1) = -1 and instance_exists(Entity_Pickup_Joust) = false
				{
					instance_create_layer(2791,2030,"Temporary_AboveForeground",Entity_Pickup_Joust)
					Register_Add(Registers.FriendlyGoblin_GiveJoust)
				}
			}
			
		}
	}
}
else
{
	if Item_FindIndex(Spells.Joust,1) <> -1
	{
		instance_destroy()
	}
}