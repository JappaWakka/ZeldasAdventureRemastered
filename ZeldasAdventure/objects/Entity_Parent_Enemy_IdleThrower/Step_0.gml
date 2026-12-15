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
if IsPlayerOnSameTile_EnemyOrNPC() = true && global.CameraIsFading = false
{
	//Activate
	if direction <> StartDirection
	{
		direction = StartDirection
	}
	//Wait for next attack
	if image_speed = 1
	{
		if StillFrame > 0
		{
			if (floor(image_index) >= image_number - 1)
			{			
				image_index = 0
			}
			else if (floor(image_index) = StillFrame and PreviousFrame <> StillFrame)
			{
				image_index = StillFrame
				image_speed = 0
				if EnemyState = EnemyStates.Idle and alarm[1] = -1
				{
					alarm_set(1, round(random_range(MinThrowDelay, MaxThrowDelay)));
				}
				PreviousFrame = floor(image_index)
			}
		}
		else if (floor(image_index) >= image_number - 1)
		{
			image_index = StillFrame
			image_speed = 0
			if EnemyState = EnemyStates.Idle and alarm[1] = -1
			{
				alarm_set(1, round(random_range(MinThrowDelay, MaxThrowDelay)));
			}
		}
	}
	else
	{
		if EnemyState = EnemyStates.Idle and alarm[1] = -1
		{
			alarm_set(1, round(random_range(MinThrowDelay, MaxThrowDelay)));
		}
	}
	
	if EnemyState = EnemyStates.Attack && floor(image_index) = ThrowProjectileFrame and IsMenuVisible() = false
	{
		if global.EnemySoundPlaying = false
		{
			if global.EnemySound[0] = -1 and global.EnemySound[1] = -1
			{
				global.EnemySound = [EnemySoundName,x]
			}
			else
			{
				if irandom_range(0,100) <= 50
				{
					global.EnemySound = [EnemySoundName,x]
				}
			}
		}
		var xOffset = 0
		var yOffset = 0
		switch direction
		{
			case global.Directions.East :
				xOffset = 16
				break;
			case global.Directions.West :
				xOffset = -16
				break;
			case global.Directions.North :
				yOffset = -16
				break;
			case global.Directions.South :
				yOffset = 16
				break;
		}
		var Projectile = instance_create_layer(x + xOffset,y + yOffset,"ProjectilesParticlesAndItemDrops",ProjectileAsset)
		Projectile.direction = direction
		EnemyState = EnemyStates.Idle
	}
	
	if IsMenuVisible() = false
	{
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
					
					var ReceivedDamage = GetPower() - Defense
					if ReceivedDamage >= HealthPerHalfHeart * 0.7
					{
						///Reduce HitPoints, play damage sound
						HitPoints -= ReceivedDamage
						audio_play_sound_relative(SFX_Enemy_Damage,1000,false)
						PreviousState = EnemyState
						EnemyState = EnemyStates.Damaged
						StartDamageAnimation = true
						HitFromDirection = Entity_Player.Facing
					}
					else
					{
						///Reduce HitPoints, play no or not enough damage sound
						HitPoints -= ReceivedDamage
						audio_play_sound_relative(SFX_Enemy_Immune,1000,false)
						PreviousState = EnemyState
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
							PreviousState = EnemyState
							EnemyState = EnemyStates.Damaged
							StartDamageAnimation = true
							HitFromDirection = HitProjectile.direction
						}
						else
						{
							///Reduce HitPoints, play no or not enough damage sound
							HitPoints -= ReceivedDamage
							audio_play_sound_relative(SFX_Enemy_Immune,1000,false)
							PreviousState = EnemyState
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
		if path_index != -1
		{
			path_speed = 0
			path_end()
		}
		x = OriginX;
		y = OriginY;
		image_index = 0;
		PreviousFrame = 0;
	}
	speed = global.EnemySpeeds.Still;
	EnemyState = EnemyStates.Idle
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
		if PreviousState = EnemyStates.Attack
		{
			image_speed = 1
		}
		EnemyState = PreviousState
		ChangeDirection = true
	}
	timerDuration = 4
}
if timerIndex >= 1 or DistanceLeftToKnockBack > 0
{
	direction = HitFromDirection
	speed = d(4)
	DistanceLeftToKnockBack -= speed
	image_speed = 0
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
if HitPoints <= 0
{
	//switch TriggerScriptName
	//{
		//case "PlainOfAndor_Boomerang" :
		//	if global.DeathAmountForTrigger.PlainOfAndor_Boomerang[1] > 0
		//	{
		//		global.DeathAmountForTrigger.PlainOfAndor_Boomerang[1] -= 1
		//	}
		//	if global.DeathAmountForTrigger.PlainOfAndor_Boomerang[1] = 0
		//	{
		//		Script_Trigger_PlainOfAndor_Boomerang() //Spawn Boomerang Spell Pickup
		//	}
		//	break
	//}
	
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
