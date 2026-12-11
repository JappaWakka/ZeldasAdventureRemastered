function Camera_Init(SwappedBetweenDimensions = false)
{
	//Set initial Camera position if we're in the Overworld
	if room == Room_Overworld
	{
		if SwappedBetweenDimensions = false
		{
			WarpToLocation(global.PlayerSpawn)
		}
		else
		{
			Entity_Collision_Player.x = global.SwapPosition[0]
			Entity_Collision_Player.y = global.SwapPosition[1]
			Entity_Player.sprite_index = global.SwapSprite
			Entity_Player.Facing = global.SwapDirection
		}
		
		camera_set_view_pos(view,global.CurrentTile.x * ViewWidth,global.CurrentTile.y * ViewHeight);
	}
	//Set view size
	if camera_get_view_width(view) <> ViewWidth || camera_get_view_height(view) <> ViewHeight
	{
		camera_set_view_size(view,ViewWidth,ViewHeight);
	}
	//Set window size
	display_set_gui_size(ViewWidth,ViewHeight)
	window_set_size(ViewWidth * global.WindowScale,ViewHeight * global.WindowScale);
	surface_resize(application_surface,ViewWidth,ViewHeight);
}

function Camera_Pan()
{
	if(instance_exists(Entity_Collision_Player))
	{
		var Current =
		{
			x : camera_get_view_x(view),
			y : camera_get_view_y(view),
		}
		var Desired =
		{
			x : (Entity_Collision_Player.x / tileWidth - frac(Entity_Collision_Player.x / tileWidth)) * tileWidth,
			y : (Entity_Collision_Player.y / tileHeight - frac(Entity_Collision_Player.y / tileHeight)) * tileHeight,
		}
		var PanTo =
		{
			x: clamp(Desired.x - Current.x, -global.CameraPanSpeed.x, +global.CameraPanSpeed.x),
			y: clamp(Desired.y - Current.y, -global.CameraPanSpeed.y, +global.CameraPanSpeed.y),
		}
				
		if ((Desired.x != Current.x) || (Desired.y != Current.y)) and IsMenuVisible() = false
		{
			global.CanControlPlayer = false
			alarm_set(1,2)
			//Set previous tile coordinates
			global.PreviousTile.x = global.CurrentTile.x
			global.PreviousTile.y = global.CurrentTile.y
			
			//Keep enemy still until done panning/fading
			if instance_exists(Entity_Parent_Enemy) = true
			Entity_Parent_Enemy.speed = global.EnemySpeeds.Still;
			
			//Deactivate old tile, activate new tile
			instance_destroy(Entity_Pickup_ItemDrops_All)
			instance_destroy(Entity_Pickup_ItemDrops_CanBe5Rubies)
			instance_destroy(Entity_Pickup_ItemDrops_GuaranteedHeart)
			instance_destroy(Entity_Parent_Projectile_Enemy)
			instance_destroy(Entity_Parent_Projectile_Player)
			instance_deactivate_layer("TileDialogueTriggers")
			instance_deactivate_layer("SlipperyFloors")
			instance_deactivate_object(Parent_DialogueTrigger)
			
			instance_activate_layer("CandleDarkness")
			instance_activate_layer("TempObjects_Below")
			instance_activate_layer("TempObjects_Above")
			instance_activate_layer("SpecialCollisions")
			instance_activate_layer("Enemies_AboveForeground")
			instance_activate_layer("Enemies_BelowForeground")
			instance_activate_object(Entity_Parent_Player)
			instance_activate_region(Desired.x, Desired.y, tileWidth, tileHeight,true)
			
			//For resetting the positions of the enemies
			HasPanned = true
			
			//Temporarily prevent cycling platforms from disappearing
			if global.CurrentTile.x = 20 && global.CurrentTile.y = 24
			{
				DisablePlatformsObject = true
				if instance_exists(Entity_TempObject_Platforms_Below) = false
				{
					instance_activate_object(Entity_TempObject_Platforms_Below)
				}
			}
			else
			{
				DisablePlatformsObject = false
			}
			
			//Update Current Tile
			global.CurrentTile.x = Desired.x / tileWidth;
			global.CurrentTile.y = Desired.y / tileHeight;
			
			//Add new tile to visited tiles if it's not already there
			if WorldMap_GetCurrentTileID() != -1
			{
				WorldMap_Add_VisitedTile(global.CurrentTile.x,global.CurrentTile.y)
				global.CurrentMap = WorldMap_GetMapID(WorldMap_GetCurrentTileID())
				if instance_exists(Obj_WorldMapManager)
				{
					Obj_WorldMapManager.BackgroundIndex = -1
				}
			}
			else
			{
				global.CurrentMap = Maps.Overworld
				if instance_exists(Obj_WorldMapManager)
				{
					Obj_WorldMapManager.BackgroundIndex = -1
				}
			}
			
			//Set the player's acceleration when a Slippery Floor trigger is there or not
			if instance_exists(SlipperyFloor) = true
			{
				Entity_Collision_Player.Acceleration = PlayerAcceleration_Slippery
			}
			else
			{
				Entity_Collision_Player.Acceleration = PlayerBaseSpeed * Entity_Collision_Player.SpeedMultiplier
			}
			
			//Do camera panning (and fading if necessary)
			if global.FadeBeforePan = false
			{
				camera_set_view_pos(view,Current.x + PanTo.x,Current.y + PanTo.y);
				if ((Desired.x != Current.x + PanTo.x) or (Desired.y != Current.y + PanTo.y))
				{
					if global.RemasteredMode = true
					{
						SetEnemyCannotTouchEdge = true
					}
					global.CameraIsPanning = true;
					if audio_is_playing(global.CurrentDialogue_ID)
					{
						audio_stop_sound(global.CurrentDialogue_ID)
						global.Subtitle = ""
					}
				}
				else
				{
					//Set the time during which enemies can't touch the edge of the tile
					if SetEnemyCannotTouchEdge = true
					{
						global.EnemyCannotTouchEdge = true
						alarm_set(0,75)
						SetEnemyCannotTouchEdge = false
					}
					
					//Change music track
					if audio_is_playing(SFX_Zelda_Death) = false
					{
						if instance_exists(Parent_DialogueTrigger_WaitUntilDialogueEnd) = false
						{
							global.SwitchTracks = true;
						}
					}
					if global.FadeAlpha = 0
					{
						global.CameraIsPanning = false;
					}
				}
			}
			//Fade out and back in
			else
			{
				//Remember to reset global.CandleUsed after panning
				if global.CandleUsed = true
				{
					ResetCandleDarkness = true
					//instance_activate_object(Parent_UseItem_Candle)
				}
				else
				{
					ResetCandleDarkness = false
				}
				//Fade
				if global.CameraIsPanning = false
				{
					global.FadeProgress = 3
					global.CameraIsPanning = true
				}
				if global.FadeProgress = 3
				{
					if instance_exists(Entity_Player) = true
					{
						with Entity_Player
						{
							if timeline_index = Timeline_Damage_Player
							{
								timeline_running = false
								timeline_index = -1
								DamageDelay = 0
								DistanceLeftToKnockBack = 0
								image_alpha = 1;
							}
						}
					}
					if global.RemasteredMode = true
					{
						SetEnemyCannotTouchEdge = true
					}
					if audio_is_playing(global.CurrentDialogue_ID)
					{
						audio_stop_sound(global.CurrentDialogue_ID)
						global.Subtitle = ""
					}
					global.FadeProgress = 0;
					global.FadeSpeed = 12;
				}
				if global.FadeProgress = 1
				{
					camera_set_view_pos(view,Desired.x,Desired.y);
					
					if HasPanned = true
					{
						//Reset Enemies
						if instance_exists(Entity_Parent_Enemy) = true
						{
							with Entity_Parent_Enemy
							{
								x = OriginX
								y = OriginY
								direction = global.Directions.North
								image_index = 0
							}
						}
						//Activate enemies that move on a path
						if instance_exists(Entity_Parent_Enemy_Path) = true
						{
							with Entity_Parent_Enemy_Path
							{
								x = OriginX;
								y = OriginY;
								image_index = 0;
								direction = global.Directions.North;
								FrameIndex = 0;
								alarm_set(0, 1)
							}
						}
						//Reset Path NPCs
						if instance_exists(Entity_Parent_NPC_Path) = true
						{
							with Entity_Parent_NPC_Path
							{
								x = OriginX;
								y = OriginY;
								image_index = 0;
								direction = global.Directions.North;
								FrameIndex = 0;
								alarm_set(1, 1)
							}
						}
						//Activate Idle Thrower NPCs
						if instance_exists(Entity_Parent_Enemy_IdleThrower) = true
						{
							with Entity_Parent_Enemy_IdleThrower
							{
								if EnemyState != EnemyStates.Attack and alarm[1] = -1
								{
									alarm_set(1, round(random_range(MinThrowDelay, MaxThrowDelay)));
								}
							}
						}
						//Set the player's acceleration when a Slippery Floor trigger is there or not
						if instance_exists(SlipperyFloor) = true
						{
							Entity_Collision_Player.Acceleration = PlayerAcceleration_Slippery
						}
						else
						{
							Entity_Collision_Player.Acceleration = PlayerBaseSpeed * Entity_Collision_Player.SpeedMultiplier
						}
						
						HasPanned = false
					}
				}
				if global.FadeProgress = 2
				{
					//Set the time during which enemies can't touch the edge of the tile
					if SetEnemyCannotTouchEdge = true
					{
						global.EnemyCannotTouchEdge = true
						alarm_set(0,75)
						SetEnemyCannotTouchEdge = false
					}
					if audio_is_playing(SFX_Zelda_Death) = false
					{
						if instance_exists(Parent_DialogueTrigger_WaitUntilDialogueEnd) = false
						{
							global.SwitchTracks = true;
						}
					}
					global.CameraIsPanning = false;
					
				}
			}
		}
		else
		{
			//After fading in and out
			if global.FadeBeforePan = true
			{
				if global.FadeProgress = 2
				{
					//Activate enemies that move on a path
					//if instance_exists(Entity_Parent_Enemy_Path) = true
					//{
					//	with Entity_Parent_Enemy_Path
					//	{
					//		var CoordinateIndex = floor(FrameIndex / 4)
					//		if CoordinateIndex = 0
					//		{
					//			if CurrentPath[CoordinateIndex][2] = "wait"
					//			{
					//				var randomDelay = 0
					//			
					//				if array_length(CurrentPath[CoordinateIndex]) > 4
					//				{
					//					randomDelay = round(random_range(CurrentPath[CoordinateIndex][3],CurrentPath[CoordinateIndex][4]))
					//				}
					//				else
					//				{
					//					randomDelay = CurrentPath[CoordinateIndex][3]
					//				}
					//				
					//				image_speed = 0
					//				CurrentCoordinates = [x + CurrentPath[CoordinateIndex][0], y + CurrentPath[CoordinateIndex][1]]
					//				CanContinue = false
					//				EnemyState = EnemyStates.Idle
					//				FrameIndex = 4
					//				if randomDelay = 0
					//				{
					//					alarm_set(0,4)
					//				}
					//				else
					//				{
					//					alarm_set(0, randomDelay);
					//				}
					//			}
					//			else
					//			{
					//				alarm_set(0, 1);
					//			}
					//		}
					//	}
					//}
					////Activate NPCs that move on a path
					//if instance_exists(Entity_Parent_NPC_Path) = true
					//{
					//	with Entity_Parent_NPC_Path
					//	{
					//		var CoordinateIndex = floor(FrameIndex / 4)
					//		if CoordinateIndex = 0
					//		{
					//			if CurrentPath[CoordinateIndex][2] = "wait"
					//			{
					//				var randomDelay = round(random_range(CurrentPath[CoordinateIndex][3],CurrentPath[CoordinateIndex][4]))
					//				
					//				image_speed = 0
					//				CurrentCoordinates = [x + CurrentPath[CoordinateIndex][0], y + CurrentPath[CoordinateIndex][1]]
					//				CanContinue = false
					//				EnemyState = NPCStates.Idle
					//				FrameIndex = 4
					//				if randomDelay = 0
					//				{
					//					alarm_set(1,4)
					//				}
					//				else
					//				{
					//					alarm_set(1, randomDelay);
					//				}
					//			}
					//			else
					//			{
					//				alarm_set(1, 1);
					//			}
					//		}
					//	}
					//}
					
					global.CameraIsPanning = false;
				}
			}
			else
			{
				if HasPanned = true and global.CameraIsPanning = false
				{
					//Set the player's acceleration when a Slippery Floor trigger is there or not
					if instance_exists(SlipperyFloor) = true
					{
						Entity_Collision_Player.Acceleration = PlayerAcceleration_Slippery
					}
					else
					{
						Entity_Collision_Player.Acceleration = PlayerBaseSpeed * Entity_Collision_Player.SpeedMultiplier
					}
					
					//Reset Enemies
					if instance_exists(Entity_Parent_Enemy) = true
					{
						with Entity_Parent_Enemy
						{
							x = OriginX
							y = OriginY
							direction = global.Directions.North
							image_index = 0
						}
					}
					//Activate enemies that move on a path
					if instance_exists(Entity_Parent_Enemy_Path) = true
					{
						with Entity_Parent_Enemy_Path
						{
							x = OriginX;
							y = OriginY;
							image_index = 0;
							direction = global.Directions.North;
							FrameIndex = 0;
							alarm_set(0, 1)
						}
					}
					//Reset Path NPCs
					if instance_exists(Entity_Parent_NPC_Path) = true
					{
						with Entity_Parent_NPC_Path
						{
							x = OriginX;
							y = OriginY;
							image_index = 0;
							direction = global.Directions.North;
							FrameIndex = 0;
							alarm_set(1, 1)
						}
					}
					//Activate Idle Thrower NPCs
					if instance_exists(Entity_Parent_Enemy_IdleThrower) = true
					{
						with Entity_Parent_Enemy_IdleThrower
						{
							if EnemyState != EnemyStates.Attack and alarm[1] = -1
							{
								alarm_set(1, round(random_range(MinThrowDelay, MaxThrowDelay)));
							}
						}
					}
					
					//if instance_exists(Entity_Parent_Enemy_Path) = true
					//{
					//	with Entity_Parent_Enemy_Path
					//	{
					//		FrameIndex = 0
					//		var CoordinateIndex = floor(FrameIndex / 4)
					//		if CurrentPath[CoordinateIndex][2] = "wait"
					//		{
					//			var randomDelay = 0
					//
					//			if array_length(CurrentPath[CoordinateIndex]) > 4
					//			{
					//				randomDelay = round(random_range(CurrentPath[CoordinateIndex][3],CurrentPath[CoordinateIndex][4]))
					//			}
					//			else
					//			{
					//				randomDelay = CurrentPath[CoordinateIndex][3]
					//			}
					//			
					//			image_speed = 0
					//			CurrentCoordinates = [x + CurrentPath[CoordinateIndex][0], y + CurrentPath[CoordinateIndex][1]]
					//			CanContinue = false
					//			EnemyState = EnemyStates.Idle
					//			FrameIndex = 4
					//			if randomDelay = 0
					//			{
					//				alarm_set(0,4)
					//			}
					//			else
					//			{
					//				alarm_set(0, randomDelay);
					//			}
					//		}
					//		else
					//		{
					//			alarm_set(0, 1);
					//		}
					//	}
					//}
					//Activate NPCs that move on a path
					//if instance_exists(Entity_Parent_NPC_Path) = true
					//{
					//	with Entity_Parent_NPC_Path
					//	{
					//		var CoordinateIndex = floor(FrameIndex / 4)
					//		if CurrentPath[CoordinateIndex][2] = "wait"
					//		{
					//			var randomDelay = round(random_range(CurrentPath[CoordinateIndex][3],CurrentPath[CoordinateIndex][4]))
					//			
					//			image_speed = 0
					//			CurrentCoordinates = [x + CurrentPath[CoordinateIndex][0], y + CurrentPath[CoordinateIndex][1]]
					//			CanContinue = false
					//			EnemyState = NPCStates.Idle
					//			FrameIndex = 4
					//			if randomDelay = 0
					//			{
					//				alarm_set(1,4)
					//			}
					//			else
					//			{
					//				alarm_set(1, randomDelay);
					//			}
					//		}
					//		else
					//		{
					//			alarm_set(1, 1);
					//		}
					//	}
					//}
					HasPanned = false
				}
			}
			//Reset global.CandleUsed after panning
			if ResetCandleDarkness = true && global.CandleUsed = true
			{
				global.CandleUsed = false
				ResetCandleDarkness = false
			}
			
			//Disable Cycling Platforms Object after panning
			if DisablePlatformsObject = true && global.CurrentTile.x != 20 && global.CurrentTile.y != 24
			{
				if instance_exists(Entity_TempObject_Platforms_Below) = true
				{
					Entity_TempObject_Platforms_Below.sprite_index = Shrine_Illusion_08_Platforms_Initial
					instance_deactivate_object(Entity_TempObject_Platforms_Below)
					DisablePlatformsObject = false
				}
			}
		}
	}
}