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