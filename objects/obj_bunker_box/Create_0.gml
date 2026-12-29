// The box Friend puts Asgore's and Undyne's souls in (self_7).
// self_7 sets "cue" to "open", "spears", "hand" or "tail"; everything else runs by itself.
// Drawn in Draw GUI so the darkness never covers it.
depth = -6000;      // in front of Friend (-5000), behind the textbox (-10000)

// --- tuning ---
cx = 442;           // middle of the box (room px): between Asgore and Undyne
cy = 125;
box_scale   = 0.68;
spear_speed = 0.42; // how fast the spears close in
hand_speed  = 0.85; // how fast the hand comes down
tail_time   = 34;   // frames for the first (blue) sweep of the tail

// --- damage (just for show, nobody has real HP here) ---
und_col = make_colour_rgb(1, 232, 220);    // same as their dialogue text
asg_col = make_colour_rgb(209, 156, 80);
dmg_spears_und = 58;   dmg_spears_asg = 46;
dmg_hand_und   = 83;   dmg_hand_asg   = 71;
dmg_blue_und   = 104;
dmg_break_und  = 167;                     // when her shield breaks

// --- state ---
cue   = "";         // set by the textbox
mode  = "hidden";
busy  = false;      // true while something's playing: Z can't skip past it
stage = 0;
t     = 0;
half  = 142 * box_scale;                     // half the size of the inside of the box
frame_last = sprite_get_number(spr_battlebox) - 1;
frame = 0;
surf  = -1;
shake = 0;

// souls: positions are measured from the middle of the box
und = { x:  26, y: -6, tx:  26, ty: -6, rate: 0.08,  size: 1,    tremble: 0, squash: 1, flash: 0 };
asg = { x: -26, y:  6, tx: -26, ty:  6, rate: 0.025, size: 1.25, tremble: 0, squash: 1, flash: 0 };
soul_alpha = 0;
asg_side = 1;       // which way Asgore is sidestepping right now

// the space the souls have left
lim_l = -half; lim_r = half; lim_t = -half; lim_b = half;

// attacks
spear_in = 0; spear_push = 0; spear_alpha = 0;
hand_on  = false; hand_edge = -half; hand_push = 0;
tail_on  = false; tail_ang = 180; tail_col = c_aqua;

// Undyne's shield (attack 3)
strike       = 0;                    // which of the four hits we're on
swing_time   = [26, 20, 15, 13];     // frames for each swing: they get faster
rebound_time = [18, 14, 10, 24];     // frames for the tail to bounce back off the shield
break_shake  = 3.5;                  // how hard her soul shakes once the shield's broken
blue_hit     = false;                // has the blue sweep hit her yet
shield_r     = 30;                   // how far the bar sits from her soul
shield_h     = 27;                   // half the bar's length
shield_blue  = make_colour_rgb(60, 60, 255);
tail_rest = 10;                      // where the tail swings from (low on the right)
tail_stop = 10;                      // where it meets the shield
shield_on = false; shield_alpha = 0; shield_flash = 0; shield_ang = 0;
shards = [];

next_stage = function()
{
    stage++;
    t = 0;
};

finish = function()
{
    mode  = "idle";
    stage = 0;
    t     = 0;
    busy  = false;
};

hurt = function(_soul, _amount, _life = 55, _nudge = 0)
{
    _soul.flash = 40;
    shake = (mode == "tail") ? 0 : 4;   // tiny bump on the box, none at all in attack 3
    audio_play_sound(snd_damagetaken, 1, false);

    // the number pops up over the real person, in their own text colour
    var _num = noone;
    if (_soul == und && instance_exists(obj_undyne))
    {
        obj_undyne.flash = obj_undyne.flash_len;
        _num = scr_trigger_damage_popup(obj_undyne, _amount, und_col, und_col, 61, 30, noone);
    }
    if (_soul == asg && instance_exists(obj_asgore))
    {
        _num = scr_trigger_damage_popup(obj_asgore, _amount, asg_col, asg_col, 0, -135, noone);
    }
    if (_num != noone) { _num.life = _life; _num.x += _nudge; }
};
move_soul = function(_soul)
{
    _soul.x = lerp(_soul.x, _soul.tx, _soul.rate);
    _soul.y = lerp(_soul.y, _soul.ty, _soul.rate);
    var _r = 8 * _soul.size;
    _soul.x = (lim_r - lim_l < _r * 2) ? (lim_l + lim_r) / 2 : clamp(_soul.x, lim_l + _r, lim_r - _r);
    _soul.y = min(max(_soul.y, lim_t + _r), lim_b - _r * _soul.squash);
    if (_soul.flash > 0) _soul.flash--;
};

// Undyne darts around looking for a way out
undyne_dart = function(_every, _range)
{
    if (t % _every == 1)
    {
        und.tx = random_range(-half, half) * _range;
        und.ty = random_range(-half, half) * _range;
    }
};

// Asgore sidesteps: every few frames he switches direction
asgore_sidestep = function(_every)
{
    if (t % _every == 1) asg_side = -asg_side;
};