HasTalked = false
if Register_Registered(Registers.SquireGrip_SoBusyGotToGo) = true and global.RemasteredMode = true and global.CameraIsPanning = false
{
	instance_destroy(Entity_NPC_SquireGrip)
	instance_destroy()
}