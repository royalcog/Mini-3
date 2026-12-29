// poses
image_index  = 0;
image_xscale = 2;
switch (pose)
{
    case "stand":           sprite_index = spr_asgore_armor_walk_right_look_down;		  break;
    case "mad":             sprite_index = spr_asgore_armor_walk_right_mad;               break;
    case "look_down":       sprite_index = spr_asgore_armor_walk_right_look_down;         break;
    case "shock":           sprite_index = spr_asgore_armor_shock_right;                  break;
    case "kneel":           sprite_index = spr_asgore_armor_kneel_right;                  break;
    case "kneel_down":      sprite_index = spr_asgore_armor_kneel_mad_lookdown_right;     break;
    case "kneel_left":      sprite_index = spr_asgore_armor_kneel_left;                   break;
    case "kneel_down_left": sprite_index = spr_asgore_armor_kneel_mad_lookdown_left;      break;
	case "kneel_up":        sprite_index = spr_asgore_armor_kneel_right_up;			      break;
	case "mad_down":        sprite_index = spr_asgore_armor_walk_down_mad;				  break;
	case "yell":			sprite_index = spr_asgore_armor_yell;                         break;
    case "front":			sprite_index = spr_asgore_armor_walk_down;                    break;
}

depth = -bbox_bottom;

// the "!" goes away once the next dialogue starts
if (exc_t > 0) exc_t--;