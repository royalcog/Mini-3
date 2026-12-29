if (cue != "")
{
    mode  = cue;
    cue   = "";
    stage = 0;
    t     = 0;
    busy  = true;
}
t++;

switch (mode)
{
    case "open":
        if (t == 1) audio_play_sound(snd_appear, 1, false);   // PLACEHOLDER box sound
        frame = min(frame + 0.5, frame_last);
        if (frame >= frame_last) soul_alpha = min(soul_alpha + 0.05, 1);
        if (soul_alpha >= 1) finish();
    break;

    case "idle":
        und.rate = 0.08;
        undyne_dart(45, 0.45);
    break;

    // ---------------- ATTACK 1: spears close in from both sides ----------------
    case "spears":
        if (stage == 0)   // they appear along both walls
        {
            if (t == 1) { audio_play_sound(snd_spear_appear, 1, false); spear_in = 0; spear_push = 0; }
            spear_alpha = min(spear_alpha + 0.08, 1);
            spear_in    = lerp(spear_in, 16, 0.12);
            und.tx = 0; und.ty = -10;
            if (t >= 45) next_stage();
        }
        else if (stage == 1)   // closing in, Undyne shoves her side back
        {
            spear_in = min(spear_in + spear_speed, half - 10);
            var _shove = t % 50;
            und.ty = -10;
            if (_shove >= 30 && _shove < 42) { und.tx = half; und.rate = 0.25; }
            else                             { und.tx = -6;   und.rate = 0.08; }
            if (_shove == 38 && spear_in < half - 20) { spear_push = 15; shake = 5; audio_play_sound(snd_impact, 1, false); }
            if (spear_in >= half - 10) next_stage();
        }
        else if (stage == 2)   // nowhere left
        {
            und.tx = random_range(-3, 3);
			if (t >= 35) { spear_in = half + 2; hurt(und, dmg_spears_und); hurt(asg, dmg_spears_asg); next_stage(); }
        }
        else if (stage == 3)
        {
            if (t > 25) { spear_alpha -= 0.06; spear_in -= 3; }
            if (spear_alpha <= 0) { spear_alpha = 0; spear_in = 0; finish(); }
        }
        spear_push *= 0.95;
    break;

    // ---------------- ATTACK 2: Friend's hand presses down ----------------
    case "hand":
        if (stage == 0)
        {
            hand_on   = true;
            hand_edge = -half - 40;
            hand_push = 0;
            off_x = -21; off_y = 2;
            next_stage();
        }
        else if (stage == 1)   // coming down, Undyne rams it
        {
            hand_edge += hand_speed;
            var _ram = t % 60;
            und.tx = 12;
            if (_ram >= 38 && _ram < 50) { und.ty = -half; und.rate = 0.25; }
            else                         { und.ty = half * 0.7; und.rate = 0.08; }
            if (_ram == 46 && hand_edge > -half + 10) { hand_push = 16; shake = 5; audio_play_sound(snd_impact, 1, false); }
            if (hand_edge >= half - 17) next_stage();
        }
        else if (stage == 2)   // pinned to the floor
        {
            und.ty = half; und.tx = 12 + random_range(-2, 2);
            und.squash = lerp(und.squash, 0.7, 0.1);
            asg.squash = lerp(asg.squash, 0.7, 0.1);
            if (t >= 35)
            {
                hand_edge = half - 9;
                und.squash = 0.45; asg.squash = 0.45;
                audio_play_sound(snd_impact, 1, false);
                hurt(und, dmg_hand_und); hurt(asg, dmg_hand_asg);
                next_stage();
            }
        }
        else if (stage == 3)
        {
            if (t > 40)
            {
                hand_edge -= 8;
                und.squash = lerp(und.squash, 1, 0.15);
                asg.squash = lerp(asg.squash, 1, 0.15);
            }
            if (hand_edge < -half - 130)
            {
                hand_on = false;
                und.squash = 1; asg.squash = 1;
                off_x = -10; off_y = 20;
                finish();
            }
        }
        hand_push *= 0.95;
    break;

    // ---------------- ATTACK 3: the tail. Blue hits whoever moves, orange hits whoever doesn't ----------------
    case "tail":
        if (stage == 0)   // winds up on the left, blue
        {
            if (t == 1) { tail_on = true; tail_ang = 180; tail_col = c_aqua; follow = false; audio_play_sound(snd_smallswing, 1, false); }
            tail_ang = lerp(tail_ang, 155 + 3 * dsin(t * 12), 0.1);
            und.rate = 0.15;
            undyne_dart(14, 0.55);   // she won't hold still
            if (t >= 70) { audio_play_sound(snd_heavyswing, 1, false); next_stage(); }
        }
        else if (stage == 1)   // blue sweep: passes through Asgore, hits Undyne
        {
            if (und.dim == 1) undyne_dart(14, 0.55);
            tail_ang = lerp(155, 0, power(min(t / tail_time, 1), 1.6));
            var _a = point_direction(0, half + 34, und.x, und.y);
            if (und.dim == 1 && tail_ang <= _a)
            {
                hurt(und, dmg_blue_und);
                und.dim = 0.6;
                und.tx = und.x; und.ty = half * 0.45; und.rate = 0.05;
            }
            if (t >= tail_time) next_stage();
        }
        else if (stage == 2)   // she stops moving, Asgore goes to her, and it turns orange
        {
            follow = true; asg.rate = 0.05;
            if (t == 60) { tail_col = c_orange; audio_play_sound(snd_smallswing, 1, false); }
            if (t > 60)  tail_ang = lerp(tail_ang, 25 + 3 * dsin(t * 12), 0.1);
            if (t >= 125) { audio_play_sound(snd_heavyswing, 1, false); next_stage(); }
        }
        else if (stage == 3)   // orange sweep: neither of them is moving
        {
            follow = false;
            tail_ang = lerp(25, 180, power(min(t / tail_time, 1), 1.6));
            var _au = point_direction(0, half + 34, und.x, und.y);
            var _aa = point_direction(0, half + 34, asg.x, asg.y);
            if (und.dim > 0.25 && tail_ang >= _au) { hurt(und, dmg_orange_und); und.dim = 0.25; und.ty = half; und.rate = 0.03; }
			if (asg.dim == 1 && tail_ang >= _aa) { hurt(asg, dmg_orange_asg); asg.dim = 0.8; }
            if (t >= tail_time) { tail_on = false; next_stage(); }
        }
        else if (stage == 4)   // a quiet beat, then the box closes
        {
            if (t > 70) soul_alpha = max(soul_alpha - 0.04, 0);
            if (soul_alpha <= 0) frame -= 0.5;
            if (frame <= 0) { busy = false; instance_destroy(); exit; }
        }
    break;
}

// how much room the souls have right now
lim_l = -half + spear_in;
lim_r =  half - (spear_in - min(spear_push, spear_in));
lim_t = hand_on ? max(-half, hand_edge - hand_push) : -half;
lim_b =  half;

if (follow)
{
    asg.tx = und.x + off_x;
    asg.ty = und.y + off_y;
}
else { asg.tx = asg.x; asg.ty = asg.y; }

move_soul(und);
move_soul(asg);
if (shake > 0) shake--;

// the two of them shake when they're hit
if (instance_exists(obj_asgore)) obj_asgore.x = obj_asgore.xstart + ((asg.flash > 26) ? choose(-3, 3) : 0);
if (instance_exists(obj_undyne)) obj_undyne.shake_x = (und.flash > 26) ? choose(-3, 3) : 0;