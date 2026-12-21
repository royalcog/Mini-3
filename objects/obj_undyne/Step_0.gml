light_strength = lerp(light_strength, light_target, 0.05);
light_on = (light_strength > 0.01);

if (exc_t > 0) exc_t--;

// getting hit: whoosh -> hit -> shake -> fall
if (hit_t >= 0)
{
    if (hit_t == 0)      audio_play_sound(snd_smallswing, 1, false);   // PLACEHOLDER whoosh
    if (hit_t == hit_at) { audio_play_sound(snd_damagetaken, 1, false); flash = flash_len; }

    var _since = hit_t - hit_at;
    shake_x = (_since >= 0 && _since < shake_len) ? choose(-3, 3) : 0;

    if (_since >= shake_len) { fall_target = 1; hit_t = -1; }
    else hit_t++;
}
if (flash > 0) flash--;

fall = (fall < fall_target) ? min(fall + fall_speed, fall_target) : max(fall - fall_speed, fall_target);