///Add Celestial Sign to Inventory
Item_Add(CelestialSigns.Illusion,2)
FillHP(false,true)
IncreaseMaxHealth()
ResetDeathAmountForTriggers()
global.StartCutscene = "Shrine_Illusion"
global.FadeProgress = 0
instance_destroy()