/// @description Pickup
switch EnemyDropType
{
	case "Ruby_5" :
		if WandCanPickUp = true
		{
			AddRubies(5);
			instance_create_layer(x,y,"ProjectilesParticlesAndItemDrops",Entity_Particle_Pickup_Disappear)
			instance_destroy();
		}
		break;
	
	case "Ruby_10" :
		if WandCanPickUp = true
		{
			AddRubies(10);
			instance_create_layer(x,y,"ProjectilesParticlesAndItemDrops",Entity_Particle_Pickup_Disappear)
			instance_destroy();
		}
		break;
		
	case "Heart" :
		IncreaseHP(20,false);
		audio_play_sound_relative(SFX_Pickup_Heart,1000,false);
		instance_create_layer(x,y,"ProjectilesParticlesAndItemDrops",Entity_Particle_Pickup_Disappear)
		instance_destroy();
		break;
}