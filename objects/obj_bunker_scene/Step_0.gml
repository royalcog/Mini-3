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