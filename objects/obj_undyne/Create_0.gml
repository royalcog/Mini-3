event_inherited();   // obj_light_source's defaults

// Mini-3: Undyne in the cell next to Asgore's
sprite_index = spr_undyne_dw_spear_point_no_hat;   // PLACEHOLDER pose
image_speed  = 0;
image_index  = 0;
image_xscale = 2;    // her sprite already faces Asgore
image_yscale = 2;
depth = -240;        // same floor line as Asgore

// her light: off until she speaks up, then fades in
light_radius   = 120;
light_offset_x = 73;    // middle of her body (sprite's origin is top-left), +12 for obj_lighting's shift
light_offset_y = 54;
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