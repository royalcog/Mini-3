event_inherited();   // obj_light_source's defaults

// Mini-3: Asgore in his cell in the Bunker, just coming to
sprite_index = spr_asgore_armor_kneel_mad_lookdown_right;   // on his knees, just coming to
pose = "kneel_down";   // set from the dialogue with scr_asgore_pose (see Step for the list)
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

// --- surprised: a "!" over his head ---
exc_t   = 0;    // frames left on the "!"
exc_len = 60;   // how long it stays up (60 = 1 second)

/// surprise([new_pose]): "!" over his head, optionally changing his pose at the same moment
surprise = function(_pose = "")
{
    if (_pose != "") pose = _pose;
    exc_t = exc_len;
};