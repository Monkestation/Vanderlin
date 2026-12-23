/datum/emote
	var/key = "" //What calls the emote
	var/key_third_person = "" //This will also call the emote
	var/message = "" //Message displayed when emote is used
	var/message_mime = "" //Message displayed if the user is a mime
	var/message_monkey = "" //Message displayed if the user is a monkey
	var/message_simple = "" //Message to display if the user is a simple_animal
	var/message_param = "" //Message to display if a param was given
	var/message_muffled = null //Message to display if the user is muffled
	var/emote_type = EMOTE_VISIBLE //Whether the emote is visible or audible
	/// Checks if the mob is restrained before performing the emote
	var/restraint_check = FALSE
	/// Checks if the mob can use its hands before performing the emote.
	var/hands_use_check = FALSE
	/// Checks if the mob is not incapacitated before performing the emote.
	var/incapacitated_check = FALSE
	var/muzzle_ignore = FALSE //Will only work if the emote is EMOTE_AUDIBLE
	var/list/mob_type_allowed_typecache = /mob //Types that are allowed to use that emote
	var/list/mob_type_blacklist_typecache //Types that are NOT allowed to use that emote
	var/list/mob_type_ignore_stat_typecache
	/// Trait that is required to use this emote.
	var/trait_required
	/// In which state can you use this emote? (Check stat.dm for a full list of them)
	var/stat_allowed = CONSCIOUS
	var/sound //Sound to play when emote is called
	var/vary = FALSE	//used for the honk borg emote
	/// Can only code call this event instead of the player.
	var/only_forced_audio = FALSE
	/// The cooldown between the uses of the emote.
	var/cooldown = 0.8 SECONDS
	/// Blocks any intentional emote use for this time.
	var/mute_time = 3 SECONDS
	/// Ignore emote block applied from mute_time. cooldown is still respected
	var/ignore_mute_time
	var/nomsg = FALSE
	var/soundping = TRUE
	var/ignore_silent = FALSE
	var/snd_vol = 100
	var/snd_range = -1
	// Whether this should show on runechat
	var/show_runechat = TRUE
	// Explicitly defined runechat message, if it's not defined and `show_runechat` is TRUE then it will use `message` instaed
	var/runechat_msg = null

/datum/emote/New()
	if (ispath(mob_type_allowed_typecache))
		switch (mob_type_allowed_typecache)
			if (/mob)
				mob_type_allowed_typecache = GLOB.typecache_mob
			if (/mob/living)
				mob_type_allowed_typecache = GLOB.typecache_living
			else
				mob_type_allowed_typecache = typecacheof(mob_type_allowed_typecache)
	else
		mob_type_allowed_typecache = typecacheof(mob_type_allowed_typecache)
	mob_type_blacklist_typecache = typecacheof(mob_type_blacklist_typecache)
	mob_type_ignore_stat_typecache = typecacheof(mob_type_ignore_stat_typecache)

/datum/emote/proc/adjacentaction(mob/user, mob/target)
	return

/**
 * Handles the modifications and execution of emotes.
 *
 * Arguments:
 * * user - Person that is trying to send the emote.
 * * params - Parameters added after the emote.
 * * type_override - Override to the current emote_type.
 * * intentional - Bool that says whether the emote was forced (FALSE) or not (TRUE).
 * * targeted - The emote targets adjacent mobs. Runs asynchronously.
 */
/datum/emote/proc/run_emote(mob/user, params, type_override, intentional = FALSE, targeted = FALSE)
	if(targeted)
		INVOKE_ASYNC(src, PROC_REF(async_targeted_emote), user, params, type_override, intentional)
		return

	var/raw_msg = select_message_type(user, intentional)
	var/msg = raw_msg
	if(params && message_param)
		msg = select_param(user, params)

	msg = replace_pronoun(user, msg)

	if(!msg && nomsg == FALSE)
		return

	var/msg_for_runechat = msg
	if(!nomsg)
		user.log_message(msg, LOG_EMOTE)
		msg = "<b>[user]</b> " + msg

	var/pitch = 1 //bespoke vary system so deep voice/high voiced humans
	if(isliving(user))
		var/mob/living/L = user
		pitch = L.get_emote_pitch()

	var/sound/tmp_sound = get_sound(user)
	if(!istype(tmp_sound))
		tmp_sound = sound(get_sfx(tmp_sound))
	if(tmp_sound && should_play_sound(user, intentional))
		tmp_sound.frequency = pitch
		if(ishuman(user))
			var/mob/living/carbon/human/H = user
			if(H.voice_type == VOICE_TYPE_ANDRO)
				tmp_sound.frequency = pitch * 0.92
		playsound(user, tmp_sound, snd_vol, FALSE, snd_range, soundping = soundping)
	if(!nomsg)
		for(var/mob/M in GLOB.dead_mob_list)
			if(!M.client || isnewplayer(M))
				continue
			var/T = get_turf(user)
			if(M.stat == DEAD && M.client && (M.client.prefs?.read_preference(/datum/preference/bitwise/chat_toggles) & CHAT_GHOSTSIGHT) && !(M in viewers(T, null)))
				M.show_message(msg)
		var/runechat_msg_to_use = null
		if(show_runechat && !(emote_type & EMOTE_AUDIBLE))
			runechat_msg_to_use = runechat_msg ? runechat_msg : msg_for_runechat
		if(emote_type & EMOTE_AUDIBLE)
			user.audible_message(msg, runechat_message = runechat_msg_to_use)
		else
			user.visible_message(msg, runechat_message = runechat_msg_to_use)

	// SEND_SIGNAL(user, COMSIG_MOB_EMOTE, src, key, type_override, message, intentional)
	// SEND_SIGNAL(user, COMSIG_MOB_EMOTED(key))

