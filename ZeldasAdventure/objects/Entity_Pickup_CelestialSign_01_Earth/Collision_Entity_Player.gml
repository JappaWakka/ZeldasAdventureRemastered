///Add Celestial Sign to Inventory
Item_Add(CelestialSigns.Earth,2)
FillHP(false,true)
IncreaseMaxHealth()
ResetDeathAmountForTriggers()
global.StartCutscene = "Shrine_Earth"
global.FadeProgress = 0
instance_destroy()