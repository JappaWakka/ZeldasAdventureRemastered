if IsMenuVisible(false) = false
{
	if global.RemasteredMode = true
	{
		visible = true
	}
	else
	{
		if global.CameraIsPanning = true or IsPlayerOnSameTile_EnemyOrNPC() = false
		{
			visible = false
		}
		else
		{
			visible = true
		}
	}
}
else
{
	visible = false
}

//If the player is on the same tile
if IsPlayerOnSameTile_EnemyOrNPC() = true
{
	//Activate
	if global.CameraIsFading = false and IsMenuVisible() = false
	{
		if alarm_get(0) = -1
		{
			if EnemyState = EnemyStates.Move
			{
				alarm_set(0, round(random_range(ChangeDelay_Min,ChangeDelay_Max)));
			}
		}
		//Attack
		if alarm_get(1) = -1
		{
			if EnemyState != EnemyStates.Damaged && EnemyState != EnemyStates.Attack
			{
				alarm_set(1, round(random_range(0, 3 * FrameRate)));
			}
		}
		//Deal Damage to Player
		if global.CameraIsPanning = false and global.CameraIsFading = false and
		collision_ellipse(x + HitBox_Offset[0] - (HitBox_Attack[0]/2),y + HitBox_Offset[1] - (HitBox_Attack[1]/2),x + HitBox_Offset[0] + (HitBox_Attack[0]/2),y + HitBox_Offset[1] + (HitBox_Attack[1]/2),Entity_Player,true,true) and EnemyState != EnemyStates.Damaged and global.CanControlPlayer = true
		{
			with Entity_Player
			{
				if DamageDelay = 0
				{
					DecreaseHP(other.Power - GetDefense())
					audio_play_sound_relative(SFX_Zelda_Damage,1000,false)
					
					if PlayerDeath_Start() = false // Check if player is dead, if not start damage animation
					{
						HitFromDirection = other.direction
						DistanceLeftToKnockBack = 9
						DamageDelay = 1 * FrameRate
						if timeline_index = -1
						{
							timeline_index = Timeline_Damage_Player;
							timeline_position = 0;
							timeline_running = true;
						}
					}
					
				}
			}
		}
		
		if EnemyState != EnemyStates.Damaged
		{
			//Receive Damage from Player
			//Melee
			if collision_ellipse(x + HitBox_Offset[0] - (HitBox_Defense[0]/2),y + HitBox_Offset[1] - (HitBox_Defense[1]/2),x + HitBox_Offset[0] + (HitBox_Defense[0]/2),y + HitBox_Offset[1] + (HitBox_Defense[1]/2),Entity_Hitbox_Spell_Wand,true,true)
			{
				if timerIndex = 0
				{
					///Set return position
					if ReturnToPoint = true and ReturnPointPosition[0] = -1 and ReturnPointPosition[1] = -1
					{
						ReturnPointPosition = [x,y]
					}
					
					var ReceivedDamage = clamp(GetPower() - Defense,0,GetPower())
					if ReceivedDamage >= HealthPerHalfHeart * 0.7
					{
						///Reduce HitPoints, play damage sound
						HitPoints -= ReceivedDamage
						audio_play_sound_relative(SFX_Enemy_Damage,1000,false)
						EnemyState = EnemyStates.Damaged
						StartDamageAnimation = true
						HitFromDirection = Entity_Player.Facing
					}
					else
					{
						///Reduce HitPoints, play no or not enough damage sound
						HitPoints -= ReceivedDamage
						audio_play_sound_relative(SFX_Enemy_Immune,1000,false)
						EnemyState = EnemyStates.Damaged
						StartImmuneAnimation = true
					}
				}
			}
			//Spell
			if instance_number(Entity_Parent_Projectile_Player) > 0
			{
				var HitProjectile = -1
				for (var i = 0; i < instance_number(Entity_Parent_Projectile_Player); ++i;)
				{
					if collision_ellipse(x + HitBox_Offset[0] - (HitBox_Defense[0]/2),y + HitBox_Offset[1] - (HitBox_Defense[1]/2),x + HitBox_Offset[0] + (HitBox_Defense[0]/2),y + HitBox_Offset[1] + (HitBox_Defense[1]/2),Entity_Parent_Projectile_Player,true,true)
				    {
						HitProjectile = instance_find(Entity_Parent_Projectile_Player,i);
					}
				}
				if HitProjectile != -1
				{
					if timerIndex = 0
					{
						///Set return position
						if ReturnToPoint = true
						{
							ReturnPointPosition = [x,y]
						}
						
						var ReceivedDamage
						
						if WeakToSpell != -1 and HitProjectile.SpellUsed = WeakToSpell
						{
							ReceivedDamage = clamp(HitProjectile.Power - Defense,0,HitProjectile.Power) + HitProjectile.BonusDamageIfWeak
						}
						else
						{
							ReceivedDamage = clamp(HitProjectile.Power - Defense,0,HitProjectile.Power)
						}
						
						if ReceivedDamage >= HealthPerHalfHeart * 0.7
						{
							
							///Reduce HitPoints, play damage sound
							HitPoints -= ReceivedDamage
							audio_play_sound_relative(SFX_Enemy_Damage,1000,false)
							EnemyState = EnemyStates.Damaged
							StartDamageAnimation = true
							HitFromDirection = HitProjectile.direction
						}
						else
						{
							///Reduce HitPoints, play no or not enough damage sound
							HitPoints -= ReceivedDamage
							audio_play_sound_relative(SFX_Enemy_Immune,1000,false)
							EnemyState = EnemyStates.Damaged
							StartImmuneAnimation = true
						}
						if HitProjectile.DestroyOnEnemyImpact = true
						{
							instance_destroy(HitProjectile)
						}
					}
				}
			}
		}
	}
}
else
{
	//Deactivate
	if IsMenuVisible() = false && global.CameraIsFading = false
	{
		if path_index != -1
		{
			path_speed = 0
			path_end()
		}
	}
	speed = global.EnemySpeeds.Still;
	image_speed = 0;
}

