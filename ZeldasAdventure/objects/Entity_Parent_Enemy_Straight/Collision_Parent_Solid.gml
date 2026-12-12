if EnemyState != EnemyStates.Damaged
{
	if Script_AggroRange() = true
	{
		speed = AggroSpeed
	}
	else
	{
		speed = RegularSpeed
	}
}
else
{
	speed = global.EnemySpeeds.Still
}
DistanceLeftToKnockBack = 0
ChangeDirection = true
if sprite_index != Sprite_Enemy_FloorSpikes and sprite_index != Sprite_Enemy_TallFire
move_outside_solid(direction - 180,1)