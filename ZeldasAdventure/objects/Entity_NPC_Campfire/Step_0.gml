if IsPlayerOnSameTile(true,false) = false
{
	if Register_Registered(Registers.Enid_StolenHeart) = true and global.CameraIsPanning = false
	{
		instance_destroy()
	}
}
