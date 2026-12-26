///@description Set Initial Stuff
if room = Room_Overworld
{
	instance_create_layer(Entity_Player.x,Entity_Player.y,"PlayerAndNPCParent",Entity_Collision_Player)
	SetLocalizedMapSprites()
}
Camera_Init(global.SwappedBetweenDimensions)

//Define Alarms, enable looping
ChangeRubyAlarms = create_alarm_array(2);
ChangeRubyAlarms[0] = new Alarm(1, ChangeRubyAmount, true);
ChangeRubyAlarms[1] = new Alarm(15, PlayRubySound, true);

if global.SwappedBetweenDimensions = true
{	
	global.HasSpawned = true
}
else
{
	global.HasSpawned = false
}
if room != Room_Overworld
{
	global.PlayerIsDead = false
}
if global.PlayerIsDead = false
{
	global.HasResetEnemies = true
}
DoFillHearts = false
DoFairyHeal = false
DoPlayHeartFillSound = false
FillHeartsAlarms = create_alarm_array(3);
FillHeartsAlarms[0] = new Alarm(6, IncreaseHP, true); //Life Potion
FillHeartsAlarms[1] = new Alarm(15, PlayOriginalHeartFillSound, true); //Life Potion
FillHeartsAlarms[2] = new Alarm(75, IncreaseHP, true); //Fairy Fountain