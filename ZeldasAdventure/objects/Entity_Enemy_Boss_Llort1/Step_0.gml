if global.RemasteredMode = true
{
	visible = true
}
else
{
	if global.CameraIsPanning = true
	{
		visible = false
	}
	else
	{
		visible = true
	}
}

//If the player is on the same tile
if IsPlayerOnSameTile_EnemyOrNPC() = true
{
	//Activate
	if IsMenuVisible() = true
	{
		image_speed = 0
	}
	if global.CameraIsFading = false
	{		
		//Deal Damage to Player
		if global.CameraIsPanning = false and global.CameraIsFading = false and
		collision_ellipse(x + HitBox_Offset[0] - (HitBox_Attack[0]/2),y + HitBox_Offset[1] - (HitBox_Attack[1]/2),x + HitBox_Offset[0] + (HitBox_Attack[0]/2),y + HitBox_Offset[1] + (HitBox_Attack[1]/2),Entity_Player,true,true) and EnemyState != EnemyStates.Damaged and global.CanControlPlayer = true
		{
			if DeathAnimationCounter = -1
			{
				with Entity_Player
				{
					if DamageDelay = 0
					{
						DecreaseHP(other.Power - GetDefense())
						audio_play_sound_relative(SFX_Zelda_Damage,1000,false)
						
						if PlayerDeath_Start() = false // Check if player is dead, if not start damage animation
						{
							HitFromDirection = direction + 180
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
		}
		
		if IsInvincible = false and EnemyState != EnemyStates.Damaged
		{
			//Receive Damage from Player
			//Melee
			if collision_ellipse(x + HitBox_Offset[0] - (HitBox_Defense[0]/2),y + HitBox_Offset[1] - (HitBox_Defense[1]/2),x + HitBox_Offset[0] + (HitBox_Defense[0]/2),y + HitBox_Offset[1] + (HitBox_Defense[1]/2),Entity_Hitbox_Spell_Wand,true,true)
			{
				if DamageDelay = 0
				{
					var ReceivedDamage = GetPower() - Defense
					if ReceivedDamage > 0
					{
						///Reduce HitPoints, play damage sound
						audio_play_sound_relative(SFX_Enemy_Damage,1000,false)
						HitPoints -= ReceivedDamage
						EnemyState = EnemyStates.Damaged
						StartDamageAnimation = true
					}
					else
					{
						audio_play_sound_relative(SFX_Enemy_Immune,1000,false)
						EnemyState = EnemyStates.Damaged
						StartImmuneAnimation = true
					}
					///Reset DamageDelay
					DamageDelay = 1 * FrameRate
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
					if DamageDelay = 0
					{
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
						
						if ReceivedDamage > 0
						{
							///Reduce HitPoints, play damage sound
							HitPoints -= ReceivedDamage
							audio_play_sound_relative(SFX_Enemy_Damage,1000,false)
							EnemyState = EnemyStates.Damaged
							StartDamageAnimation = true
						}
						else
						{
							audio_play_sound_relative(SFX_Enemy_Immune,1000,false)
							EnemyState = EnemyStates.Damaged
							StartImmuneAnimation = true
						}
						
						if HitProjectile.DestroyOnEnemyImpact = true
						{
							instance_destroy(HitProjectile)
						}
						///Reset DamageDelay
						DamageDelay = 1 * FrameRate
					}
				}
			}
		}
		else
		{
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
					if HitProjectile.DestroyOnEnemyImpact = true
					{
						instance_destroy(HitProjectile)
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
		CanContinue = false;
		FrameIndex = 0;
		x = OriginX;
		y = OriginY;
		image_index = 0;
		direction = 90;
		HitPoints = 60; //Reset Boss HitPoints
	}
	speed = global.EnemySpeeds.Still;
	image_speed = 0;
}


if EnemyState = EnemyStates.Damaged
{
	speed = 0
	//Damage Animation
	timerDuration -= 1
	if timerDuration = 0 and timerIndex > 0
	{
		timerIndex += 1
		if timerIndex = 6
		{
			if DeathAnimationCounter = -1
			{
				timerIndex = 0
				EnemyState = EnemyStates.Move
			}
			else
			{
				if DeathAnimationCounter > 0
				{
					DeathAnimationCounter -=1
					timerIndex = 1
					if DeathAnimationCounter = 1 and Register_Registered(Registers.Llort_Defeated) = false
					{
						Register_Add(Registers.Llort_Defeated)
					}
				}
				else
				{
					instance_destroy();
				}
			}
		}
		timerDuration = 4
	}
	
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

if HitPoints <= 0 and EnemyState != EnemyStates.Damaged
{
	EnemyState = EnemyStates.Damaged
	StartDeathAnimation = true
	
}
