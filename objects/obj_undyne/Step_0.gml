light_strength = lerp(light_strength, light_target, 0.05);
light_on = (light_strength > 0.01);
if (exc_t > 0) exc_t--;