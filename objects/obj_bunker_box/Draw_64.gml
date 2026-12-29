if (mode == "hidden") exit;

var _sh = (shake > 0) ? choose(-1, 1) : 0;
var _p  = scr_room_to_gui(cx + _sh, cy);
var _k  = _p.sx;

// the box (its picture is a little off-centre: the green frame's middle is at 166, 150)
draw_sprite_ext(spr_battlebox, floor(frame), _p.x - 166 * box_scale * _k, _p.y - 150 * box_scale * _k, box_scale * _k, box_scale * _k, 0, c_white, 1);
if (frame < frame_last) exit;

// everything inside goes on a surface, so nothing pokes out of the box
var _size = ceil(half * 2);
if (!surface_exists(surf)) surf = surface_create(_size, _size);
surface_set_target(surf);
draw_clear(c_black);

// tail (your sprite's black, so it's filled with a flat colour)
if (tail_on)
{
    var _ts  = 4.2;
    var _len = sprite_get_height(spr_friend_tail) * _ts;
    var _tx  = half + lengthdir_x(_len / 2, tail_ang);
    var _ty  = half * 2 + 34 + lengthdir_y(_len / 2, tail_ang);
    gpu_set_fog(true, tail_col, 0, 1);
    draw_sprite_ext(spr_friend_tail, 0, _tx, _ty, _ts, _ts, tail_ang + 90, c_white, 1);
    gpu_set_fog(false, c_black, 0, 0);
}

// the green ring around Undyne while her shield's up, like in Undertale
if (shield_alpha > 0)
{
    draw_set_alpha(shield_alpha * 0.6);
    draw_set_colour(shield_green);
    draw_circle(half + und.x, half + und.y, shield_r, true);
    draw_set_colour(c_white);
    draw_set_alpha(1);
}

// souls: the red soul, upside down and white
var _souls = [asg, und];
for (var i = 0; i < 2; i++)
{
    var _s = _souls[i];
    var _a = soul_alpha;
    if (_s.flash > 0 && (_s.flash div 4) % 2 == 0) _a *= 0.3;
    gpu_set_fog(true, (_s == und && shield_on) ? shield_green : c_white, 0, 1);   // green while she's shielding
    draw_sprite_ext(spr_soul_red, 0, half + _s.x + random_range(-_s.tremble, _s.tremble), half + _s.y + random_range(-_s.tremble, _s.tremble), _s.size, -_s.size * _s.squash, 0, c_white, _a);
    gpu_set_fog(false, c_black, 0, 0);
}

// Undyne's shield: a straight blue bar that turns red when it's hit, like in Undertale
if (shield_alpha > 0)
{
    var _mx = half + und.x + shield_r;
    var _my = half + und.y;
    draw_set_alpha(shield_alpha);
    draw_set_colour(shield_flash > 0 ? c_red : shield_blue);
    draw_rectangle(_mx - 2, _my - 17, _mx + 2, _my + 17, false);
    draw_set_colour(c_white);
    draw_set_alpha(1);
}
for (var i = 0; i < array_length(shards); i++)
{
    var _c = shards[i];
    draw_set_alpha(_c.a);
    draw_set_colour(shield_blue);
    draw_rectangle(half + _c.x - 2, half + _c.y - 2, half + _c.x + 2, half + _c.y + 2, false);
    draw_set_colour(c_white);
    draw_set_alpha(1);
}

// spears
if (spear_alpha > 0)
{
    var _rows = 11;
    var _gap  = (half * 2) / _rows;
    draw_set_alpha(spear_alpha);
    draw_set_colour(c_aqua);
    for (var i = 0; i < _rows; i++)
    {
        var _y = _gap * (i + 0.5);
        var _l = spear_in;                                             // tips on the left
        var _r = half * 2 - (spear_in - min(spear_push, spear_in));    // tips on the right
        draw_rectangle(-4, _y - 1, _l - 12, _y + 1, false);
        draw_triangle(_l, _y, _l - 14, _y - 6, _l - 14, _y + 6, false);
        draw_rectangle(_r + 12, _y - 1, half * 2 + 4, _y + 1, false);
        draw_triangle(_r, _y, _r + 14, _y - 6, _r + 14, _y + 6, false);
    }
    draw_set_colour(c_white);
    draw_set_alpha(1);
}

surface_reset_target();
draw_surface_ext(surf, _p.x - half * _k, _p.y - half * _k, _k, _k, 0, c_white, 1);

// the hand comes from above the screen, so it isn't kept inside the box
if (hand_on)
{
    var _hs = 1.8;   // size of the fist
    var _hy = _p.y + (hand_edge - hand_push - 112) * _k;
    draw_sprite_ext(spr_friend_hand_rock, 0, _p.x - 4 * _k, _hy, _hs * _k, _hs * _k, 285, c_white, 1);
}

// Asgore flashes white when he's hit (Undyne already does it herself)
if (asg.flash > 34 && instance_exists(obj_asgore))
{
    var _g = scr_room_to_gui(obj_asgore.x, obj_asgore.y);
    gpu_set_fog(true, c_white, 0, 1);
    draw_sprite_ext(obj_asgore.sprite_index, obj_asgore.image_index, _g.x, _g.y, obj_asgore.image_xscale * _g.sx, obj_asgore.image_yscale * _g.sy, 0, c_white, 1);
    gpu_set_fog(false, c_black, 0, 0);
}