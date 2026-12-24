function UseTreasure_Diamond()
{
	if global.CurrentTile.x = 6 && global.CurrentTile.y = 10 and Register_Registered(Registers.FoodDude) = false
	{
		Trigger_NPC_FoodDude.HasUsedDiamond = true
	}
	else
	{
		if global.CurrentRubies < 999
		{
			AddRubies(999)
			Item_Remove(Treasures.Diamond,0);
			if global.RemasteredMode = true
			{
				global.CurrentTreasure = -1
			}
			else
			{
				global.CurrentItem[1] = -1
			}
		}
		else
		{
			audio_play_sound_relative(SFX_Use_Error,100,false)
		}
	}
	
}