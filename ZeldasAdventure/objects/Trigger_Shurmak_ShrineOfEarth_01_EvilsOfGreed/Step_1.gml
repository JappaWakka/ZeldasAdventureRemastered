if Register_Registered(Registers.Llort_Defeated) = true or (IsPlayerOnSameTile() = true and global.PlayerIsDead = true)
{
	instance_destroy()
}