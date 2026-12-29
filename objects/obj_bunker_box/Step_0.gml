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
        else if (stage == 1)   // blue sweep: passes through Asgore (he's still), hits Undyne (she isn't)
        {
            if (und.tremble == 0) undyne_dart(14, 0.55);
            tail_ang = lerp(155, 0, power(min(t / tail_time, 1), 1.6));
            var _a = point_direction(0, half + 34, und.x, und.y);
            if (und.tremble == 0 && tail_ang <= _a)
            {
                hurt(und, dmg_blue_und);
                und.tremble = 0.3;
                und.tx = und.x; und.ty = und.y;
            }
            if (t >= tail_time) next_stage();
        }
        else if (stage == 2)   // it turns orange, which hits whoever's still: Undyne gets in front of Asgore
        {
            if (t == 20) { tail_col = c_orange; tail_ang = 0; audio_play_sound(snd_smallswing, 1, false); }
            if (t > 20)  tail_ang = lerp(tail_ang, tail_rest + 15 + 3 * dsin(t * 12), 0.15);
            if (t >= 34) { und.tx = asg.x + 26; und.ty = asg.y - 4; und.rate = 0.25; }
            if (t == 48) { shield_on = true; shield_flash = 8; audio_play_sound(snd_spear_appear, 1, false); }
            if (t >= 75)
            {
                strike = 0;
                tail_rest = tail_ang;
                audio_play_sound(snd_heavyswing, 1, false);
                next_stage();
            }
        }
        else if (stage == 3)   // swings into the shield...
        {
            // the angle where the tail's edge touches the shield
            tail_stop = point_direction(0, half + 34, und.x, und.y) - radtodeg(28 / point_distance(0, half + 34, und.x, und.y));
            tail_ang  = lerp(tail_rest, tail_stop, power(min(t / swing_time[strike], 1), 2));
            if (t >= swing_time[strike])
            {
                var _last = (strike == 3);
                hurt(und, dmg_block[strike], _last ? 55 : 28, (strike % 2 == 0) ? 0 : 24);
                audio_play_sound(snd_impact, 1, false);
                und.tremble  = tremble_amt[strike];
                und.x       -= _last ? 9 : 5;   // knocked back toward Asgore
                shield_flash = 8;
                if (_last)   // the shield breaks
                {
                    shield_on = false; shield_alpha = 0;
                    audio_play_sound(snd_glassbreak, 1, false);
                    for (var i = 0; i < 9; i++)
                    {
                        array_push(shards, { x: und.x + 20, y: und.y + random_range(-16, 16), vx: random_range(-1.5, 3.5), vy: random_range(-3.5, 1), a: 1 });
                    }
                }
                next_stage();
            }
        }
        else if (stage == 4)   // ...and bounces off it
        {
            var _back = (strike == 3) ? 0 : 10;
            tail_ang = lerp(tail_stop, _back, 1 - sqr(1 - min(t / rebound_time[strike], 1)));
            if (t >= rebound_time[strike])
            {
                if (strike == 3) { tail_on = false; next_stage(); }
                else
                {
                    strike++;
                    tail_rest = _back;
                    stage = 3; t = 0;
                    audio_play_sound(snd_heavyswing, 1, false);
                }
            }
        }
        else if (stage == 5)   // Asgore moves up to her while her soul keeps shaking, then the box closes
        {
            follow = true; off_x = -20; off_y = 3; asg.rate = 0.05;
            if (t > 85) soul_alpha = max(soul_alpha - 0.04, 0);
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

// shield and its broken pieces
if (shield_flash > 0) shield_flash--;
shield_alpha = shield_on ? min(shield_alpha + 0.15, 1) : 0;
if (shield_on) shield_ang = point_direction(0, half + 34, und.x, und.y) - 90;   // faces the way the tail comes from
for (var i = array_length(shards) - 1; i >= 0; i--)
{
    var _sh = shards[i];
    _sh.x += _sh.vx; _sh.y += _sh.vy; _sh.vy += 0.18; _sh.a -= 0.03;
    if (_sh.a <= 0) array_delete(shards, i, 1);
}

// the two of them shake when they're hit
if (instance_exists(obj_asgore)) obj_asgore.x = obj_asgore.xstart + ((asg.flash > 26) ? choose(-3, 3) : 0);
if (instance_exists(obj_undyne)) obj_undyne.shake_x = (und.flash > 26) ? choose(-3, 3) : 0;