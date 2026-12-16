if Register_Registered(Registers.Pasquinade_Defeated) = true or (IsPlayerOnSameTile() = true and global.PlayerIsDead = true)
{
	instance_destroy()
}