if IsMenuVisible() = false and global.CameraIsFading = false
{
	if EnemyState != EnemyStates.Damaged
	{
		//Change sprite
		switch direction
		{
			case global.Directions.East :
				sprite_index = Sprite_NPC_ShopkeeperDog_East
				break;
			case global.Directions.South :
				sprite_index = Sprite_NPC_ShopkeeperDog_South
				break;
			case global.Directions.West :
				sprite_index = Sprite_NPC_ShopkeeperDog_West
				break;
			case global.Directions.North :
				sprite_index = Sprite_NPC_ShopkeeperDog_North
				break;
		}
	
		if Script_AggroRange() = true
		{
			if speed = RegularSpeed
			{
				if global.EnemySoundPlaying = false
				{
					if global.EnemySound[0] = -1 and global.EnemySound[1] = -1
					{
						global.EnemySound = [EnemySoundName,x]
					}
					else
					{
						if irandom_range(0,100) <= 50
						{
							global.EnemySound = [EnemySoundName,x]
						}
					}
				}
			}
			speed = AggroSpeed
		}
		else
		{
			speed = RegularSpeed
		}
	}
	
	if ChangeDirection = true
	{
		if EnemyState != EnemyStates.Damaged
		{
			EnemyChangeDirection_Straight()
		}
		else
		{
			speed = global.EnemySpeeds.Still
		}
		alarm_set(0, round(random_range(ChangeDelay_Min,ChangeDelay_Max)));
		ChangeDirection = false;
	}
}
else
{
	speed = global.EnemySpeeds.Still
}