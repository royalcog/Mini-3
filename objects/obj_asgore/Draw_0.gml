draw_self();

// "!" just above his head
if (exc_t > 0)
{
    draw_sprite_ext(spr_exc, 0, x, y - sprite_height - 6 - sprite_get_height(spr_exc) * image_yscale, image_xscale, image_yscale, 0, c_white, 1);
}