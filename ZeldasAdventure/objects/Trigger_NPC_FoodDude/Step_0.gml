if IsPlayerOnSameTile() = true
{
	if HasUsedDiamond = true and IsMenuVisible(false) = false and FoodDudeCounter != -1
	{
		if global.RemasteredMode = false
		{
			if input_check("action1") = true or input_check("action2") = true
			{
				FoodDudeCounter +=1
			}
		}
		else
		{
			if input_check("action2") = true
			{
				FoodDudeCounter +=1
			}
		}
		if FoodDudeCounter >= 400
		{
			if Register_Registered(Registers.FoodDude) = false and global.FadeAlpha < 64
			{
				if global.CurrentDialogue_Asset = Dialog_None
				{
					global.CurrentDialogue_Asset = Dialog_ForestOfCanvula_22_FoodDude_RadicalDudeTotally
					global.CurrentDialogue_ID = audio_play_sound(global.CurrentDialogue_Asset,500,false)
					instance_create_layer(6 * tileWidth + 168 + 58, 10 * tileHeight + 161 + 56,"NPCs_BelowPlayer",Entity_NPC_FoodDude)
					FoodDudeCounter = -1
				}
				
			}
		}
	}
	
		
	if global.CurrentDialogue_Asset != Dialog_None
	{
		if IsMenuVisible() = false
		{
			var AudioPosition = audio_sound_get_track_position(global.CurrentDialogue_ID)
			if global.CurrentDialogue_Asset = Dialog_ForestOfCanvula_22_FoodDude_RadicalDudeTotally
			{
				global.Subtitle = Subtitle_ForestOfCanvula_22_FoodDude_RadicalDudeTotally(AudioPosition)
			}
			
		}
	}
	if IsMenuVisible(false) = false and FoodDudeCounter = -1 and instance_exists(Entity_NPC_FoodDude) = false
	{
		Register_Add(Registers.FoodDude)
		instance_destroy()
	}
}
else
{
	if IsMenuVisible(false) = false and FoodDudeCounter != -1
	{
		FoodDudeCounter = 0
		HasUsedDiamond = false
	}
}