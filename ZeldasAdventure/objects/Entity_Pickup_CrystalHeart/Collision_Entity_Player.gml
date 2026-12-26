/// @description Pickup
if x >= 16 * tileWidth && x < 16 * tileWidth + tileWidth &&
y >= 10 * tileHeight && y < 10 * tileHeight + tileHeight
{
	Register_Add(Registers.CrystalHeart_TreeTrunkCave)
}
if x >= 5 * tileWidth && x < 5 * tileWidth + tileWidth &&
y >= 9 * tileHeight && y < 9 * tileHeight + tileHeight
{
	Register_Add(Registers.CrystalHeart_ForestOfCanvula)
}
if x >= 18 * tileWidth && x < 18 * tileWidth + tileWidth &&
y >= 17 * tileHeight && y < 17 * tileHeight + tileHeight
{
	Register_Add(Registers.CrystalHeart_MysteryIsland)
}
FillHP(false,true)
IncreaseMaxHealth()
instance_create_layer(x,y,"ProjectilesParticlesAndItemDrops",Entity_Particle_Pickup_Disappear)
audio_play_sound_relative(SFX_Pickup_Item,1000,false);
instance_destroy();