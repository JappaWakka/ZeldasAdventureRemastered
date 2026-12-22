function UseTreasure_Compass_Destiny()
{
	if global.CurrentMap = Maps.Overworld and global.CameraIsPanning = false
	{
		global.CompassWarp = "ShrineOfDestiny_Outside_Warp"
		global.FadeProgress = 3
	}
	else
	{
		audio_play_sound_relative(SFX_Use_Error,100,false)
	}
							
}