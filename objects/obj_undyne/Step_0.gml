light_strength = lerp(light_strength, light_target, 0.05);
light_on = (light_strength > 0.01);

// the "!" goes away once the next dialogue starts
if (exc_on && instance_exists(obj_textbox)) exc_on = false;