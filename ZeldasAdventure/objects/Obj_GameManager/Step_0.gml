/// Update Delta Time
delta_step()

if room = Room_Overworld
{
	if global.CurrentDialogue_Asset = Dialog_None
	{
		if IsMenuVisible() = false and global.CameraIsFading = false and global.CurrentMusic_Asset = Music_Silence and audio_is_playing(SFX_Zelda_Death) = false
		{
			global.SwitchTracks = true
		}
	}
	else
	{
		if IsMenuVisible() = false and global.CurrentMusic_Asset != Music_Silence
		{
			Audio_StopMusic()
		}
	}
	if global.HasSpawned = false
	{
		if global.PlayerSpawn = "Spawn_Gauntlet" and Register_Registered(Registers.Ganon_Defeated) = true
		{
			global.PlayerSpawn = "Spawn_Overworld"
		}
		WarpToLocation(global.PlayerSpawn)
		if global.FadeProgress = 2
		{
			global.HasSpawned = true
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
		}
	}
	else
	{
		var ResetEnemies = false
		if (global.PlayerSpawn = "Spawn_Overworld" and global.SpawnPoints[global.CurrentTile.x][global.CurrentTile.y] != "Spawn_Overworld") or
			(string_pos("Spawn",global.PlayerSpawn) > 1 and global.SpawnPoints[global.CurrentTile.x][global.CurrentTile.y] = "Spawn_Overworld")
		{
			ResetEnemies = true
		}
		global.PlayerSpawn = global.SpawnPoints[global.CurrentTile.x][global.CurrentTile.y]
		switch global.PlayerSpawn
		{
			case "Spawn_Overworld":
				global.CurrentMap = Maps.Overworld
				break;
			
			case "Spawn_ShrineOfEarth":
			case "Spawn_ShrineOfEarth_Boss":
				if Item_FindIndex(CelestialSigns.Earth,2) <> -1
				{
					global.PlayerSpawn = "Spawn_ShrineOfEarth"
				}
				global.CurrentMap = Maps.Shrine1
				break;
			
			case "Spawn_ShrineOfIllusion":
			case "Spawn_ShrineOfIllusion_Boss":
				if Item_FindIndex(CelestialSigns.Illusion,2) <> -1
				{
					global.PlayerSpawn = "Spawn_ShrineOfIllusion"
				}
				global.CurrentMap = Maps.Shrine2
				break;
			
			case "Spawn_ShrineOfAir":
			case "Spawn_ShrineOfAir_Boss":
				if Item_FindIndex(CelestialSigns.Air,2) <> -1
				{
					global.PlayerSpawn = "Spawn_ShrineOfAir"
				}
				global.CurrentMap = Maps.Shrine3
				break;
			
			case "Spawn_ShrineOfDestiny":
			case "Spawn_ShrineOfDestiny_Boss":
				if Item_FindIndex(CelestialSigns.Destiny,2) <> -1
				{
					global.PlayerSpawn = "Spawn_ShrineOfDestiny"
				}
				global.CurrentMap = Maps.Shrine4
				break;
			
			case "Spawn_ShrineOfWater":
			case "Spawn_ShrineOfWater_Boss":
				if Item_FindIndex(CelestialSigns.Water,2) <> -1
				{
					global.PlayerSpawn = "Spawn_ShrineOfWater"
				}
				global.CurrentMap = Maps.Shrine5
				break;
			
			case "Spawn_ShrineOfStrength":
			case "Spawn_ShrineOfStrength_Boss":
				if Item_FindIndex(CelestialSigns.Strength,2) <> -1
				{
					global.PlayerSpawn = "Spawn_ShrineOfStrength"
				}
				global.CurrentMap = Maps.Shrine6
				break;
			
			case "Spawn_ShrineOfFire":
			case "Spawn_ShrineOfFire_Boss":
				if Item_FindIndex(CelestialSigns.Fire,2) <> -1
				{
					global.PlayerSpawn = "Spawn_ShrineOfFire"
				}
				global.CurrentMap = Maps.Shrine7
				break;
			
			case "Spawn_Gauntlet":
				global.CurrentMap = Maps.Gauntlet
				break;
		}
		if ResetEnemies = true
		{
			if audio_is_playing(global.CurrentDialogue_ID)
			{
				audio_stop_sound(global.CurrentDialogue_ID)
				global.Subtitle = ""
			}
			RemoveShrineRegisters()
			global.SwappedBetweenDimensions = true
			global.HasResetEnemies = true
			global.SwapPosition = [Entity_Collision_Player.x,Entity_Collision_Player.y]
			global.SwapSprite = Entity_Player.sprite_index
			global.SwapDirection = Entity_Player.Facing
			room_goto(Room_Overworld)
		}
	}
	if global.CompassWarp != ""
	{
		WarpToLocation(global.CompassWarp)
	}
	if global.HarpWarp != ""
	{
		WarpToLocation(global.HarpWarp)
	}
	if global.StartCutscene != ""
	{
		if global.FadeProgress = 1
		{
			switch global.StartCutscene
			{
				case "Shrine_Earth":
					Audio_StopMusic()
					room_goto(Room_Cutscene_Shrine_Earth);
					break;
			}
			switch global.StartCutscene
			{
				case "Shrine_Illusion":
					Audio_StopMusic()
					room_goto(Room_Cutscene_Shrine_Illusion);
					break;
			}
		}
	}
	
	if EnemySound = -1 and global.EnemySoundPlaying = false and global.CameraIsPanning = false and global.CameraIsFading = false
	{
		if global.EnemySound[0] != -1 and global.EnemySound[1] != -1
		{
			EnemySound = audio_play_sound_relative(global.EnemySound[0],1000,false,global.EnemySound[1])
			global.EnemySoundPlaying = true
			global.EnemySound = [-1,-1]
		}
	}
	//Allow other sounds to play
	if EnemySound <> -1
	{
		if audio_is_playing(EnemySound) = false
		{
			EnemySound = -1
			global.EnemySoundPlaying = false
		}
	}
	else
	{
		global.EnemySoundPlaying = false
	}
	
	//Update Alarms

	//Change Ruby amount & Play Ruby sound
	if global.CurrentRubies != global.DesiredRubies
	{
		run_alarms(ChangeRubyAlarms)
	}
	else
	{
		ChangeRubyAlarms[0].restart()
		ChangeRubyAlarms[1].restart()
	}

	//Fill Hearts
	if DoFillHearts = true
	{
		if global.CurrentHealth < global.MaxHealth
		{
			run_alarms(FillHeartsAlarms)
		}
		else
		{
			DoFillHearts = false
			FillHeartsAlarms[0].restart() //Fill HP
			FillHeartsAlarms[1].restart() //Sound Effect
		}
	}
	//Fairy Heal
	if DoFairyHeal = true
	{
		if global.CurrentHealth < global.MaxHealth
		{
			run_alarm(FillHeartsAlarms[2]) //Fill HP
			run_alarm(FillHeartsAlarms[1]) //Sound Effect
		}
		else
		{
			DoFairyHeal = false
			FillHeartsAlarms[2].restart() //Fill HP
			FillHeartsAlarms[1].restart() //Sound Effect
		}
	}

}