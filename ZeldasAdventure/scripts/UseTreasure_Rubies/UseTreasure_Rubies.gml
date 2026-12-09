// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function UseTreasure_Rubies()
{
	//BeggarWoman
	if global.CurrentTile.x = 9 && global.CurrentTile.y = 21
	{
		//If you already have the Firestorm Spell
		if Item_FindIndex(Spells.Firestorm,1) <> -1 or (Register_Registered(Registers.BeggarWoman_Paid) = true and global.CurrentDialogue_Asset = Dialog_None)
		{
			if global.RemasteredMode = true
			{
				return false
			}
			else
			{
				audio_play_sound_relative(SFX_Use_Error,100,false);
			}
		}
	}
	//Mobilin's Head Inn
	else if global.CurrentTile.x = 10 && global.CurrentTile.y = 21
	{
		//If you already have the Spell of Calm
		if Item_FindIndex(Spells.Calm,1) <> -1 and instance_exists(Entity_Particle_Pickup_Disappear) = false
		{
			if global.RemasteredMode = true
			{
				return false
			}
			else
			{
				audio_play_sound_relative(SFX_Use_Error,100,false);
			}
		}
		else
		{
			var PlayerInBuyRange = false
			if instance_number(Parent_BuyableItem) > 0
			{
				for (var i = 0; i < instance_number(Parent_BuyableItem); ++i;)
				{
				    var BuyableItem = instance_find(Parent_BuyableItem,i);
					if BuyableItem.PlayerInBuyRange = true and BuyableItem.visible = true
					{
						PlayerInBuyRange = true
						break
					}
				}
			}
			if PlayerInBuyRange = false and instance_exists(Entity_Particle_Pickup_Disappear) = false
			{
				if global.RemasteredMode = true
				{
					return false
				}
				else
				{
					audio_play_sound_relative(SFX_Use_Error,100,false);
				}
			}
			else
			{
				return true
			}
		}
	}
	//Forest of Ogham Shop
	else if global.CurrentTile.x = 5 && global.CurrentTile.y = 25
	{
		//If you already have both the Magic Shield and Candle
		if Item_FindIndex(Treasures.MagicShield,0) <> -1 && Item_FindIndex(Treasures.Candle,0) <> -1 and instance_exists(Entity_Particle_Pickup_Disappear) = false
		{
			if global.RemasteredMode = true
			{
				return false
			}
			else
			{
				audio_play_sound_relative(SFX_Use_Error,100,false);
			}
		}
		else
		{
			var PlayerInBuyRange = false
			if instance_number(Parent_BuyableItem) > 0
			{
				for (var i = 0; i < instance_number(Parent_BuyableItem); ++i;)
				{
				    var BuyableItem = instance_find(Parent_BuyableItem,i);
					if BuyableItem.PlayerInBuyRange = true and BuyableItem.visible = true
					{
						PlayerInBuyRange = true
						break
					}
				}
			}
			if PlayerInBuyRange = false and instance_exists(Entity_Particle_Pickup_Disappear) = false
			{
				if global.RemasteredMode = true
				{
					return false
				}
				else
				{
					audio_play_sound_relative(SFX_Use_Error,100,false);
				}
			}
			else
			{
				return true
			}
		}
	}
	//Wimbich Town Merchant
	else if global.CurrentTile.x = 10 && global.CurrentTile.y = 13
	{
		//If you already have both the Life Potion and the Candle
		if Item_FindIndex(Treasures.LifePotion,0) <> -1 && Item_FindIndex(Treasures.Candle,0) <> -1 and instance_exists(Entity_Particle_Pickup_Disappear) = false
		{
			if global.RemasteredMode = true
			{
				return false
			}
			else
			{
				audio_play_sound_relative(SFX_Use_Error,100,false);
			}
		}
		else
		{
			var PlayerInBuyRange = false
			if instance_number(Parent_BuyableItem) > 0
			{
				for (var i = 0; i < instance_number(Parent_BuyableItem); ++i;)
				{
				    var BuyableItem = instance_find(Parent_BuyableItem,i);
					if BuyableItem.PlayerInBuyRange = true and BuyableItem.visible = true
					{
						PlayerInBuyRange = true
						break
					}
				}
			}
			if PlayerInBuyRange = false and instance_exists(Entity_Particle_Pickup_Disappear) = false
			{
				if global.RemasteredMode = true
				{
					return false
				}
				else
				{
					audio_play_sound_relative(SFX_Use_Error,100,false);
				}
			}
			else
			{
				return true
			}
		}
	}
	//Wimbich General Store
	else if global.CurrentTile.x = 7 && global.CurrentTile.y = 11
	{
		//If you already have the Bone
		if Item_FindIndex(Treasures.Bone,0) <> -1 and instance_exists(Entity_Particle_Pickup_Disappear) = false
		{
			audio_play_sound_relative(SFX_Use_Error,100,false);
		}
		else
		{
			var PlayerInBuyRange = false
			if instance_number(Parent_BuyableItem) > 0
			{
				for (var i = 0; i < instance_number(Parent_BuyableItem); ++i;)
				{
				    var BuyableItem = instance_find(Parent_BuyableItem,i);
					if BuyableItem.PlayerInBuyRange = true and BuyableItem.visible = true
					{
						PlayerInBuyRange = true
						break
					}
				}
			}
			if PlayerInBuyRange = false and instance_exists(Entity_Particle_Pickup_Disappear) = false
			{
				if global.RemasteredMode = true
				{
					return false
				}
				else
				{
					audio_play_sound_relative(SFX_Use_Error,100,false);
				}
			}
			else
			{
				return true
			}
		}
	}
	//Wimbich Magic Shop
	else if global.CurrentTile.x = 8 && global.CurrentTile.y = 11
	{
		//If you already have the Jade Amulet, Turquoise Ring and Rings of Fire
		if Item_FindIndex(Spells.JadeAmulet,1) <> -1 && Item_FindIndex(Spells.TurquoiseRing,1) <> -1 && Item_FindIndex(Spells.RingsOfFire,1) <> -1 and instance_exists(Entity_Particle_Pickup_Disappear) = false
		{
			audio_play_sound_relative(SFX_Use_Error,100,false);
		}
		else
		{
			var PlayerInBuyRange = false
			if instance_number(Parent_BuyableItem) > 0
			{
				for (var i = 0; i < instance_number(Parent_BuyableItem); ++i;)
				{
				    var BuyableItem = instance_find(Parent_BuyableItem,i);
					if BuyableItem.PlayerInBuyRange = true and BuyableItem.visible = true
					{
						PlayerInBuyRange = true
						break
					}
				}
			}
			if PlayerInBuyRange = false and instance_exists(Entity_Particle_Pickup_Disappear) = false
			{
				if global.RemasteredMode = true
				{
					return false
				}
				else
				{
					audio_play_sound_relative(SFX_Use_Error,100,false);
				}
			}
			else
			{
				return true
			}
		}
	}
	//Wimbich Smithy
	else if global.CurrentTile.x = 9 && global.CurrentTile.y = 11
	{
		//If you already have the Candle
		if Item_FindIndex(Treasures.Candle,0) <> -1 and instance_exists(Entity_Particle_Pickup_Disappear) = false
		{
			audio_play_sound_relative(SFX_Use_Error,100,false);
		}
		else
		{
			var PlayerInBuyRange = false
			if instance_number(Parent_BuyableItem) > 0
			{
				for (var i = 0; i < instance_number(Parent_BuyableItem); ++i;)
				{
				    var BuyableItem = instance_find(Parent_BuyableItem,i);
					if BuyableItem.PlayerInBuyRange = true and BuyableItem.visible = true
					{
						PlayerInBuyRange = true
						break
					}
				}
			}
			if PlayerInBuyRange = false and instance_exists(Entity_Particle_Pickup_Disappear) = false
			{
				if global.RemasteredMode = true
				{
					return false
				}
				else
				{
					audio_play_sound_relative(SFX_Use_Error,100,false);
				}
			}
			else
			{
				return true
			}
		}
	}
	//Plain of Donora Gate
	
	//ENABLE IN BETA 3
	
	//else if global.CurrentTile.x = 16 && global.CurrentTile.y = 14
	//{
	//	//If you already paid the fee
	//	if Register_Registered(Registers.YalzanTheStern_PaidFee) = true and instance_exists(Collision_PlainOfDonoraGate) = false
	//	{
	//		if global.RemasteredMode = true
	//		{
	//			return false
	//		}
	//		else
	//		{
	//			audio_play_sound_relative(SFX_Use_Error,100,false);
	//		}
	//	}
	//}
	
	//Kron the Pegleg
	else if global.CurrentTile.x = 15 && global.CurrentTile.y = 11
	{
		//If you already have the Life Potion
		if Item_FindIndex(Treasures.LifePotion,0) <> -1 and instance_exists(Entity_Particle_Pickup_Disappear) = false
		{
			if global.RemasteredMode = true
			{
				return false
			}
			else
			{
				audio_play_sound_relative(SFX_Use_Error,100,false);
			}
		}
		else
		{
			var PlayerInBuyRange = false
			if instance_number(Parent_BuyableItem) > 0
			{
				for (var i = 0; i < instance_number(Parent_BuyableItem); ++i;)
				{
				    var BuyableItem = instance_find(Parent_BuyableItem,i);
					if BuyableItem.PlayerInBuyRange = true and BuyableItem.visible = true
					{
						PlayerInBuyRange = true
						break
					}
				}
			}
			if PlayerInBuyRange = false and instance_exists(Entity_Particle_Pickup_Disappear) = false
			{
				if global.RemasteredMode = true
				{
					return false
				}
				else
				{
					audio_play_sound_relative(SFX_Use_Error,100,false);
				}
			}
			else
			{
				return true
			}
		}
	}
	else
	{
		if global.RemasteredMode = true
		{
			return false
		}
		else
		{
			audio_play_sound_relative(SFX_Use_Error,100,false);
		}
	}

}