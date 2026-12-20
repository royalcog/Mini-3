// PLACEHOLDER: the bars along the front of both cells (Draw End, so they're in front of Asgore)
draw_set_colour(bars_col);
var _top = bars_y - bars_height;
draw_rectangle(cell_left.x1, _top, cell_right.x2, _top + 6, false);           // top rail
draw_rectangle(cell_left.x1, bars_y - 6, cell_right.x2, bars_y, false);       // bottom rail
for (var _x = cell_left.x1; _x <= cell_right.x2; _x += bar_gap)
{
    draw_rectangle(_x, _top, _x + 4, bars_y, false);
}
draw_set_colour(c_white);