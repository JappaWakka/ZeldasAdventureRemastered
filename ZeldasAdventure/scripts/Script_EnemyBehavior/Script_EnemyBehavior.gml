function Script_AggroRange()
{
	if IsPlayerOnSameTile_EnemyOrNPC() = true
	{	
		if IsMenuVisible() = false && global.CameraIsFading = false
		{
			if Entity_Player.x < self.x
			{
				if self.x - Entity_Player.x <= 100
				{
					if Entity_Player.y < self.y
					{
						if self.y - Entity_Player.y <= 80
						{
							ChangeDelay_Min = 0.5 * FrameRate
							ChangeDelay_Max = 1 * FrameRate
							return true;
						}
					}
					else
					{
						if Entity_Player.y - self.y <= 80
						{
							ChangeDelay_Min = 0.5 * FrameRate
							ChangeDelay_Max = 1 * FrameRate
							return true;
						}
					}
				}
			}
			else
			{
				if Entity_Player.x - self.x <= 100
				{
					if Entity_Player.y < self.y
					{
						if self.y - Entity_Player.y <= 80
						{
							ChangeDelay_Min = 0.5 * FrameRate
							ChangeDelay_Max = 1 * FrameRate
							return true;
						}
					}
					else
					{
						if Entity_Player.y - self.y <= 80
						{
							ChangeDelay_Min = 0.5 * FrameRate
							ChangeDelay_Max = 1 * FrameRate
							return true;
						}
					}
				}
			}
		}
	}
	ChangeDelay_Min = 1 * FrameRate
	ChangeDelay_Max = 2 * FrameRate
	return false;
}

function IsNextPositionOutsideBorder(x_position,y_position,dir)
{
	//Don't move outside of the current tile
	if global.EnemyCannotTouchEdge = false
	{
		if x_position + 24 > global.CurrentTile.x * tileWidth + tileWidth and dir = global.Directions.East or
		y_position + 24 > global.CurrentTile.y * tileHeight + tileHeight and dir = global.Directions.South or
		x_position - 24 < global.CurrentTile.x * tileWidth and dir = global.Directions.West or
		y_position - 24 < global.CurrentTile.y * tileHeight and dir = global.Directions.North
		{
			return true
		}
	}
	else
	{
	
		if x_position + 58 >= global.CurrentTile.x * tileWidth + tileWidth and dir = global.Directions.East or
		y_position + 58 >= global.CurrentTile.y * tileHeight + tileHeight and dir = global.Directions.South or
		x_position - 58 <= global.CurrentTile.x * tileWidth and dir = global.Directions.West or
		y_position - 58 <= global.CurrentTile.y * tileHeight and dir = global.Directions.North
		{
			return true
		}
	}
	return false
}

