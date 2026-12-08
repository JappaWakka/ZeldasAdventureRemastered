//If the player is on the same tile
if IsPlayerOnSameTile() = true
{
	if global.CameraIsFading = false
	{
		//Activate
		visible = true;
		if EndPosition[0] != -1 and EndPosition[1] != -1
		{
			if x < EndPosition[0]
			{
				x += ProjectileSpeed
				if x >= EndPosition[0]
					x = EndPosition[0]
			}
			if x > EndPosition[0]
			{
				x -= ProjectileSpeed
				if x <= EndPosition[0]
					x = EndPosition[0]
			}
			if y < EndPosition[1]
			{
				y += ProjectileSpeed
				if y >= EndPosition[1]
					y = EndPosition[1]
			}
			if y > EndPosition[1]
			{
				y -= ProjectileSpeed
				if y <= EndPosition[1]
					y = EndPosition[1]
			}
		}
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
		image_speed = 0
	}
}
else
{
	if IsMenuVisible() = false
	{
		instance_destroy()
	}
}

