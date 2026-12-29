light_strength = lerp(light_strength, light_target, 0.05);
light_on = (light_strength > 0.01);

if (exc_t > 0) exc_t--;

// getting hit: whoosh -> hit -> shake -> fall
if (hit_t >= 0)
{
    if (hit_t == 0)      audio_play_sound(snd_smallswing, 1, false);   // PLACEHOLDER whoosh
    if (hit_t == hit_at) { audio_play_sound(snd_damagetaken, 1, false); flash = flash_len; pose = "down"; }

    var _since = hit_t - hit_at;
    shake_x = (_since >= 0 && _since < shake_len) ? choose(-3, 3) : 0;

    if (_since >= shake_len) { fall_target = 1; hit_t = -1; }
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
    switch (pose)
    {
        case "grab":
            sprite_index = spr_undyne_dw_grabbing;
            image_index  = 0;
        break;

        case "yell":
            sprite_index = spr_undyne_dw_grabbing;
            image_index  = (pose_t < yell_len) ? 1 - (pose_t div 8) % 2 : 0;
        break;

        case "bang":
            sprite_index = spr_undyne_dw_banging;
            image_index  = (pose_t < bang_num * bang_gap && pose_t % bang_gap < 6) ? 1 : 0;
            if (pose_t < bang_num * bang_gap && pose_t % bang_gap == 0) audio_play_sound(snd_locker, 1, false, 0.5);   // PLACEHOLDER clang
        break;

        default:
            sprite_index = spr_undyne_dw_down;
            image_index  = 0;
        break;
    }
    pose_t++;
}