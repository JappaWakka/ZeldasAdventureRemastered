/// @description Create Projectile
if EnemyState != EnemyStates.Attack and IsMenuVisible() = false
{
	instance_create_layer(x,y,"ProjectilesParticlesAndItemDrops",Entity_Projectile_Enemy_Molluska)
	EnemyState = EnemyStates.Attack
	
	ResetAlarm = new Alarm(0.75 * FrameRate,ResetEnemyState,false)
}