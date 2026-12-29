event_inherited();   // obj_light_source's defaults

// Mini-3: Undyne in the cell next to Asgore's
sprite_index = spr_undyne_dw_down;
image_speed  = 0;
image_index  = 0;
image_xscale = 2;
image_yscale = 2;
depth = -240;        // same floor line as Asgore

// her light: off until she speaks up, then fades in
light_radius   = 120;
light_offset_x = 12;     // obj_lighting shifts every light 12px left, this puts it back on her
light_offset_y = -54;    // middle of her body, not her feet
light_strength = 0;
light_target   = 0;
light_on       = false;

// --- surprised: a "!" over her head ---
exc_t   = 0;    // frames left on the "!"
exc_len = 60;   // how long it stays up (60 = 1 second)

/// surprise(): "!" over her head
surprise = function()
{
    exc_t = exc_len;
};

// --- getting hit from behind (self_6) ---
// set hit_t to 0 to start: a whoosh, the hit (flash + shake), then she topples over
hit_t       = -1;
hit_at      = 14;    // frames from the whoosh to the hit
flash_len   = 6;     // frames she flashes white
shake_len   = 12;    // frames she shakes after the hit
flash       = 0;
shake_x     = 0;

// 0 = standing, 1 = lying on the floor. Set fall_target to 0 to get her back up.
fall        = 0;
fall_target = 0;
fall_speed  = 0.06;  // ~16 frames to fall

// --- poses: set "pose" from the dialogue ---
// "down" = standing, "grab" = hands on the bars, "yell" = grab + shouting, "bang" = hits the bars
pose      = "down";
pose_prev = "down";
pose_t    = 0;
yell_len  = 48;    // frames she shouts for before going back to "grab"
bang_num  = 3;     // how many times she hits the bars
bang_gap  = 14;    // frames between hits

// she starts at the back of the cell. Set walk_in to true and she walks up to the bars
walk_back  = 24;
walk_speed = 0.6;
walk_in    = false;

/// stand(): at the bars, arms down (used at the start of each scene)
stand = function()
{
    walk_back = 0;
    pose      = "down";
};