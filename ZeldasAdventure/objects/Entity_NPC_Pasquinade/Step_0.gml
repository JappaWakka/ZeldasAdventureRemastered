if IsPlayerOnSameTile() = true
{
	if Register_Registered(Registers.Pasquinade_LookToYourHeart) = true
	{
		if global.CurrentDialogue_Asset != Dialog_None
		{
			global.CanControlPlayer = false;
		}
		else
		{
			global.CanControlPlayer = true;
			instance_create_layer(x+90,y+60,"ProjectilesParticlesAndItemDrops",Entity_Particle_Pickup_Disappear)
			instance_destroy();
		}
	}
}
else
{
	if Register_Registered(Registers.Pasquinade_Defeated) = true
	{
		instance_destroy()
	}
}
