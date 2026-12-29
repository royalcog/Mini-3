// back walls and floors
draw_set_colour(c_black);
draw_rectangle(0, 0, room_width, room_height, false);
draw_set_colour(c_white);

draw_tiles(cell_left,  0,   0);
draw_tiles(cell_right, 480, 0);

// Undyne's tally marks: just the first two, for her two days down here
draw_sprite_part(spr_kingjailcell_tiles, 0, 354, 310, 18, 40, 640, 120);