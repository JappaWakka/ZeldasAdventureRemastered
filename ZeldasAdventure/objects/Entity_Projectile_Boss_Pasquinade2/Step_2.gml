if x = EndPosition[0] and y = EndPosition[1]
{
	instance_create_layer(x,y,"ProjectilesParticlesAndItemDrops",Entity_Particle_ProjectileDestroy)
	instance_destroy()
}

depth = GetCurrentDepth()