function EnemyChangeDirection_Straight()
{
	if IsPlayerOnSameTile_EnemyOrNPC() = true
	{
		if Script_AggroRange() = true
		{
			if round(random_range(0,100)) <= MoveToPlayerChance
			{
				var _direction
				if Entity_Player.x < self.x
				{
					if Entity_Player.y < self.y
					{
						if point_distance(x,y,Entity_Player.x,y) > point_distance(x,y,x,Entity_Player.y)
						_direction = global.Directions.West
						else if point_distance(x,y,Entity_Player.x,y) < point_distance(x,y,x,Entity_Player.y)
						_direction = global.Directions.North
						else
						_direction = choose(global.Directions.West,global.Directions.North);
					}
					else
					{
						if point_distance(x,y,Entity_Player.x,y) > point_distance(x,y,x,Entity_Player.y)
						_direction = global.Directions.West
						else if point_distance(x,y,Entity_Player.x,y) < point_distance(x,y,x,Entity_Player.y)
						_direction = global.Directions.South
						else
						_direction = choose(global.Directions.West,global.Directions.South);
					}
				}
				else
				{
					if Entity_Player.y < self.y
					{
						if point_distance(x,y,Entity_Player.x,y) > point_distance(x,y,x,Entity_Player.y)
						_direction = global.Directions.East
						else if point_distance(x,y,Entity_Player.x,y) < point_distance(x,y,x,Entity_Player.y)
						_direction = global.Directions.North
						else
						_direction = choose(global.Directions.East,global.Directions.North);
					}
					else
					{
						if point_distance(x,y,Entity_Player.x,y) > point_distance(x,y,x,Entity_Player.y)
						_direction = global.Directions.East
						else if point_distance(x,y,Entity_Player.x,y) < point_distance(x,y,x,Entity_Player.y)
						_direction = global.Directions.South
						else
						_direction = choose(global.Directions.East,global.Directions.South);
					}
				}
				var CheckedDirectionsCount = 0
				var x_target = x+lengthdir_x(speed * 2, _direction);
				var y_target = y+lengthdir_y(speed * 2, _direction);
				
				var FreeToMove = false
				var _otherdirection = _direction
				
				while FreeToMove = false
				{					
					x_target = x+lengthdir_x(speed * 2, _otherdirection);
					y_target = y+lengthdir_y(speed * 2, _otherdirection);
					if IsNextPositionOutsideBorder(x_target,y_target,_otherdirection) = false and (place_meeting(x_target, y_target, Parent_Solid) = false and place_meeting(x_target, y_target, Parent_UseItem_RedBoots) = false and place_meeting(x_target, y_target, Parent_ProjectilesCanPass) = false and place_meeting(x_target, y_target, Parent_EnemyNPCSolid) = false)
					{
						_direction = _otherdirection
						FreeToMove = true
					}
					else
					{
						_otherdirection += 90
						if _otherdirection >=360
						{
							_otherdirection = 0
						}
						CheckedDirectionsCount += 1
						if CheckedDirectionsCount = 4
						{
							break
						}
					}
				}
				
				if FreeToMove = true
				{
					direction = _direction
				}
				else
				{
					move_bounce_all(true)
					
					var plus90 = direction + 90
					x_target = x+lengthdir_x(speed, plus90);
					y_target = y+lengthdir_y(speed, plus90);
					
					var CanTurnRight = false
					var CanTurnLeft = false
					if IsNextPositionOutsideBorder(x_target,y_target,plus90) = false and (place_meeting(x_target, y_target, Parent_Solid) = false and place_meeting(x_target, y_target, Parent_UseItem_RedBoots) = false and place_meeting(x_target, y_target, Parent_ProjectilesCanPass) = false and place_meeting(x_target, y_target, Parent_EnemyNPCSolid) = false)
					{
						CanTurnRight = true
					}
					var min90 = direction - 90
					x_target = x+lengthdir_x(speed, min90);
					y_target = y+lengthdir_y(speed, min90);
					if IsNextPositionOutsideBorder(x_target,y_target,min90) = false and (place_meeting(x_target, y_target, Parent_Solid) = false and place_meeting(x_target, y_target, Parent_UseItem_RedBoots) = false and place_meeting(x_target, y_target, Parent_ProjectilesCanPass) = false and place_meeting(x_target, y_target, Parent_EnemyNPCSolid) = false)
					{
						CanTurnLeft = true
					}
					if CanTurnLeft = true and CanTurnRight = true
					direction = choose(plus90,min90)
					else if CanTurnLeft = true and CanTurnRight = false
					direction = min90
					else if CanTurnLeft = false and CanTurnRight = true
					direction = plus90
				}
			}
		}
		else
		{
			var CheckedDirectionsCount = 0
			var _direction = choose(global.Directions.North,global.Directions.West,global.Directions.East,global.Directions.South);
			var x_target = x+lengthdir_x(speed * 2, _direction);
			var y_target = y+lengthdir_y(speed * 2, _direction);
			
			var FreeToMove = false
			var _otherdirection = _direction
			
			while FreeToMove = false
			{					
				x_target = x+lengthdir_x(speed * 2, _otherdirection);
				y_target = y+lengthdir_y(speed * 2, _otherdirection);
				if IsNextPositionOutsideBorder(x_target,y_target,_otherdirection) = false and (place_meeting(x_target, y_target, Parent_Solid) = false and place_meeting(x_target, y_target, Parent_UseItem_RedBoots) = false and place_meeting(x_target, y_target, Parent_ProjectilesCanPass) = false and place_meeting(x_target, y_target, Parent_EnemyNPCSolid) = false)
				{
					_direction = _otherdirection
					FreeToMove = true
				}
				else
				{
					_otherdirection += 90
					if _otherdirection >=360
					{
						_otherdirection = 0
					}
					CheckedDirectionsCount += 1
					if CheckedDirectionsCount = 4
					{
						break
					}
				}
			}
			
			if FreeToMove = true
			{
				direction = _direction
			}
			else
			{
				var plus90 = direction + 90
				x_target = x+lengthdir_x(speed, plus90);
				y_target = y+lengthdir_y(speed, plus90);
				
				var CanTurnRight = false
				var CanTurnLeft = false
				if IsNextPositionOutsideBorder(x_target,y_target,plus90) = false and (place_meeting(x_target, y_target, Parent_Solid) = false and place_meeting(x_target, y_target, Parent_UseItem_RedBoots) = false and place_meeting(x_target, y_target, Parent_ProjectilesCanPass) = false and place_meeting(x_target, y_target, Parent_EnemyNPCSolid) = false)
				{
					CanTurnRight = true
				}
				var min90 = direction - 90
				x_target = x+lengthdir_x(speed, min90);
				y_target = y+lengthdir_y(speed, min90);
				if IsNextPositionOutsideBorder(x_target,y_target,min90) = false and (place_meeting(x_target, y_target, Parent_Solid) = false and place_meeting(x_target, y_target, Parent_UseItem_RedBoots) = false and place_meeting(x_target, y_target, Parent_ProjectilesCanPass) = false and place_meeting(x_target, y_target, Parent_EnemyNPCSolid) = false)
				{
					CanTurnLeft = true
				}
				if CanTurnLeft = true and CanTurnRight = true
				direction = choose(plus90,min90)
				else if CanTurnLeft = true and CanTurnRight = false
				direction = min90
				else if CanTurnLeft = false and CanTurnRight = true
				direction = plus90
			}
		}
	}
}