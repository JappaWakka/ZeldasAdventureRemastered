if IsMenuVisible() = false and global.CameraIsFading = false
{
	if EnemyState != EnemyStates.Damaged
	{
		//Change sprite
		switch direction
		{
			case global.Directions.East :
				sprite_index = Sprite_Enemy_Stalfos_East
				HitBox_Attack = [52,48]
				HitBox_Offset = [10,2]
				break;
			case global.Directions.South :
				sprite_index = Sprite_Enemy_Stalfos_South
				HitBox_Attack = [48,48]
				HitBox_Offset = [2,0]
				break;
			case global.Directions.West :
				sprite_index = Sprite_Enemy_Stalfos_West
				HitBox_Attack = [52,48]
				HitBox_Offset = [-10,2]
				break;
			case global.Directions.North :
				sprite_index = Sprite_Enemy_Stalfos_North
				HitBox_Attack = [48,48]
				HitBox_Offset = [2,0]
				break;
		}		
		HitBox_Defense = HitBox_Attack
	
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