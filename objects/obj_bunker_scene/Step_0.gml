// obj_lighting is made in obj_bootstrap's Room Start, after our Create: go dark the first frame it's there
if (!dark_set && instance_exists(obj_lighting))
{
    with (obj_lighting)
    {
        darkness_alpha_left   = other.dark_amount;
        darkness_alpha_right  = other.dark_amount;
        darkness_target_left  = other.dark_amount;
        darkness_target_right = other.dark_amount;
    }
    dark_set = true;
}

// the song comes in with the room: starts the moment the black begins to lift
if (!song_started && (!instance_exists(obj_cutscenefade) || obj_cutscenefade.fade_target == 0))
{
    scr_scene_song_start(sng_bitroots, 1700);   // the room's fade-in is about 1.7 seconds too
    song_started = true;
}