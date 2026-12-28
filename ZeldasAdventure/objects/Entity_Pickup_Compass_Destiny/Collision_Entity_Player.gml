///Add Compass_Destiny to Inventory
if PathHasEnded = true
{
	audio_play_sound_relative(SFX_Pickup_Item,100,false)
	Item_Add(Treasures.Compass_Destiny,0)
	
	instance_create_layer(x,y,"ProjectilesParticlesAndItemDrops",Entity_Particle_Pickup_Disappear)
	instance_destroy()
}
