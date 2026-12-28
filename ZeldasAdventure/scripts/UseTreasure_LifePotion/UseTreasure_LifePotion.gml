function UseTreasure_LifePotion()
{
	if global.RemasteredMode = false
	{
		Obj_GameManager.HealingPlayer = true
		FillHP(true)
		Item_Remove(Treasures.LifePotion,0);
		global.CurrentItem[1] = -1
		
	}
	else
	{
		if global.CurrentHealth < global.MaxHealth
		{
			Obj_GameManager.HealingPlayer = true
			FillHP(false)
			audio_play_sound_relative_toplayer(SFX_FillHearts,999,false)
			
			Item_Remove(Treasures.LifePotion,0);
			global.CurrentTreasure = -1
		}
		else
		{
			audio_play_sound_relative(SFX_Use_Error,100,false)
		}
	}
							
}