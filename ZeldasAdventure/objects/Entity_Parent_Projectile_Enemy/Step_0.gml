//If the player is on the same tile
if IsPlayerOnSameTile() = true
{
	if SetDirectionLater = true and instance_exists(Entity_Player) = true
	{
		direction = point_direction(x,y,Entity_Player.x,Entity_Player.y)
		SetDirectionLater = false
	}
	
	if direction = -1
	{
		visible = false
		speed = 0
	}
	else
	{
		if global.CameraIsFading = false
		{
			//Activate
			visible = true;
			speed = ProjectileSpeed
			image_speed = 1
		}
		else
		{
			//Deactivate
			if global.RemasteredMode = false
			{
				visible = false;
			}
			else
			{
				visible = true
			}
			speed = 0
			image_speed = 0
		}
	}
}
else
{
	if IsMenuVisible() = false
	{
		instance_destroy()
	}
}

//Collision with Solid Objects
if collision_rectangle(x-7,y-4,x+7,y+4,Parent_Solid,true,true)
{
	if direction != -1
	{
		instance_create_layer(x,y,"ProjectilesParticlesAndItemDrops",Entity_Particle_ProjectileDestroy)
		instance_destroy()
	}
}

//Don't move outside of the current tile
if x + abs(hspeed) * 3 >= global.CurrentTile.x * tileWidth + tileWidth && hspeed > 0 or
y + abs(vspeed) * 3 >= global.CurrentTile.y * tileHeight + tileHeight && vspeed > 0 or
x - abs(hspeed) * 3 <= global.CurrentTile.x * tileWidth && hspeed < 0 or
y - abs(vspeed) * 3 <= global.CurrentTile.y * tileHeight && vspeed < 0
{
	instance_destroy()
}
