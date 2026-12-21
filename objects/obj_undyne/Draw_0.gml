// PLACEHOLDER fall: tips forward (toward Asgore) around her feet and lies on the floor, centred where she stood
var _w = sprite_width;
var _h = sprite_height;
var _a = 90 * fall * fall;          // speeds up as she goes over
var _s = dsin(_a);
var _c = dcos(_a);

// pivot: bottom-centre of the sprite, nudged so she ends up flat on the floor in the middle of her spot
var _px = x + _w / 2 + (_h / 2) * _s + shake_x;
var _py = y + _h - (_w / 2) * _s;

// where the sprite's top-left origin ends up after rotating around that pivot
var _dx = -_w / 2 * _c - _h * _s;
var _dy =  _w / 2 * _s - _h * _c;

draw_sprite_ext(sprite_index, image_index, _px + _dx, _py + _dy, image_xscale, image_yscale, _a, image_blend, image_alpha);

// hit flash
if (flash > 0)
{
    gpu_set_fog(true, c_white, 0, 0);
    draw_sprite_ext(sprite_index, image_index, _px + _dx, _py + _dy, image_xscale, image_yscale, _a, c_white, 1);
    gpu_set_fog(false, c_white, 0, 0);
}

// "!" just above her head (her sprite's origin is its top-left corner)
if (exc_t > 0)
{
    draw_sprite_ext(spr_exc, 0, x + sprite_width / 2, y - 6 - sprite_get_height(spr_exc) * image_yscale, image_yscale, image_yscale, 0, c_white, 1);
}