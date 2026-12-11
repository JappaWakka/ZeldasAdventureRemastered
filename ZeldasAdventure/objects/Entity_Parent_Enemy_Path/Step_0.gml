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
		if alarm[1] = -1
		{
			alarm_set(1, round(random_range(2 * FrameRate,3.5 * FrameRate)))
		}
		//Play sound
		if Script_AggroRange() = true and CanMakeSound = true
		{
			if global.EnemySoundPlaying = false
			{
				if global.EnemySound[0] = -1 and global.EnemySound[1] = -1
				{
					global.EnemySound = [EnemySoundName,x]
					CanMakeSound = false
				}
				else
				{
					if irandom_range(0,100) <= 50
					{
						global.EnemySound = [EnemySoundName,x]
						CanMakeSound = false
					}
				}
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
						if CanContinue = true
						{
							ReturnPointPosition = CurrentCoordinates;
							CanContinue = false;
						}
						else
						{
							ReturnPointPosition = [x,y];
						}
					}
					var ReceivedDamage = GetPower() - Defense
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
						if ReturnToPoint = true and ReturnPointPosition[0] = -1 and ReturnPointPosition[1] = -1
						{
							if CanContinue = true
							{
								ReturnPointPosition = CurrentCoordinates;
								CanContinue = false;
							}
							else
							{
								ReturnPointPosition = [x,y];
							}
						}
						
						///Reduce HitPoints, play damage sound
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
	if IsMenuVisible() = false
	{
		CanContinue = false;
		direction = 90;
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

//Don't move outside of the current tile
if x + 24 >= global.CurrentTile.x * tileWidth + tileWidth && hspeed > 0 or
y + 24 >= global.CurrentTile.y * tileHeight + tileHeight && vspeed > 0 or
x - 24 <= global.CurrentTile.x * tileWidth && hspeed < 0 or
y - 24 <= global.CurrentTile.y * tileHeight && vspeed < 0
{
	if EnemyState = EnemyStates.Damaged
	{
		speed = global.EnemySpeeds.Still
		DistanceLeftToKnockBack = 0
	}
}

if DamageDelay > 0
{
	DamageDelay -=1
}
if EnemyState = EnemyStates.Damaged
{
	image_speed = 0
}

if HitPoints <= 0
{
	switch TriggerScriptName
	{
		case "ShrineOfEarth_CompassEarth" :
			if global.DeathAmountForTrigger.ShrineOfEarth_CompassEarth[1] > 0
			{
				global.DeathAmountForTrigger.ShrineOfEarth_CompassEarth[1] -= 1
			}
			if global.DeathAmountForTrigger.ShrineOfEarth_CompassEarth[1] = 0
			{
				Script_Trigger_ShrineOfEarth_CompassEarth() //Spawn Compass_Earth Treasure Pickup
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