/datum/emote/proc/async_targeted_emote(mob/user, params, type_override, intentional)
	var/list/mobsadjacent = list()
	var/mob/chosenmob
	for(var/mob/living/target_mob in view(user, 2))
		if(target_mob.rogue_sneaking) // No detecting sneaky people.
			continue
		mobsadjacent += target_mob
	if(length(mobsadjacent))
		chosenmob = browser_input_list(user, "[key] who?", "XYLIX", mobsadjacent)
	if(istype(chosenmob))
		if(user.Adjacent(chosenmob))
			params = chosenmob.name
			adjacentaction(user, chosenmob)
			run_emote(user, params, type_override, intentional, targeted = FALSE)

/mob/living/proc/get_emote_pitch()
	return clamp(voice_pitch, 0.5, 2)

/mob/living/carbon/human/get_emote_pitch()
	var/final_pitch = ..()
	var/pitch_modifier = 0
	if(HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS))
		return final_pitch
	if(GET_MOB_ATTRIBUTE_VALUE(src, STAT_STRENGTH) > 10)
		pitch_modifier -= (GET_MOB_ATTRIBUTE_VALUE(src, STAT_STRENGTH) - 10) * 0.03
	else if(GET_MOB_ATTRIBUTE_VALUE(src, STAT_STRENGTH) < 10)
		pitch_modifier += (10 - GET_MOB_ATTRIBUTE_VALUE(src, STAT_STRENGTH)) * 0.03
	return clamp(final_pitch + pitch_modifier, 0.5, 2)

/datum/emote/proc/get_env(mob/living/user)
	return

/datum/emote/living/get_env(mob/living/user)
	if(ishuman(user))
		var/mob/living/carbon/human/H = user
		if(H.head)
			var/obj/item/clothing/I = H.head
			if(I.emote_environment)
				return I.emote_environment

/datum/emote/proc/get_sound(mob/living/user)
	return sound //by default just return this var.

/datum/emote/living/get_sound(mob/living/user)
	if(sound)
		return sound
	else if(ishuman(user))
		var/mob/living/carbon/human/H = user
		var/used_sound
		var/possible_sounds
		var/modifier
		if(H.age == AGE_OLD)
			modifier = "old"
		if(!ignore_silent && !H.can_speak() || (!ignore_silent && HAS_TRAIT(H, TRAIT_MUTE)) || (!ignore_silent && HAS_TRAIT(H, TRAIT_BAGGED)))
			modifier = "silenced"
		if(user.gender == FEMALE && H.dna.species.soundpack_f)
			possible_sounds = H.dna.species.soundpack_f.get_sound(key,modifier)
		else if(H.dna.species.soundpack_m)
			possible_sounds = H.dna.species.soundpack_m.get_sound(key,modifier)
		if(H.voice_type)
			switch (H.voice_type)
				if (VOICE_TYPE_MASC, VOICE_TYPE_MASC_FOP)
					possible_sounds = H.dna.species.soundpack_m.get_sound(key, modifier)
				if (VOICE_TYPE_FEM, VOICE_TYPE_FEM_DAINTY, VOICE_TYPE_FEM_HAUGHTY, VOICE_TYPE_ANDRO)
					if (H.dna.species.soundpack_f)
						possible_sounds = H.dna.species.soundpack_f.get_sound(key, modifier)
					else
						possible_sounds = H.dna.species.soundpack_m.get_sound(key, modifier)
		if(!possible_sounds)
			return
		if(islist(possible_sounds))
			var/list/PS = possible_sounds
			if(PS.len > 1)
				used_sound = pick_n_take(possible_sounds)
				if(used_sound == H.last_sound)
					used_sound = pick(possible_sounds)
			else
				used_sound = pick(possible_sounds)
		else //direct file
			used_sound = possible_sounds
		H.last_sound = used_sound
		return used_sound
	else
		return user.get_sound(key)

