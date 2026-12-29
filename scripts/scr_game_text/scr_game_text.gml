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
			with (obj_asgore) pose = "kneel_down";
			// TODO: pitch black, Asgore just waking up
			scr_text("* ...", "asgore", 9);
			scr_text("* Where... am I?", "asgore", 12);
				scr_asgore_pose("kneel");
			scr_text("* My head...", "asgore", 13);
				scr_asgore_pose("kneel_down");
			scr_text("* Flowery...", "asgore", 12);
			scr_text("* ...Kris...", "asgore", 13);
			scr_text("* Kris! I need to-!", "asgore", 41);
				scr_asgore_pose("yell");
			scr_text("* But I can't... see anything...", "asgore", 43);
				scr_asgore_pose("stand");
		break;
		
		case "self_2":
			with (obj_asgore) pose = "front";
			scr_text("* Can anyone... hear me?", "asgore", 44);
			scr_text("* Someone? Anyone?", "asgore", 22);
			scr_text("* ...", "asgore", 30);
				scr_asgore_pose("look_down");
			scr_text("* ...please?", "asgore", 21);
				// once the box closes: a beat of silence, then the bars clang and Asgore's surprised
				// (Z starts self_3 when you're ready)
				scr_snd_after_textbox_delayed(snd_locker, 1, 30);   // PLACEHOLDER metal bar clang
				scr_custom_call_after_textbox_delayed(function() { with (obj_asgore) surprise("shock"); }, 32);
		break;
		
		case "self_3":
			with (obj_asgore) pose = "shock";
			scr_text("* H-Hello?", "asgore", 41);
			scr_text("* Is someone there?", "asgore", 42);
			scr_text("* ...Asgore?", "undyne", 13);
			scr_text("* Undyne, is that you!?", "asgore", 19);
			scr_text("* Yeah, it's me.", "undyne", 10);
				scr_set_var_on_page_delayed(obj_undyne, "light_target", 1, 0);   // her light fades in
				scr_set_var_on_page_delayed(obj_undyne, "walk_in", true, 0);     // she steps up to the bars
			scr_text("* Where are we?|* Where did that... thing...", "asgore", 46);
			scr_text("* We're in the Bunker, Asgore.", "undyne", 11);
			scr_text("* Some PUNK kidnapped us and dragged us down here.", "undyne", 12);
				scr_undyne_pose("yell");
			scr_text("* ...", "asgore", 30);
				scr_undyne_pose("grab");
			scr_text("* So it was THEM that opened the fountain in my shop?", "asgore", 29);
				scr_asgore_pose("mad");
			scr_text("* I swear, when I get my hands on them, I'll", "asgore", 31);
				scr_text_interrupt();
			scr_text("* Don't get your hopes up, Asgore.", "undyne", 13);
				scr_undyne_pose("left");
			scr_text("* I've been here for a few days now.|* Or at least I think so.", "undyne", 14);
			scr_text("* Kinda losing track of time down here.", "undyne", 15);
			scr_text("* How did you...?", "asgore", 26);
				scr_asgore_pose("stand");
			scr_text("* Toriel called me in.|* Someone slashed the tires on her car.", "undyne", 13);
			scr_text("* So I walked into the house to check it out, and then I just...", "undyne", 10);
			scr_text("* ...somehow ended up wherever THAT place was?", "undyne", 8);
				scr_undyne_pose("grab");
			scr_text("* Undyne... that was a Dark World.", "asgore", 29);
			scr_text("* The thing I kept telling you about.", "asgore", 30);
			scr_text("* ...oh.", "undyne", 13);
			scr_text("* Well, uh...", "undyne", 14);
			scr_text("* Guess you weren't really crazy after all, huh?", "undyne", 11);
			scr_text("* ...", "asgore", 48);
				scr_asgore_pose("look_down");
			scr_text("* Sorry, Asgore.", "undyne", 17);
				scr_undyne_pose("left");
			scr_text("* It's okay, Undyne, I just...", "asgore", 46);
		break;
		
		case "self_4":
			with (obj_asgore) pose = "look_down";
			with (obj_undyne) stand();
			scr_text("* Wait.", "asgore", 43);
				scr_asgore_pose("stand");
			scr_text("* ...?", "undyne", 13);
			scr_text("* If you ended up in a Dark World...", "asgore", 44);
			scr_text("* ...then there was a Dark Fountain in Tori's house?", "asgore", 41);
				scr_asgore_pose("shock");
			scr_text("* ...I guess?", "undyne", 10);
			scr_text("* But how could that be...", "asgore", 42);
				scr_asgore_pose("look_down");
			scr_text("* And whoever took us...|* They weren't in her house...?", "asgore", 43);
			scr_text("* Didn't see them.", "undyne", 12);
			scr_text("* I did see Susie there, though, if that means anything.", "undyne", 10);
			scr_text("* Well, it could only have been one of a few people, but...", "asgore", 44);
				scr_asgore_pose("stand");
			scr_text("* As much as I believe it wasn't my family, I don't think Susie made it either.", "asgore", 30);
			scr_text("* She may not be the best influence on Kris, but she wouldn't go THAT far...", "asgore", 36);
			scr_text("* ...as far as I know.", "asgore", 24);
				scr_asgore_pose("look_down");
			scr_text("* Well, regardless.", "undyne", 14);
			scr_text("* Now that you're here, I can finally discuss an escape plan with someone.", "undyne", 11);
			scr_text("* Have they been at least... taking care of you?", "asgore", 43);
				scr_asgore_pose("stand");
			scr_text("* I haven't actually seen who \"they\" are yet.", "undyne", 14);
			scr_text("* Meals just keep showing up in my cell with no one around.", "undyne", 17);
			scr_text("* ...are they at least good meals?", "asgore", 33);
			scr_text("* Asgore.", "undyne", 12);
				scr_undyne_pose("left");
			scr_text("* I'm only asking.", "asgore", 34);
			scr_text("* ...it's mostly bread.", "undyne", 16);
			scr_text("* Oh dear.", "asgore", 19);
				scr_asgore_pose("shock");
			scr_text("* Point is, SOMEONE's here.|* I just never catch them.", "undyne", 10);
				scr_undyne_pose("grab");
			scr_text("* So next time, I'm staying awake until they show up.", "undyne", 11);
			scr_text("* And then?", "asgore", 47);
				scr_asgore_pose("stand");
			scr_text("* Then I'll have caught them!!!", "undyne", 8);
				scr_undyne_pose("yell");
		break;
		
		case "self_5":
			with (obj_asgore) pose = "look_down";
			with (obj_undyne) stand();
			scr_text("* The danger these fountains bring...", "asgore", 44);
			scr_text("* This must be why Flowery was so against me doing my research.", "asgore", 47);
			scr_text("* Who's... Flowery?", "undyne", 17);
			scr_text("* One of my... flowers.|* In my shop.", "asgore", 36);
			scr_text("* The one brave soul who really tested my patience...", "asgore", 34);
			scr_text("* And yet...", "asgore", 48);
			scr_text("* ...he never stopped caring for me.", "asgore", 13);
			scr_text("* I saw him badly wounded before I was taken back up into this world, but...", "asgore", 21);
			scr_text("* Wait, the kidnapper brought you through town too?", "undyne", 8);
				scr_undyne_pose("grab");
			scr_text("* ...", "asgore", 43);
			scr_text("* I guess so?", "asgore", 46);
				scr_asgore_pose("stand");
			scr_text("* Did you get a look at their face???", "undyne", 8);
				scr_undyne_pose("yell");
			scr_text("* I...", "asgore", 44);
				scr_undyne_pose("grab");
				scr_asgore_pose("look_down");
			scr_text("* It all happened so fast, but...", "asgore", 22);
			scr_text("* Clearly it was someone strong enough to drag both you and me down here...", "asgore", 46);
				scr_asgore_pose("stand");
			scr_text("* You ever met anyone with that much strength?", "undyne", 10);
			scr_text("* They could be an out-of-towner, Undyne.|* It is a possibility.", "asgore", 36);
			scr_text("* Asgore, when's the last time someone from another town came to visit us?", "undyne", 12);
				scr_undyne_pose("left");
			scr_text("* Well, Susie came with her family from somewhere else...", "asgore", 32);
			scr_text("* And I know Mr. Sans and his brother travelled to us as well...", "asgore", 32);
			scr_text("* Asgore, it wasn't someone from town.", "undyne", 10);
			scr_text("* I'm a cop.|* I know EVERYONE here.", "undyne", 11);
			scr_text("* What if it was... someone hurt? Damaged?", "asgore", 43);
			scr_text("* Someone hidden enough to blend in with the night?", "asgore", 46);
			scr_text("* ...", "undyne", 13);
			scr_text("* It's possible, but...", "undyne", 14);
			scr_text("* I don't know, this whole situation seems", "undyne", 10);
				scr_text_interrupt();
			scr_text("* Fishy, perchance?", "friend");
				// once the box closes: Friend appears and they're both surprised
				scr_custom_call_after_textbox_delayed(function()
				{
					with (obj_bunker_friend) alpha_target = 1;
					with (obj_asgore) surprise("shock");
					with (obj_undyne) surprise();
				}, 10);
		break;
		
		case "self_6":
			with (obj_asgore) pose = "down";
			with (obj_undyne) stand();
			scr_text("* Who the HECK are you???", "undyne", 8);
				scr_undyne_pose("yell");
			scr_text("* No one truly important.|* To you, at least.", "friend");
				scr_undyne_pose("grab");
				scr_asgore_pose("mad_down");
			scr_text("* But you can call me your friend.", "friend");
			scr_text("* Were you the one that kidnapped us?", "undyne", 10);
			scr_text("* Me? No no no, I do not partake in such levels of violence, friend.", "friend");
			scr_text("* ...usually.", "friend");
			scr_text("* But don't you just love it down here?", "friend");
			scr_text("* A place where you can be as free as you wish!|* Within your bars, of course.", "friend");
			scr_text("* That is not freedom, then.", "asgore", 25);
			scr_text("* Ah, but you're not seeing the bigger picture, Asgore!", "friend");
			scr_text("* It's all just a matter of", "friend");
				scr_text_interrupt();
			scr_text("* Why were we taken here?", "undyne", 10);
				scr_undyne_pose("down");
			scr_text("* And, more importantly, why us two specifically?", "undyne", 14);
			scr_text("* Patience, Undyne, patience.", "friend");
			scr_text("* I know how DETERMINED you are to escape from here.", "friend");
			scr_text("* Don't think I can't hear all your little conversations, friend.", "friend");
			scr_text("* And yes, all we're going to give you is bread.", "friend");
			scr_text("* Who... are you people?", "asgore", 46);
			scr_text("* That is not for you to know, Asgore. That is for you to discover over time.", "friend");
			scr_text("* For now, just think of us as a group of friends trying to make the world a better place,", "friend");
			scr_text("* through various acts of... \"generosity\".", "friend");
			scr_text("* Generosity??? You guys kidnapped us!", "undyne", 8);
				scr_undyne_pose("bang");
			scr_text("* What the heck is your definition of generous???", "undyne", 18);
				scr_undyne_pose("bang2");
			scr_text("* ...", "friend");
				scr_undyne_pose("grab");
			scr_text("* As to not bore you with the details, just understand this.", "friend");
			scr_text("* There are a few more friends we still need to collect.", "friend");
			scr_text("* And when everyone's here, we can all finally", "friend");
				scr_text_interrupt();
			scr_text("* Finally WHAT?", "undyne", 8);
				scr_undyne_pose("yell");
			scr_text("* In case you didn't know, punk, I'm a COP, so", "undyne", 11);
				scr_undyne_pose("grab");
				scr_text_interrupt();
			scr_text("* Undyne!", "asgore", 41);
				// box hides: something unseen hits Undyne from behind and she goes down. Z brings this line in.
				scr_text_wait();
				scr_set_var_on_page_delayed(obj_undyne, "hit_t", 0, 20);
				scr_set_var_on_page_delayed(obj_asgore, "exc_t", 60, 34);   // Asgore's "!" as she's hit
				scr_asgore_pose("shock", 34);
			scr_text("* ...", "asgore", 29);
				scr_asgore_pose("mad");
		break;
		
		case "self_7":
			with (obj_asgore) pose = "mad";
			with (obj_undyne) { hit_t = -1; shake_x = 0; fall = 1; fall_target = 1; light_target = 1; stand(); }
			if (!instance_exists(obj_bunker_box)) instance_create_depth(0, 0, -6000, obj_bunker_box);
			scr_text("* Gh... what'd you do to me?", "undyne", 16);
				scr_text_wait();
				scr_set_var_on_page_delayed(obj_bunker_box, "cue", "open", 0);
			scr_text("* Why do I feel so light...?", "undyne", 13);
			scr_text("* Don't you two recognize this place?", "friend");
			scr_text("* You've both looked after it so nicely!", "friend");
			scr_text("* ...Undyne.|* Be on your guard.", "asgore", 43);
			scr_text("* You know what happens when the CHIEF OF POLICE goes missing!?", "undyne", 8);
			scr_text("* The whole town turns upside down!", "undyne", 11);
			scr_text("* Does it?|* How exciting!", "friend");

			scr_text("* Gah...!|* Those are MY spears!!!", "undyne", 8);
				scr_text_wait();
				scr_set_var_on_page_delayed(obj_bunker_box, "cue", "spears", 0);
			scr_text("* I was just up there.|* It was very busy, what with the Festival and all.", "friend");
			scr_text("* ...They had it without me?", "undyne", 13);
			scr_text("* Someone else ran your strength tester.|* Everyone finally got a turn!", "friend");
			scr_text("* ...Nobody noticed?", "undyne", 17);
			scr_text("* Oh, somebody did!|* That teacher you invited to church!", "friend");
			scr_text("* She's been calling you many, many times.", "friend");
			scr_text("* ...Crap.", "undyne", 17);
			scr_text("* She's wondering if you hate her.|* Isn't that funny?", "friend");
			scr_text("* Hey... HEY!!! Leave her out of this!!!", "undyne", 8);

			scr_text("* Stop! Undyne has nothing to do with this!", "asgore", 41);
				scr_asgore_pose("front");
				scr_text_wait();
				scr_set_var_on_page_delayed(obj_bunker_box, "cue", "hand", 0);
			scr_text("* Oh, but she does!|* She got your old job!", "friend");
			scr_text("* And this place, too!", "friend");
			scr_text("* ...This place.", "asgore", 43);
				scr_asgore_pose("kneel");
			scr_text("* It always made her so nervous.", "friend");
			scr_text("* HEY! Who told you that!?", "undyne", 8);
			scr_text("* If you'd kept your badge, Asgore, she'd be at home right now!", "friend");
			scr_text("* ...", "asgore", 48);
				scr_asgore_pose("kneel_down");
			scr_text("* Don't listen to them, Asgore! I EARNED that badge!", "undyne", 11);
			scr_text("* Still so loud! Let's fix that.", "friend");

			scr_text("* Undyne...!", "asgore", 41);
				scr_asgore_pose("shock");
				scr_set_var_on_page_delayed(obj_bunker_box, "cue", "tail", 0);
				scr_text_wait();
			scr_text("* Please.|* You don't need to hurt us.", "asgore", 45);
				scr_asgore_pose("kneel_down");
			scr_text("* You've already got us here...", "asgore", 44);
			scr_text("* Why waste your time punishing us further?", "asgore", 46);
			scr_text("* A waste? Of MY time?", "friend");
			scr_text("* You've got all of this terribly wrong, Asgore.", "friend");
				// box hides: Friend laughs. Z brings this line in.
				scr_text_wait();
				scr_set_var_on_page_delayed(obj_bunker_friend, "laugh_t", 0, 10);
			scr_text("* It's just a matter of time before you understand.", "friend");
			scr_text("* Now, I will be taking my leave.", "friend");
			scr_text("* Salutations, my friends!", "friend");
			scr_text("* HEY! COME BACK HERE, PUNK!", "undyne", 8);
				// box hides: Friend fades away, then Undyne jumps back up. Z brings this line in.
				scr_text_wait();
				scr_set_var_on_page_delayed(obj_bunker_friend, "alpha_target", 0, 10);
				scr_set_var_on_page_delayed(obj_undyne, "fall_target", 0, 50);
				scr_undyne_pose("bang", 70);   // once she's back on her feet
		break;

		case "self_8":
			with (obj_asgore) pose = "kneel_down_left";
			with (obj_undyne) { fall_target = 0; stand(); }
			with (obj_bunker_friend) alpha_target = 0;
			scr_text("* ...", "undyne", 16);
			scr_text("* What now?", "undyne", 13);
			scr_text("* It appears as if we need to sit and wait.", "asgore", 22);
				scr_asgore_pose("kneel_left");
			scr_text("* For?", "undyne", 10);
			scr_text("* Help...?", "asgore", 43);
			scr_text("* Any escape plan on our own will be foiled instantly, it seems.", "asgore", 20);
				scr_asgore_pose("kneel_down_left");
			scr_text("* ...", "undyne", 12);
			scr_text("* That doesn't sound like the cop I know.", "undyne", 10);
			scr_text("* Undyne, I haven't been in that position in", "asgore", 44);
				scr_asgore_pose("kneel_left");
				scr_text_interrupt();
			scr_text("* I know, Asgore, but...", "undyne", 13);
				scr_undyne_pose("left");
			scr_text("* Remember when I was a kid? When I tried to fight you?", "undyne", 17);
				scr_asgore_pose("kneel");
			scr_text("* I couldn't land a single hit. Kept falling flat on my face.", "undyne", 15);
			scr_text("* And you didn't laugh. You helped me up and started training me.", "undyne", 15);
			scr_text("* That's where a lot of my perseverance comes from. My sense of justice...", "undyne", 9);
			scr_text("* The cop I know would never back down from a challenge,", "undyne", 11);
				scr_undyne_pose("grab");
			scr_text("* even when the odds are stacked against him a hundred to one.", "undyne", 11);
			scr_text("* ...", "asgore", 48);
				scr_asgore_pose("kneel_down");
			scr_text("* But after all this time?", "asgore", 43);
			scr_text("* I'm flattered, Undyne, but...", "asgore", 47);
				scr_asgore_pose("kneel");
			scr_text("* I'm not sure if I still have it in me.", "asgore", 21);
				scr_asgore_pose("kneel_down");
			scr_text("* Like HECK you don't!", "undyne", 8);
				scr_undyne_pose("yell");
			scr_text("* C'mon, Asgore. You're not as weak as you think you are.", "undyne", 9);
				scr_undyne_pose("grab");
				scr_asgore_pose("kneel");
			scr_text("* But they'll", "asgore", 41);
				scr_text_interrupt();
			scr_text("* Who cares if they're listening in???", "undyne", 8);
				scr_undyne_pose("bang");
			scr_text("* They got us good, but they won't get us again.", "undyne", 11);
				scr_undyne_pose("grab");
			scr_text("* And that's a cop's swear for you.", "undyne", 11);
			scr_text("* Besides... I gotta call somebody back.", "undyne", 9);
				scr_undyne_pose("down");
			scr_text("* ...", "asgore", 13);
			scr_text("* You're right.", "asgore", 27);
				scr_asgore_pose("mad");
			scr_text("* Let's figure this out.", "asgore", 26);
			scr_text("* NGAHHH!!!|* Heck yeah!!!", "undyne", 8);
				scr_undyne_pose("yell");
				// once the box closes: the song fades out, so it's silent for Asgore's monologue
				scr_custom_call_after_textbox_delayed(function() { scr_scene_song_stop(1500); }, 1);
		break;

		case "self_9":
			scr_flashback_dark(true);   // fade to black + no portraits from here on
			scr_text("* It was a beautiful day, wasn't it?", "asgore", 12);
			scr_text("* The flowers were blooming, the birds were singing...", "asgore", 9);
			scr_text("* ...", "asgore", 47);
			scr_text("* Where did it all go so wrong?", "asgore", 21);
			scr_text("* I've put so many people in danger...", "asgore", 22);
			scr_text("* But who am I to dictate the fate of others?", "asgore", 44);
			scr_text("* I was only ever crowned king of a Festival. I do not have the authority I think I have.", "asgore", 20);
			scr_text("* Someone up there must be playing a joke on me.", "asgore", 32);
			scr_text("* Well. Whoever's watching...", "asgore", 25);
			scr_text("* I will be a joke no longer.", "asgore", 27);
			scr_text("* ...", "asgore", 48);
			scr_text("* It seems I have been talking to myself.", "asgore", 39);
			scr_text("* Focus on the now, Asgore.", "asgore", 26);
			// END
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