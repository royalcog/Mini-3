// PLACEHOLDER: back wall, floor, and the wall between the cells
draw_set_colour(wall_col);
draw_rectangle(0, 0, room_width, floor_y, false);
draw_set_colour(floor_col);
draw_rectangle(0, floor_y, room_width, room_height, false);

draw_set_colour(make_colour_rgb(20, 20, 24));
draw_rectangle(divider_x - 8, 0, divider_x + 8, bars_y, false);
draw_set_colour(c_white);