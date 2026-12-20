// Mini-3: Friend in the Bunker, seen from behind (he's facing Asgore and Undyne).
// Drawn in Draw GUI so the darkness never covers him. Starts invisible; fades in on "Fishy, perchance?".
depth = -5000;   // Draw GUI after obj_lighting's darkness (depth 0), before the textbox (-10000)

sprite_index = spr_friend_body_back;
image_index  = 0;
image_speed  = 1;    // plays at the sprite's own frame speed (set in the sprite editor)

scale = 2;           // same scale as Asgore/Undyne

// fade
alpha        = 0;
alpha_target = 0;    // set to 1 to fade in, 0 to fade out
fade_speed   = 0.03; // ~0.5s