if DrawHitBox = true
{
	draw_set_colour(c_red)
	draw_ellipse(x + HitBox_Offset[0] - (HitBox_Attack[0]/2),y + HitBox_Offset[1] - (HitBox_Attack[1]/2),x + HitBox_Offset[0] + (HitBox_Attack[0]/2),y + HitBox_Offset[1] + (HitBox_Attack[1]/2),true)
	draw_set_colour(c_blue)
	draw_ellipse(x + HitBox_Offset[0] - (HitBox_Defense[0]/2),y + HitBox_Offset[1] - (HitBox_Defense[1]/2),x + HitBox_Offset[0] + (HitBox_Defense[0]/2),y + HitBox_Offset[1] + (HitBox_Defense[1]/2),true)
	draw_set_colour(c_white)
}

if StartDamageAnimation = true
{
	timerDuration = 4
	timerIndex = 1
	DistanceLeftToKnockBack = KnockbackDistance
	StartDamageAnimation = false
	DamageOrImmune = "Damage"
}
if StartImmuneAnimation = true
{
	timerDuration = 4
	timerIndex = 1
	DistanceLeftToKnockBack = 0
	DamageOrImmune = "Immune"
	StartImmuneAnimation = false
}
if StartDeathAnimation = true
{
	DeathAnimationCounter = 2
	timerDuration = 4
	timerIndex = 1
	StartDeathAnimation = false
	DamageOrImmune = "Damage"
	if instance_number(Entity_Particle_BossDefeat) = 0
	{
		instance_create_layer(x+HitBox_Offset[0],y+HitBox_Offset[1],"Temporary_AboveForeground",Entity_Particle_BossDefeat)
	}
	
}
switch timerIndex
{
	case 1 :
	{
		image_alpha = 0;
		draw_self();
		break;
	}
	case 2 :
	{
		image_alpha = 1;
		draw_self();
		break;
	}
	case 3 :
	{
		shader_set(Shader_ColorOverlay);
		shader_set_uniform_f(_uniMix, 1);
		if DamageOrImmune = "Damage"
		{
			shader_set_uniform_f_array(_uniColor, global.ColorYellow);
		}
		else
		{
			shader_set_uniform_f_array(_uniColor, global.ColorBlue);
		}
		draw_self();
		shader_reset();
		break;
	}
	case 4 :
	{
		draw_self();
		break;
	}
	case 5 :
	{
		shader_set(Shader_ColorOverlay);
		shader_set_uniform_f(_uniMix, 1);
		if DamageOrImmune = "Damage"
		{
			shader_set_uniform_f_array(_uniColor, global.ColorRed);
		}
		else
		{
			shader_set_uniform_f_array(_uniColor, global.ColorBlue);
		}
		draw_self();
		shader_reset();
		break;
	}
	case 0 :
	{
		draw_self();
		break;
	}
}