alpha = (alpha < alpha_target) ? min(alpha + fade_speed, alpha_target) : max(alpha - fade_speed, alpha_target);

if (laugh_t >= 0)
{
    if (laugh_t == 0) audio_play_sound(snd_friendlaugh, 1, false);
    shake_x = choose(-laugh_shake, laugh_shake);
    laugh_t++;
    if (laugh_t >= laugh_len) { laugh_t = -1; shake_x = 0; }
}