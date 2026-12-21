if (alpha <= 0) exit;

var _g = scr_room_to_gui(x + shake_x, y);
draw_sprite_ext(sprite_index, image_index, _g.x, _g.y, scale * _g.sx, scale * _g.sy, 0, c_white, alpha);