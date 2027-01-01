if global.RemasteredMode = true
{
	if Item_FindIndex(Treasures.ZolaRepellent,0) = -1 
	{
		visible = true
	}
}
else
{
	if global.CameraIsPanning = true or IsPlayerOnSameTile() = false
	{
		visible = false
	}
	else
	{
		if Item_FindIndex(Treasures.ZolaRepellent,0) = -1 
		{
			visible = true
		}
	}
}
if IsPlayerOnSameTile() = true
{
	if Item_FindIndex(Treasures.ZolaRepellent,0) = -1 
	{
		if variable_instance_exists(id, "ItemCost")
		{
			if place_meeting(x,y,Entity_Player)
			{
				if ItemCost.Animate = false
				{
					ItemCost.visible = true
				}
				PlayerInBuyRange = true
				ItemCost.Animate = true
			}
			else
			{
				ItemCost.Animate = false
				PlayerInBuyRange = false
			}
		}
		else
		{
			ItemCost = instance_create_layer(x,y,"ItemCosts",Entity_ItemCost)
			ItemCost.Price = 100
		}
		
		
		if IsMenuVisible() = false
		and global.CurrentDialogue_Asset = Dialog_None
		and variable_instance_exists(id, "ItemCost")
		{
			if global.RemasteredMode = false and Entity_Player.IsAttacking = false
			{
				if input_check_pressed("action1") = true or input_check_pressed("action2") = true
				{
					if global.CurrentItem[0] = 0 && Item_FindValue(global.CurrentItem[1],0) = Treasures.Rubies and PlayerInBuyRange = true
					{
						if global.CurrentRubies >= ItemCost.Price
						{
							RemoveRubies(ItemCost.Price);
							audio_play_sound_relative(SFX_Pickup_Item,ItemCost.Price,false)
							Item_Add(Treasures.ZolaRepellent,0)
							
							if global.CurrentTile.x = 21 && global.CurrentTile.y = 13 //Vendoss
							{
								if Register_Registered(Registers.SwampRat_ThatWasSmart) = false
								{
									//global.CurrentDialogue_Asset = Dialog_BarachnoMarsh_03_SwampRat_ThatWasSmart
									//global.CurrentDialogue_ID = audio_play_sound_relative_toentity(Entity_NPC_SwampRat,global.CurrentDialogue_Asset,500,false)
									//Register_Add(Registers.SwampRat_ThatWasSmart,true)
								}
							}
							instance_create_layer(x,y,"ProjectilesParticlesAndItemDrops",Entity_Particle_Pickup_Disappear)
							visible = false
						}
						else
						{
							audio_play_sound_relative(SFX_Use_Error,100,false);
						}
					}
					
				}
			}
			if global.RemasteredMode = true and Entity_Player.IsAttacking = false
			{
				if input_check_pressed("action2") = true
				{
					if global.CurrentRubies >= ItemCost.Price and PlayerInBuyRange = true
					{
						RemoveRubies(ItemCost.Price);
						audio_play_sound_relative(SFX_Pickup_Item,ItemCost.Price,false)
						Item_Add(Treasures.ZolaRepellent,0)
						
						if global.CurrentTile.x = 5 && global.CurrentTile.y = 25 //Forest of Ogham
						{
							if Register_Registered(Registers.SwampRat_ThatWasSmart) = false
							{
								//global.CurrentDialogue_Asset = Dialog_BarachnoMarsh_03_SwampRat_ThatWasSmart
								//global.CurrentDialogue_ID = audio_play_sound_relative_toentity(Entity_NPC_SwampRat,global.CurrentDialogue_Asset,500,false)
								//Register_Add(Registers.SwampRat_ThatWasSmart,true)
							}
						}
						instance_create_layer(x,y,"ProjectilesParticlesAndItemDrops",Entity_Particle_Pickup_Disappear)
						visible = false
					}
				}
			}
		}
		
	}
	else
	{
		if variable_instance_exists(id, "ItemCost")
		{
			instance_destroy(ItemCost)
		}
		instance_destroy()
	}
}
else
{
	if Item_FindIndex(Treasures.ZolaRepellent,0) <> -1 
	{
		if variable_instance_exists(id, "ItemCost")
		{
			instance_destroy(ItemCost)
		}
		instance_destroy()
	}
}