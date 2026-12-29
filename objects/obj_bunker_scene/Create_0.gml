// The Bunker (Mini-3): two cells with a wall between them, built from the jail cell tiles.
// Asgore's cell is on the left, Undyne's is on the right.
// Everything's pitch black except the light around them (see obj_asgore / obj_undyne).
depth = 300;   // behind everyone

// --- tuning: the darkness ---
dark_amount = 1;          // 1 = pitch black outside the light, lower to see the room

dark_set = false;
song_started = false;     // sng_bitroots starts once the room begins fading in

// --- the room, in tile numbers from tlst_kingjailcell (each tile is 40x40, -1 = nothing) ---
// back wall + floor of Asgore's cell (starts at x 0)
cell_left = [
    [ 99,  99, 106,  99, 107,  99,  99, 105,  99],
    [105,  99,  99,  99,  99, 106,  99,  99,  99],
    [ 99,  99,  99, 107,  99,  99,  99, 106,  99],
    [ 99, 106,  99,  99,  99,  99, 105,  99,  99],
    [113, 113, 112, 113, 113, 114, 113, 113, 112],
    [ -1, 110,  -1,  -1,  -1,  -1,  -1,  -1, 116],
    [ -1,  -1,  -1, 117,  -1, 109,  -1,  -1,  -1],
];

// back wall + floor of Undyne's cell (starts at x 480). 92 = the tally marks
cell_right = [
    [ 99, 107,  99,  99, 106,  99,  99, 105,  99,  99],
    [ 99,  99, 105,  99,  99,  99, 106,  99,  99, 107],
    [106,  99,  99,  99,  99,  99,  99,  99,  99,  99],
    [ 99,  99,  99, 107,  99,  99,  99, 105,  99,  99],
    [113, 112, 113, 113, 113, 113, 112, 113, 114, 113],
    [ -1,  -1,  -1,  -1,  -1, 110,  -1,  -1,  -1,  -1],
    [ -1, 116,  -1,  -1,  -1,  -1,  -1, 109,  -1,  -1],
];

// the bars along the front of both cells
bars = [
    [ 79,  79,  81,  79,  80,  79,  79,  79,  81,  79],
    [ 86,  88,  86,  86,  87,  86,  86,  86,  86,  86],
    [ 86,  86,  86,  87,  86,  86,  88,  86,  86,  86],
    [ 87,  86,  86,  86,  86,  86,  86,  86,  88,  86],
    [ 93,  93,  93,  94,  93,  93,  93,  95,  93,  93],
];

// the wall between the cells (starts at x 360)
middle_wall = [
    [128, 136, 126],
    [128, 136, 126],
    [128, 136, 126],
    [111, 120, 108],
    [ 98,  99, 100],
    [107,  99,  99],
    [113, 112, 113],
];

/// draw_tiles(tiles, x, y): draws one of the grids above, top left corner at x, y
draw_tiles = function(_tiles, _x, _y)
{
    for (var _row = 0; _row < array_length(_tiles); _row++)
    {
        for (var _col = 0; _col < array_length(_tiles[_row]); _col++)
        {
            var _tile = _tiles[_row][_col];
            if (_tile >= 0) draw_tile(tlst_kingjailcell, _tile, 0, _x + _col * 40, _y + _row * 40);
        }
    }
};