// scr_text_shake(23, 28); -> Shake the letters between (and indcluding) x and y
// scr_text_color(23, 28, color, color, color, color); -> Turn the letters between (and indcluding) x and y different colors
// scr_text_face_spr(LEFT, spr_noelle_left_happy); -> Turning a sprite a direction (4-directional only)
// scr_obj_spawn_after_textbox(obj_desscircle, 680, 215, "Instances"); -> Spawning an object after the full textbox is done
// scr_obj_sprite_after_textbox(obj_dess, spr_dess_intro_body, false, snd_appear, 0.7); -> Sprite animation after textbox is done
// scr_obj_sprite_after_textbox_delayed(obj_dess, spr_dess_drool, true, 60); -> Same as above, but with a delay
// scr_text_speaker_shake(.5, 1); -> Shake the speaker during the line of text
// scr_text_cutoff_slow(11, 11, 0.1); -> Slows down the text, and cuts it off at letter x

/// @param text_id
function scr_game_text(_text_id)
{
	switch (_text_id)
	{
		case "self_1":
			// TODO: pitch black, Asgore just waking up
			scr_text("* ...", "asgore");
			scr_text("* Where... am I?", "asgore");
			scr_text("* My head...", "asgore");
			scr_text("* Flowery...", "asgore");
			scr_text("* ...Kris...", "asgore");
			scr_text("* Kris! I need to-!", "asgore");
			scr_text("* But I can't... see anything...", "asgore");
		break;
		
		case "self_2":
			scr_text("* Can anyone... hear me?", "asgore");
			scr_text("* Someone? Anyone?", "asgore");
			scr_text("* ...", "asgore");
			scr_text("* ...please?", "asgore");
		break;
		
		case "self_3":
			// TODO: metal bar sfx before this opens, Asgore surprised
			scr_text("* H-Hello?", "asgore");
			scr_text("* Is someone there?", "asgore");
			scr_text("* ...Asgore?", "undyne");
			scr_text("* Undyne, is that you!?", "asgore");
			scr_text("* Yeah, it's me.", "undyne");
			scr_text("* Where are we? Where did that... thing...", "asgore");
			scr_text("* We're in the Bunker, Asgore.", "undyne");
			scr_text("* Some PUNK kidnapped us and dragged us down here.", "undyne");
			scr_text("* ...", "asgore");
			scr_text("* So it was THEM that opened the fountain in my shop?", "asgore");
			scr_text("* I swear, when I get my hands on them, I'll", "asgore");
				scr_text_interrupt();
			scr_text("* It's no use, Asgore.", "undyne");
			scr_text("* I've been here for a few days now.|* Or at least I think so.", "undyne");
			scr_text("* Kinda losing track of time down here.", "undyne");
			scr_text("* When were you taken?", "asgore");
			scr_text("* Toriel called me in.|* Someone slashed the tires on her car.", "undyne");
			scr_text("* So I walked into the house to check it out, and then I just...", "undyne");
			scr_text("* ...somehow ended up wherever THAT place was?", "undyne");
			scr_text("* Undyne... that was a Dark World.", "asgore");
			scr_text("* The thing I kept telling you about.", "asgore");
			scr_text("* ...oh.", "undyne");
			scr_text("* Well, uh...", "undyne");
			scr_text("* Guess you weren't really crazy after all, huh?", "undyne");
			scr_text("* ...", "asgore");
			scr_text("* Sorry, Asgore.", "undyne");
			scr_text("* It's okay, Undyne, I just", "asgore");
				scr_text_interrupt();
		break;
		
		case "self_4":
			scr_text("* Wait.", "asgore");
			scr_text("* ...?", "undyne");
			scr_text("* Did you say there was a Dark Fountain in Tori's house?", "asgore");
			scr_text("* ...yeah?", "undyne");
			scr_text("* But how could that be...", "asgore");
			scr_text("* I assume that thing wasn't... in her house...?", "asgore");
			scr_text("* Didn't see it.", "undyne");
			scr_text("* I did see Susie there, though, if that means anything.", "undyne");
			scr_text("* Well, it could only have been one of a few people, and...", "asgore");
			scr_text("* As much as I believe it wasn't my family, I don't think Susie made it either.", "asgore");
			scr_text("* She may not be the best influence on Kris, but she wouldn't go THAT far...", "asgore");
			scr_text("* ...as far as I know.", "asgore");
			scr_text("* Well, regardless.", "undyne");
			scr_text("* Now that there's someone else here, I can finally work out an escape plan.", "undyne");
			scr_text("* Have they been at least... taking care of you?", "asgore");
			scr_text("* I haven't actually seen who \"they\" are yet.", "undyne");
			scr_text("* Meals just keep showing up in my cell with no one around.", "undyne");
			scr_text("* ...are they at least good meals?", "asgore");
			scr_text("* Asgore.", "undyne");
			scr_text("* I'm only asking!", "asgore");
			scr_text("* ...it's mostly bread.", "undyne");
			scr_text("* Oh dear.", "asgore");
			scr_text("* Point is, SOMEONE's here.|* I just never catch them.", "undyne");
		break;
		
		case "self_5":
			scr_text("* This must be why Flowery was so against me doing my research.", "asgore");
			scr_text("* Who's... Flowery?", "undyne");
			scr_text("* One of my... flowers.|* In my shop.", "asgore");
			scr_text("* The one brave soul who really tested my patience...", "asgore");
			scr_text("* And yet...", "asgore");
			scr_text("* ...he never stopped caring for me.", "asgore");
			scr_text("* I saw him badly wounded before I was taken back up into this world, but...", "asgore");
			scr_text("* Wait, the kidnapper brought you through town too?", "undyne");
			scr_text("* ...", "asgore");
			scr_text("* I guess so?", "asgore");
			scr_text("* Did you get a look at their face???", "undyne");
			scr_text("* I...", "asgore");
			scr_text("* It all happened so fast, but...", "asgore");
			scr_text("* Clearly it was someone strong enough to drag both you and me down here...", "asgore");
			scr_text("* You ever met anyone with that much strength?", "undyne");
			scr_text("* They could be an out-of-towner, Undyne. It is a possibility.", "asgore");
			scr_text("* Asgore, when's the last time someone from another town came to visit here?", "undyne");
			scr_text("* Well, Susie came with her family from somewhere else...", "asgore");
			scr_text("* And I know Mr. Sans and his brother travelled to us as well...", "asgore");
			scr_text("* Asgore, it wasn't someone we know.", "undyne");
			scr_text("* I would've recognized their face.", "undyne");
			scr_text("* What if it was... someone hurt? Damaged?", "asgore");
			scr_text("* Someone hidden enough to blend in with the night?", "asgore");
			scr_text("* ...", "undyne");
			scr_text("* It's possible, but...", "undyne");
			scr_text("* I don't know, this whole situation seems", "undyne");
				scr_text_interrupt();
			scr_text("* Fishy, perchance?", "friend");
			// TODO: Asgore and Undyne both surprised
		break;
		
		case "self_6":
			scr_text("* Who the HECK are you???", "undyne");
			scr_text("* No one truly important.|* To you, at least.", "friend");
			scr_text("* But you can call me your friend.|* Everyone does!", "friend");
			scr_text("* Were you the one that kidnapped us?", "undyne");
			scr_text("* Me? No no no, I do not partake in such levels of violence, friend.", "friend");
			scr_text("* ...usually.", "friend");
			scr_text("* But don't you just love it down here?", "friend");
			scr_text("* A place where you can be as free as you wish!", "friend");
			scr_text("* Within your bars, of course.", "friend");
			scr_text("* That is not freedom, then.", "asgore");
			scr_text("* Ah, but you're not seeing the bigger picture, Asgore!", "friend");
			scr_text("* It's all just a matter of", "friend");
				scr_text_interrupt();
			scr_text("* Why were we taken here?", "undyne");
			scr_text("* And, more importantly, why us two specifically?", "undyne");
			scr_text("* Patience, Undyne, patience.", "friend");
			scr_text("* I know how DETERMINED you are to escape from here.", "friend");
			scr_text("* Don't think I can't hear all your little conversations, friend.", "friend");
			scr_text("* And yes, all we're going to give you is bread.", "friend");
			scr_text("* Who... are you people?", "asgore");
			scr_text("* That is not for you to know, Asgore. That is for you to discover over time.", "friend");
			scr_text("* For now, just think of us as a group of friends trying to make the world a better place,", "friend");
			scr_text("* through various acts of... \"generosity\".", "friend");
			scr_text("* Generosity??? You kidnapped us!|* What the heck is your definition of generous?", "undyne");
			scr_text("* ...", "friend");
			scr_text("* As to not bore you with the details, just understand this.", "friend");
			scr_text("* There are a few more friends we still need to collect.", "friend");
			scr_text("* And when everyone's here, we can all finally", "friend");
				scr_text_interrupt();
			scr_text("* Finally WHAT?", "undyne");
			scr_text("* In case you didn't know, punk, I'm a COP, so", "undyne");
				scr_text_interrupt();
			// TODO: an unseen projectile hits Undyne from behind (before the next line)
			scr_text("* Undyne!", "asgore");
			scr_text("* ...", "asgore");
		break;
		
		case "self_7":
			scr_text("* Please. You don't need to hurt us.", "asgore");
			scr_text("* You've already got us here...", "asgore");
			scr_text("* Why waste your time punishing us further?", "asgore");
			scr_text("* A waste? Of MY time?", "friend");
			// TODO: Friend laughs
			scr_text("* You've got all of this terribly wrong, Asgore.", "friend");
			scr_text("* It's just a matter of time before you understand.", "friend");
			scr_text("* Now, I will be taking my leave.", "friend");
			scr_text("* Salutations, my friends!", "friend");
			// TODO: Friend leaves
			scr_text("* HEY! COME BACK HERE, PUNK!", "undyne");
		break;
		
		case "self_8":
			scr_text("* ...", "undyne");
			scr_text("* What now?", "undyne");
			scr_text("* It appears as if we need to sit and wait.", "asgore");
			scr_text("* For?", "undyne");
			scr_text("* Help...?", "asgore");
			scr_text("* Any escape plan will be foiled instantly, it seems.", "asgore");
			scr_text("* ...", "undyne");
			scr_text("* That doesn't sound like the cop I know.", "undyne");
			scr_text("* Undyne, I haven't been in that position in", "asgore");
				scr_text_interrupt();
			scr_text("* I know, Asgore, but...", "undyne");
			scr_text("* Remember when I was a kid? When I tried to fight you?", "undyne");
			scr_text("* I couldn't land a single hit. Kept falling flat on my face.", "undyne");
			scr_text("* And you didn't laugh. You helped me up and started training me.", "undyne");
			scr_text("* That's where a lot of my perseverance comes from. My sense of justice...", "undyne");
			scr_text("* The cop I know would never back down from a challenge,", "undyne");
			scr_text("* even when the odds are stacked against him a hundred to one.", "undyne");
			scr_text("* ...", "asgore");
			scr_text("* But after all this time?", "asgore");
			scr_text("* I'm flattered, Undyne, but...", "asgore");
			scr_text("* I'm not sure if I still have it in me.", "asgore");
			scr_text("* Like HECK you don't!", "undyne");
			scr_text("* C'mon, Asgore. You're not as weak as you think you are.", "undyne");
			scr_text("* But they'll", "asgore");
				scr_text_interrupt();
			scr_text("* Who cares if they're listening in???", "undyne");
			scr_text("* They got us once, but they won't get us again.", "undyne");
			scr_text("* And that's a cop's swear for you.", "undyne");
			scr_text("* ...", "asgore");
			scr_text("* You're right.", "asgore");
			scr_text("* Let's figure this out.", "asgore");
			scr_text("* NGAHHH!!! Heck yeah!!!", "undyne");
		break;
		
		case "self_9":
			// TODO: Asgore dark screen
			scr_text("* It was a beautiful day, wasn't it?", "asgore");
			scr_text("* The flowers were blooming, the birds were singing...", "asgore");
			scr_text("* ...", "asgore");
			scr_text("* Where did it all go so wrong?", "asgore");
			scr_text("* I've put so many people in danger...", "asgore");
			scr_text("* But who am I to dictate the fate of others?", "asgore");
			scr_text("* No one has crowned me king. I do not have the authority I think I have.", "asgore");
			scr_text("* Someone up there must be playing a joke on me.", "asgore");
			scr_text("* Well. Whoever's watching...", "asgore");
			scr_text("* I will be a joke no longer.", "asgore");
			scr_text("* ...", "asgore");
			scr_text("* It seems I have been talking to myself.", "asgore");
			scr_text("* Focus on the now, Asgore.", "asgore");
			// END
		break;
/*

*/


		/*array_push(obj_cutscenehandler_midfightattacks.after_textbox_queue, {
			type: "tenna_battle_intro"
			});*/
				
	
		/* Warp Code:
		if (instance_exists(obj_cutscenehandler_midfightattacks))
			    {
			        obj_cutscenehandler_midfightattacks.waiting_for_warp = true;
			    }
		*/
		
		/* Pitching Music:
			global.song = { sound: sng_?, bpm: ?, beats: ? };
			global.music = audio_play_sound(sng_?, 1, true);
			audio_sound_pitch(global.music, 0.7);
			global.song_start = current_time;
		*/
		/* Summoning UI (Not in battle):
			if (instance_exists(obj_UI))
			{
			    instance_destroy(obj_UI);
			}
			instance_create_depth(0, 0, -5000, obj_UI);
		    audio_stop_all();
		    global.song = { sound: sng_cmmm, bpm: 130, beats: 9999 };
			global.music = audio_play_sound(sng_cmmm, 1, true);
			audio_sound_pitch(global.music, 1.25);
			global.song_start = current_time;
		*/
		
		/* Movement Queue:
			scr_queue_movement_group_after_textbox([
				   { obj: obj_gerson, sprite: spr_gerson_hammer_walkright_lantern, loop: true, dx: 15, dy: 3, speed: .2, duration: 75 },
				   { obj: obj_mewmew, sprite: spr_ghost_shocked_left, loop: false, dx: 0, dy: -10, speed: .2, duration: 75 }
			]);
		*/
		
		// Battle Example:
		/* case "self_18":
			if (instance_exists(obj_UI))
			{
			    instance_destroy(obj_UI);
			}
			instance_create_depth(0, 0, -5000, obj_UI);
		    obj_UI.sprite_index = spr_UI_Pink;
			obj_mewmew.sprite_index = spr_ghost_shocked_left;
		    var pink = obj_mewmew;
		    var _seq = instance_create_depth(0, 0, 0, obj_fight_sequencer);
		    _seq.sequence = [
				{
			        type: "ui_sequence",
			        steps: [
			            { sprite: spr_UI_Pink, delay: 30 },
			            { sprite: spr_UI_Pink_Defend, snd: snd_select_reverb, delay: 30 },
			        ]
			    },
		        { type: "talk", batch: [ { speaker: pink, text: "Hey! Hey!!! HEY!!!"} ] },
				{ type: "talk", batch: [ { speaker: pink, text: "GERSON!!! I'M ON YOUR SIDE!!!" } ] },
				{ type: "talk", batch: [ { speaker: pink, text: "WHAT'S GOING ON???" } ] },
		        { type: "attack", attacker: obj_sound_of_justice, data: global.atk_sound_of_justice_hammers },
				{
			        type: "ui_sequence",
			        steps: [
			            { sprite: spr_UI_Pink, delay: 30 },
			            { sprite: spr_UI_Pink_Defend, snd: snd_select_reverb, delay: 30 },
			        ]
			    },
		        { type: "talk", batch: [ { speaker: pink, text: "DIDN'T WE PLAN TO DO THIS???" } ] },
				{ type: "talk", batch: [ { speaker: pink, text: "WHY ARE YOU ATTACKING ME???" } ] },
		        { type: "attack", kind: "custom", start_func: scr_start_giant_hammer_attack },
				{
			        type: "ui_sequence",
			        steps: [
			            { sprite: spr_UI_Pink, delay: 30 },
			            { sprite: spr_UI_Pink_Defend, snd: snd_select_reverb, delay: 30 },
			        ]
			    },
				{ type: "talk", batch: [ { speaker: pink, text: "You know I can't take damage... right???" } ] },
				{ type: "talk", batch: [ { speaker: pink, text: "So... quit it!!!" } ] },
				{ type: "attack", kind: "custom", start_func: scr_start_falling_hammer_attack },
				{
			        type: "ui_sequence",
			        steps: [
			            { sprite: spr_UI_Pink, delay: 30 },
			            { sprite: spr_UI_Pink_Defend, snd: snd_select_reverb, delay: 30 },
			        ]
			    },
				{ type: "sprite", target: obj_mewmew, new_sprite: spr_ghost_wistful },
				{ type: "talk", batch: [ { speaker: pink, text: "We need to... find my body..." } ] },
				{ type: "sprite", target: obj_mewmew, new_sprite: spr_ghost_yelling_right },
				{ type: "talk", batch: [ { speaker: pink, text: "Damn it, Gerson, don't you double-cross me too!!!" } ] },
				{ type: "sprite", target: obj_mewmew, new_sprite: spr_ghost_shocked_left },
				{ type: "attack", kind: "custom", start_func: scr_start_gavel_slam_attack },
				{
			        type: "ui_sequence",
			        steps: [
			            { sprite: spr_UI_Pink, delay: 30 },
			            { sprite: spr_UI_Pink_Defend, snd: snd_select_reverb, delay: 30 },
			        ]
			    },
				{ type: "sprite", target: obj_mewmew, new_sprite: spr_ghost_wistful },
				{ type: "talk", batch: [ { speaker: pink, text: "Come on, Gerson. I don't want to fight you." } ] },
				{ type: "talk", batch: [ { speaker: pink, text: "So stop fighting me..." } ] },
		        // add more talk/attack pairs as you write more dialogue/attacks
		    ];		
		break;
		
		case "self_19":
			scr_ui_reverse(sng_empty);
			audio_stop_all();
			scr_text("* Please...", "mewmewghost");
				scr_portrait_on_page(spr_pinkghost_scared);
	        scr_portrait_tail_off();
	        scr_snd_after_textbox(snd_sojlaugh, 1);
	        scr_obj_sprite_after_textbox(obj_sound_of_justice, spr_sound_of_justice_laugh, true);
	        scr_custom_call_after_textbox_delayed(scr_spawn_soj_hit_hammer, 113); // mid-laugh hammer hit
			scr_obj_sprite_after_textbox_delayed(obj_mewmew, spr_ghost_shocked_left, false, 120);
	        scr_custom_call_after_textbox_delayed(scr_start_pan_and_reveal_left, 150); // shortly after the hit
		break;
	*/
	}
}