//Damage Animation
timerDuration -= 1
if timerDuration = 0 and timerIndex > 0
{
	timerIndex += 1
	if timerIndex = 6
	{
		timerIndex = 0
		EnemyState = EnemyStates.Move
		ChangeDirection = true
	}
	timerDuration = 4
}
if timerIndex >= 1 or DistanceLeftToKnockBack > 0
{
	direction = HitFromDirection
	speed = d(4)
	DistanceLeftToKnockBack -= speed
}
if DistanceLeftToKnockBack <= 0 && EnemyState = EnemyStates.Damaged
{
	DistanceLeftToKnockBack = 0
	speed = 0
}

if EnemyState = EnemyStates.Attack
{
	speed = global.EnemySpeeds.Still
}
//Don't move outside of the current tile
if global.EnemyCannotTouchEdge = false
{
	if x + 24 >= global.CurrentTile.x * tileWidth + tileWidth && hspeed > 0 or
	y + 24 >= global.CurrentTile.y * tileHeight + tileHeight && vspeed > 0 or
	x - 24 <= global.CurrentTile.x * tileWidth && hspeed < 0 or
	y - 24 <= global.CurrentTile.y * tileHeight && vspeed < 0
	{
		if EnemyState != EnemyStates.Damaged
		{
			ChangeDirection = true;
		}
		else
		{
			speed = global.EnemySpeeds.Still
			DistanceLeftToKnockBack = 0
		}
	}
}
else
{
	
	if x + 58 >= global.CurrentTile.x * tileWidth + tileWidth && hspeed > 0 or
	y + 58 >= global.CurrentTile.y * tileHeight + tileHeight && vspeed > 0 or
	x - 58 <= global.CurrentTile.x * tileWidth && hspeed < 0 or
	y - 58 <= global.CurrentTile.y * tileHeight && vspeed < 0
	{
		if EnemyState != EnemyStates.Damaged
		{
			ChangeDirection = true;
		}
		else
		{
			speed = global.EnemySpeeds.Still
			DistanceLeftToKnockBack = 0
		}
	}
}

