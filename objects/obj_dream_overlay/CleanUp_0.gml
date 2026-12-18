application_surface_draw_enable(true); // back to normal once we leave the flashback room
if (surface_exists(half_src)) surface_free(half_src);
if (surface_exists(blur_a))   surface_free(blur_a);
if (surface_exists(blur_b))   surface_free(blur_b);
if (surface_exists(glow_a))   surface_free(glow_a);
if (surface_exists(glow_b))   surface_free(glow_b);