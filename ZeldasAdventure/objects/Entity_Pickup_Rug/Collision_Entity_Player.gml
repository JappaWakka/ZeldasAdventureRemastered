///Add Rug to Inventory
if PathHasEnded = true
{
	audio_play_sound_relative(SFX_Pickup_Item,100,false)
	Item_Add(Treasures.Rug,0)
	instance_create_layer(x,y,"ProjectilesParticlesAndItemDrops",Entity_Particle_Pickup_Disappear)
	//Set the player's acceleration when a Slippery Floor trigger is there or not
	if instance_exists(SlipperyFloor) = true
	{
		if (global.RemasteredMode = false and Item_FindIndex(Treasures.Rug,0) <> -1 and global.CurrentTile.x = 6 and global.CurrentTile.y = 3) or
		(global.RemasteredMode = true and Item_FindIndex(Treasures.Rug,0) <> -1)
		{
			Entity_Collision_Player.Acceleration = PlayerBaseSpeed * Entity_Collision_Player.SpeedMultiplier
		}
		else
		{
			Entity_Collision_Player.Acceleration = PlayerAcceleration_Slippery
		}
	}
	else
	{
		Entity_Collision_Player.Acceleration = PlayerBaseSpeed * Entity_Collision_Player.SpeedMultiplier
	}
	instance_destroy()
}