if DamageDelay > 0
{
	DamageDelay -=1
}
if EnemyState != EnemyStates.Damaged and IsMenuVisible() = false
{
	image_speed = speed
}
else
{
	image_speed = 0
}

if HitPoints <= 0
{
	switch TriggerScriptName
	{
		case "PlainOfAndor_Boomerang" :
			if global.DeathAmountForTrigger.PlainOfAndor_Boomerang[1] > 0
			{
				global.DeathAmountForTrigger.PlainOfAndor_Boomerang[1] -= 1
			}
			if global.DeathAmountForTrigger.PlainOfAndor_Boomerang[1] = 0
			{
				Script_Trigger_PlainOfAndor_Boomerang() //Spawn Boomerang Spell Pickup
			}
			break
		case "TektiteCave_Ambush" :
			if global.DeathAmountForTrigger.TektiteCave_Ambush[1] > 0
			{
				global.DeathAmountForTrigger.TektiteCave_Ambush[1] -= 1
			}
			if global.DeathAmountForTrigger.TektiteCave_Ambush[1] = 0
			{
				Script_Trigger_TektiteCave_Ambush() //Spawn a bunch of Tektites
			}
			break
		case "ShrineOfEarth_UnderworldMapEarth" :
			if global.DeathAmountForTrigger.ShrineOfEarth_UnderworldMapEarth[1] > 0
			{
				global.DeathAmountForTrigger.ShrineOfEarth_UnderworldMapEarth[1] -= 1
			}
			if global.DeathAmountForTrigger.ShrineOfEarth_UnderworldMapEarth[1] = 0
			{
				Script_Trigger_ShrineOfEarth_UnderworldMapEarth() //Spawn UnderworldMap_Earth Treasure Pickup
			}
			break
		case "ShrineOfEarth_SardakBarrier" :
			var Color = "None"
			if object_get_name(object_index) = "Entity_Enemy_Sardak_Red"
			{ Color = "Red" }
			else if object_get_name(object_index) = "Entity_Enemy_Sardak_Blue"
			{ Color = "Blue" }
			else if object_get_name(object_index) = "Entity_Enemy_Sardak_Yellow"
			{ Color = "Yellow" }
			Script_Trigger_ShrineOfEarth_SardakBarrier(Color) //Remove Shrine of Earth Boss Barrier
			break
		case "ShrineOfIllusion_KeyVire" :
			if global.DeathAmountForTrigger.ShrineOfIllusion_KeyVire[1] > 0
			{
				global.DeathAmountForTrigger.ShrineOfIllusion_KeyVire[1] -= 1
			}
			if global.DeathAmountForTrigger.ShrineOfIllusion_KeyVire[1] = 0
			{
				Script_Trigger_ShrineOfIllusion_KeyVire() //Spawn Key Pickup
			}
			break
		case "ShrineOfIllusion_KeyMolluska" :
			if global.DeathAmountForTrigger.ShrineOfIllusion_KeyMolluska[1] > 0
			{
				global.DeathAmountForTrigger.ShrineOfIllusion_KeyMolluska[1] -= 1
			}
			if global.DeathAmountForTrigger.ShrineOfIllusion_KeyMolluska[1] = 0
			{
				Script_Trigger_ShrineOfIllusion_KeyMolluska() //Spawn Key Pickup
			}
			break
		case "ShrineOfIllusion_StalfosDoors" :
			if global.DeathAmountForTrigger.ShrineOfIllusion_StalfosDoors[1] > 0
			{
				global.DeathAmountForTrigger.ShrineOfIllusion_StalfosDoors[1] -= 1
			}
			if global.DeathAmountForTrigger.ShrineOfIllusion_StalfosDoors[1] = 0
			{
				Script_Trigger_ShrineOfIllusion_StalfosDoors() //Open Doors
			}
			break
		case "ShrineOfIllusion_StalfosSpikes" :
			if global.DeathAmountForTrigger.ShrineOfIllusion_StalfosSpikes[1] > 0
			{
				global.DeathAmountForTrigger.ShrineOfIllusion_StalfosSpikes[1] -= 1
			}
			if global.DeathAmountForTrigger.ShrineOfIllusion_StalfosSpikes[1] = 0
			{
				Script_Trigger_ShrineOfIllusion_StalfosSpikes() //Remove Spikes
			}
			break
		case "ShrineOfIllusion_PolsVoiceDoors" :
			if global.DeathAmountForTrigger.ShrineOfIllusion_PolsVoiceDoors[1] > 0
			{
				global.DeathAmountForTrigger.ShrineOfIllusion_PolsVoiceDoors[1] -= 1
			}
			if global.DeathAmountForTrigger.ShrineOfIllusion_PolsVoiceDoors[1] = 0
			{
				Script_Trigger_ShrineOfIllusion_PolsVoiceDoors() //Open Doors
			}
			break
		case "ShrineOfIllusion_CompassIllusion" :
			if global.DeathAmountForTrigger.ShrineOfIllusion_CompassIllusion[1] > 0
			{
				global.DeathAmountForTrigger.ShrineOfIllusion_CompassIllusion[1] -= 1
			}
			if global.DeathAmountForTrigger.ShrineOfIllusion_CompassIllusion[1] = 0
			{
				Script_Trigger_ShrineOfIllusion_CompassIllusion() //Spawn Compass_Illusion Treasure Pickup
			}
			break
		case "ShrineOfIllusion_UnderworldMapIllusionAndVireDoor" :
			if global.DeathAmountForTrigger.ShrineOfIllusion_UnderworldMapIllusionAndVireDoor[1] > 0
			{
				global.DeathAmountForTrigger.ShrineOfIllusion_UnderworldMapIllusionAndVireDoor[1] -= 1
			}
			if global.DeathAmountForTrigger.ShrineOfIllusion_UnderworldMapIllusionAndVireDoor[1] = 0
			{
				Script_Trigger_ShrineOfIllusion_UnderworldMapIllusionAndVireDoor() //Spawn UnderworldMap_Illusion Treasure Pickup
			}
			break
		case "ShrineOfIllusion_Knife" :
			if global.DeathAmountForTrigger.ShrineOfIllusion_Knife[1] > 0
			{
				global.DeathAmountForTrigger.ShrineOfIllusion_Knife[1] -= 1
			}
			if global.DeathAmountForTrigger.ShrineOfIllusion_Knife[1] = 0
			{
				Script_Trigger_ShrineOfIllusion_Knife() //Spawn Knife Treasure Pickup
			}
			break
		case "ShrineOfIllusion_BlackOrb" :
			if global.DeathAmountForTrigger.ShrineOfIllusion_BlackOrb[1] > 0
			{
				global.DeathAmountForTrigger.ShrineOfIllusion_BlackOrb[1] -= 1
			}
			if global.DeathAmountForTrigger.ShrineOfIllusion_BlackOrb[1] = 0
			{
				Script_Trigger_ShrineOfIllusion_BlackOrb() //Spawn Black Orb Treasure Pickup
			}
			break
	}
	
	instance_create_layer(x,y,"Temporary_AboveForeground",Entity_Particle_EnemyDefeat)
	if DropsItemOnDefeat = "All"
	{
		instance_create_layer(x,y,"ProjectilesParticlesAndItemDrops",Entity_Pickup_ItemDrops_All)
	}
	else if DropsItemOnDefeat = "GuaranteedHeart"
	{
		instance_create_layer(x,y,"ProjectilesParticlesAndItemDrops",Entity_Pickup_ItemDrops_GuaranteedHeart)
	}
	else if DropsItemOnDefeat = "5RubiesOrNothing"
	{
		instance_create_layer(x,y,"ProjectilesParticlesAndItemDrops",Entity_Pickup_ItemDrops_CanBe5Rubies)
	}
	instance_destroy();
	
}
