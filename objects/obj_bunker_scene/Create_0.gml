// The Bunker (Mini-3): PLACEHOLDER art until the real assets are in.
// Two cells side by side: Asgore's on the left, Undyne's on the right.
// Everything's pitch black except the light around Asgore (his own light, see obj_asgore).
depth = 300;   // behind everyone

// --- tuning: the darkness ---
dark_amount = 1;          // 1 = pitch black outside the light, lower to see the room a little

// --- tuning: the placeholder room (room px) ---
floor_y      = 200;                          // where the back wall meets the floor
wall_col     = make_colour_rgb(40, 40, 48);
floor_col    = make_colour_rgb(28, 28, 34);
divider_x    = 470;                       // the wall between the two cells
cell_left    = { x1: 110, x2: divider_x };            // Asgore's cell
cell_right   = { x1: divider_x, x2: 760 };            // Undyne's cell
bars_y       = 260;                       // the bars run along the front of the cells here (bottom of the bars)
bars_height  = 260;
bars_col     = make_colour_rgb(90, 90, 100);
bar_gap      = 26;

dark_set = false;
song_started = false;   // sng_bitroots starts once the room begins fading in

