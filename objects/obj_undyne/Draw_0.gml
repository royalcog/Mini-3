// falling: she tips over around her feet and ends up lying on the floor, centred where she stood
var _a = 90 * fall * fall;          // speeds up as she goes over
var _s = dsin(_a);
var _x = x + shake_x + (sprite_yoffset / 2) * _s;
var _y = y - walk_back - sprite_xoffset * _s;

draw_sprite_ext(sprite_index, image_index, _x, _y, image_xscale, image_yscale, _a, image_blend, image_alpha);

// hit flash
if (flash > 0)
{
    gpu_set_fog(true, c_white, 0, 0);
    draw_sprite_ext(sprite_index, image_index, _x, _y, image_xscale, image_yscale, _a, c_white, 1);
    gpu_set_fog(false, c_white, 0, 0);
}

// "!" just above her head
if (exc_t > 0)
{
    draw_sprite_ext(spr_exc, 0, x, y - 102 - sprite_get_height(spr_exc) * image_yscale, image_yscale, image_yscale, 0, c_white, 1);
}