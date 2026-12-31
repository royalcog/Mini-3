light_strength = lerp(light_strength, light_target, 0.05);
light_on = (light_strength > 0.01);

if (exc_t > 0) exc_t--;

// getting hit: whoosh -> hit -> knocked off her feet -> lands on her knees
if (hit_t >= 0)
{
    if (hit_t == 0)      audio_play_sound(snd_smallswing, 1, false);   // PLACEHOLDER whoosh
    if (hit_t == hit_at) { audio_play_sound(snd_damagetaken, 1, false); flash = flash_len; pose = "hurt"; }

    var _since = hit_t - hit_at;
    shake_x = (_since >= 0 && _since < shake_len) ? choose(-3, 3) : 0;

    if (_since >= hurt_len) { pose = "kneel"; hit_t = -1; }
    else hit_t++;
}
if (flash > 0) flash--;

fall = (fall < fall_target) ? min(fall + fall_speed, fall_target) : max(fall - fall_speed, fall_target);

// poses
if (pose != pose_prev) { pose_prev = pose; pose_t = 0; }

if (walk_in && walk_back > 0)   // walking up to the bars
{
    walk_back    = max(walk_back - walk_speed, 0);
    sprite_index = spr_undyne_dw_walk_down;
    image_index  = (walk_back div 5) % 2;
}
else
{
    image_index = 0;
    switch (pose)
    {
        case "grab":  sprite_index = spr_undyne_dw_grabbing;                  break;   // hands on the bars
        case "yell":  sprite_index = spr_undyne_dw_grabbing; image_index = 1; break;   // same, shouting
        case "bang":  sprite_index = spr_undyne_dw_banging;                   break;   // hits the bars
        case "bang2": sprite_index = spr_undyne_dw_banging;  image_index = 1; break;   // hits them again
		case "left":  sprite_index = spr_undyne_dw_left;                      break;   // looking at Asgore
		case "hurt":  sprite_index = spr_undyne_dw_hurt;                      break;   // knocked off her feet
        case "kneel": sprite_index = spr_undyne_dw_kneel;                     break;
		case "kneel2":sprite_index = spr_undyne_dw_kneel_eyes_closed;         break;
        default:      sprite_index = spr_undyne_dw_down;                      break;
    }
    if (pose_t == 0 && (pose == "bang" || pose == "bang2")) audio_play_sound(snd_locker, 1, false, 0.5);   // PLACEHOLDER clang
    if (pose == "bang" || pose == "bang2")
    {
        if (pose_t < 6)       shake_x = choose(-2, 2);
        else if (pose_t == 6) shake_x = 0;
    }
    pose_t++;
}