/mob/living/proc/get_sound(input)
	return

/datum/emote/proc/replace_pronoun(mob/user, message)
	if(findtext(message, "their"))
		message = replacetext(message, "their", user.p_their())
	if(findtext(message, "them"))
		message = replacetext(message, "them", user.p_them())
	if(findtext(message, "%s"))
		message = replacetext(message, "%s", user.p_s())
	return message

/datum/emote/proc/select_message_type(mob/user, intentional)
	. = message
	if(message_muffled && iscarbon(user))
		var/mob/living/carbon/C = user
		if(!C.can_speak_vocal())
			. = message_muffled
		if(!muzzle_ignore && C.mouth?.muteinmouth && (emote_type & EMOTE_AUDIBLE))
			. = message_muffled
		if(!muzzle_ignore && (emote_type & EMOTE_AUDIBLE) && HAS_TRAIT(C, TRAIT_BAGGED))
			. = message_muffled

	if(!muzzle_ignore && HAS_TRAIT(user, TRAIT_MUTE) && (emote_type & EMOTE_AUDIBLE))
		return "makes a [pick("strong ", "weak ", "")]noise."
	if(user.mind && user.mind.miming && message_mime)
		. = message_mime
	else if(isanimal(user) && message_simple)
		. = message_simple

/datum/emote/proc/select_param(mob/user, params)
	return replacetext(message_param, "%t", params)

/datum/emote/proc/can_run_emote(mob/user, status_check = TRUE, intentional = FALSE)
	if(trait_required && !HAS_TRAIT(user, trait_required))
		return FALSE
	if(!is_type_in_typecache(user, mob_type_allowed_typecache))
		return FALSE
	if(is_type_in_typecache(user, mob_type_blacklist_typecache))
		return FALSE
	if(status_check && !is_type_in_typecache(user, mob_type_ignore_stat_typecache))
		if(user.stat > stat_allowed)
			if(!intentional)
				return FALSE
			switch(user.stat)
				if(SOFT_CRIT)
					to_chat(user, span_warning("I cannot [key] while in a critical condition!"))
				if(UNCONSCIOUS, HARD_CRIT)
					to_chat(user, span_warning("I cannot [key] while unconscious!"))
				if(DEAD)
					to_chat(user, span_warning("I cannot [key] while dead!"))
			return FALSE
		if(restraint_check && HAS_TRAIT(user, TRAIT_RESTRAINED))
			if(!intentional)
				return FALSE
			to_chat(user, span_warning("I cannot [key] while restrained!"))
			return FALSE
		if(hands_use_check && HAS_TRAIT(user, TRAIT_HANDS_BLOCKED))
			if(!intentional)
				return FALSE
			to_chat(user, span_warning("I cannot use my hands to [key] right now!"))
			return FALSE
		if(incapacitated_check && HAS_TRAIT(user, TRAIT_INCAPACITATED))
			if(!intentional)
				return FALSE
			to_chat(user, span_warning("I cannot use your hands to [key] right now!"))
			return FALSE

	if(HAS_TRAIT(user, TRAIT_EMOTEMUTE))
		return FALSE

	return TRUE

/**
 * Check to see if the user should play a sound when performing the emote.
 *
 * Arguments:
 * * user - Person that is doing the emote.
 * * intentional - Bool that says whether the emote was forced (FALSE) or not (TRUE).
 *
 * Returns a bool about whether or not the user should play a sound when performing the emote.
 */
/datum/emote/proc/should_play_sound(mob/user, intentional = FALSE)
	if(emote_type & EMOTE_AUDIBLE && !hands_use_check)
		if(HAS_TRAIT(user, TRAIT_MUTE))
			return FALSE
		if(iscarbon(user))
			var/mob/living/carbon/loud_mouth = user
			if(!muzzle_ignore && (!loud_mouth.can_speak_vocal() || HAS_TRAIT(loud_mouth, TRAIT_BAGGED)))
				return FALSE
			if(!HAS_TRAIT(loud_mouth, TRAIT_NO_ORGAN_PROCESS) && loud_mouth.dna?.species?.organs[ORGAN_SLOT_TONGUE]) // we dont need a tongue to speak
				if(!loud_mouth.getorganslot(ORGAN_SLOT_TONGUE))
					return FALSE

	if(only_forced_audio && intentional)
		return FALSE

	return TRUE
