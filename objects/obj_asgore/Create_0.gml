event_inherited();   // obj_light_source's defaults

// Mini-3: Asgore in his cell in the Bunker, just coming to
sprite_index = spr_asgore_armor_walk_right_look_down;   // PLACEHOLDER: royal outfit, standing, head down
image_speed  = 0;
image_index  = 0;
image_xscale = 2;
image_yscale = 2;
depth = -bbox_bottom;

// his light: the only thing you can see in the dark
light_on       = true;
light_radius   = 120;
light_offset_x = 12;     // obj_lighting shifts every light 12px left, this puts it back on him
light_offset_y = -60;    // middle of his body, not his feet
light_strength = 1;

// --- surprised: a quick hop with a "!" over his head ---
surprise_t   = -1;   // -1 = not hopping
surprise_len = 14;   // frames the hop lasts
hop_height   = 12;   // px he jumps (room px)
exc_t        = 0;    // frames left on the "!"
exc_len      = 40;

// --- surprised: a "!" over his head ---
exc_t   = 0;    // frames left on the "!"
exc_len = 40;

/// surprise([new_sprite]): "!" over his head, optionally swapping his sprite at the same moment
surprise = function(_spr = noone)
{
    if (_spr != noone) { sprite_index = _spr; image_index = 0; }
    exc_t = exc_len;
};