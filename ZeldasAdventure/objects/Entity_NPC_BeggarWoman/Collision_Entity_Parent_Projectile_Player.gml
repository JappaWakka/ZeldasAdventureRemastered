if global.RemasteredMode = true and global.CurrentDialogue_Asset = Dialog_None and Register_Registered(Registers.BeggarWoman_Attacked) = false
{
	sprite_index = Sprite_NPC_BeggarWoman_Angry
	EnableAnimationAlarm = false
	Animating = true
	global.CurrentDialogue_Asset = Dialog_PlainOfAndor_13_BeggarWoman_WhenAttacked
	global.CurrentDialogue_ID = audio_play_sound_relative(global.CurrentDialogue_Asset,500,false)
	Register_Add(Registers.BeggarWoman_Attacked,true)
}