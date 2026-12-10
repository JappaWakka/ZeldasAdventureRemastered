if IsPlayerOnSameTile() = true and global.CameraIsPanning = false
{
	if Register_Registered(Registers.TreasureChest) = false and Item_FindIndex(Spells.JadeRing,1) = -1
	{
		if instance_exists(Entity_Pickup_JadeRing) = false
		{
			global.CurrentDialogue_Asset = Dialog_ShrineOfEarth_08_TreasureChest_WhatDoWeHaveHere
			global.CurrentDialogue_ID = audio_play_sound_relative(global.CurrentDialogue_Asset,500,false)
			Register_Add(Registers.TreasureChest,true)
		}
		
	}
		
	if global.CurrentDialogue_Asset != Dialog_None
	{
		if IsMenuVisible() = false
		{
			var AudioPosition = audio_sound_get_track_position(global.CurrentDialogue_ID)
			if global.CurrentDialogue_Asset = Dialog_ShrineOfEarth_08_TreasureChest_WhatDoWeHaveHere
			{
				global.Subtitle = Subtitle_ShrineOfEarth_08_TreasureChest_WhatDoWeHaveHere(AudioPosition)
			}
		}
	}
	else
	{
		if Register_Registered(Registers.TreasureChest) = true
		{
			if instance_exists(Entity_Pickup_JadeRing) = false and Item_FindIndex(Spells.JadeRing,1) = -1
			{
				instance_create_layer(4020,9268,"Items_BelowForeground",Entity_Pickup_JadeRing)
			}
		}
	}
}
else
{
	if Item_FindIndex(Spells.JadeRing,1) <> -1 and IsPlayerOnSameTile(true,false) = false and global.CameraIsPanning = false
	{
		instance_destroy()
	}
}
