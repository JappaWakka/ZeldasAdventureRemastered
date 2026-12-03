if Register_Registered(Registers.Pasquinade_Defeated) = true
{
	visible = false
	if instance_exists(Collision_ShrineOfIllusion_24_BossDoors) = true
	{
		instance_deactivate_object(Collision_ShrineOfIllusion_24_BossDoors)
	}
}
else
{
	visible = true
	if instance_exists(Collision_ShrineOfIllusion_24_BossDoors) = false
	{
		instance_activate_object(Collision_ShrineOfIllusion_24_BossDoors)
	}
}