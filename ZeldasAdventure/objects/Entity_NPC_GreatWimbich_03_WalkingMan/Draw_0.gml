image_alpha = 0
if (!surface_exists(ForegroundClippingSurface))
{
    ForegroundClippingSurface = surface_create(384, 240);
}
surface_set_target(ForegroundClippingSurface);
draw_clear_alpha(c_black, 0);
draw_sprite(sprite_index,image_index,x - 10 * tileWidth,y - 13 * tileHeight)
gpu_set_blendmode_ext(bm_src_alpha,bm_inv_src_alpha);
gpu_set_blendequation(bm_subtract)
draw_sprite_ext(GreatWimbich_03_Above_Opaque,0,0,0,1,1,0,c_white,1)
gpu_set_blendequation(bm_normal);
surface_reset_target();
draw_surface(ForegroundClippingSurface,10 * tileWidth,13 * tileHeight)