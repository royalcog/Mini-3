draw_self();

// "!" just above her head (her sprite's origin is its top-left corner)
if (exc_t > 0)
{
    draw_sprite_ext(spr_exc, 0, x + sprite_width / 2, y - 6 - sprite_get_height(spr_exc) * image_yscale, image_yscale, image_yscale, 0, c_white, 1);
}