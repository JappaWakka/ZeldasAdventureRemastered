/// @description Create Projectile
if EnemyState != EnemyStates.Attack and IsMenuVisible() = false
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
	var xOffset = 0
	var yOffset = 0
	switch direction
	{
		case global.Directions.East :
			xOffset = 16
			break;
		case global.Directions.West :
			xOffset = -16
			break;
		case global.Directions.North :
			yOffset = -16
			break;
		case global.Directions.South :
			yOffset = 16
			break;
	}
	var SardakSpear = instance_create_layer(x+xOffset,y+yOffset,"ProjectilesParticlesAndItemDrops",Entity_Projectile_Enemy_Sardak)
	SardakSpear.direction = direction
	SardakSpear.image_angle = direction
	EnemyState = EnemyStates.Attack
	
	ResetAlarm = new Alarm(0.75 * FrameRate,ResetEnemyState,false)
}