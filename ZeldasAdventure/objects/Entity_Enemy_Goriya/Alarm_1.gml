/// @description Create Projectile
if EnemyState != EnemyStates.Attack and IsMenuVisible() = false
{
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
	var Boomerang = instance_create_layer(x+xOffset,y+yOffset,"ProjectilesParticlesAndItemDrops",Entity_Projectile_Enemy_Goriya)
	Boomerang.direction = direction
	EnemyState = EnemyStates.Attack
	
	ResetAlarm = new Alarm(0.75 * FrameRate,ResetEnemyState,false)
}