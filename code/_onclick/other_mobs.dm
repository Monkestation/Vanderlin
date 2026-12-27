/*
	Humans:
	Adds an exception for gloves, to allow special glove types like the ninja ones.

	Otherwise pretty standard.
*/
/mob/living/carbon/UnarmedAttack(atom/A, proximity_flag, list/modifiers, atom/source)
	if(HAS_TRAIT(src, TRAIT_HANDS_BLOCKED))
		return FALSE

	if(!has_active_hand()) //can't attack without a hand.
		to_chat(src, span_warning("I lack working hands."))
		return FALSE

	if(!has_hand_for_held_index(used_hand)) //can't attack without a hand.
		to_chat(src, span_warning("I can't move this hand."))
		return FALSE

	var/obj/item/grabbing/arm_grab = check_arm_grabbed(active_hand_index)
	if(arm_grab)
		// to_chat(src, span_warning("Someone is grabbing my arm!"))
		resist_grab()
		return TRUE

	// Special glove functions:
	// If the gloves do anything, have them return 1 to stop
	// normal attack_hand() here.
	var/obj/item/clothing/gloves/G = gloves // not typecast specifically enough in defines
	if(proximity_flag && istype(G) && G.Touch(A,1))
		return TRUE

	//This signal is needed to prevent gloves of the north star + hulk.
	if(SEND_SIGNAL(src, COMSIG_HUMAN_EARLY_UNARMED_ATTACK, A, proximity_flag) & COMPONENT_CANCEL_ATTACK_CHAIN)
		return TRUE

	if(SEND_SIGNAL(src, COMSIG_HUMAN_MELEE_UNARMED_ATTACK, A, proximity_flag, modifiers) & COMPONENT_CANCEL_ATTACK_CHAIN)
		return TRUE

	var/rmb_stam_penalty = 1
	if(istype(rmb_intent, /datum/rmb_intent/strong) || istype(rmb_intent, /datum/rmb_intent/swift))
		rmb_stam_penalty = 1.5	//Uses a modifer instead of a flat addition, less than weapons no matter what rn. 50% extra stam cost basically.

	if(isliving(A))
		var/mob/living/L = A
		if(!used_intent.noaa)
			playsound(src, pick(GLOB.unarmed_swingmiss), 100, FALSE)

		var/intent_drain = used_intent.get_releasedrain()
		adjust_stamina(ceil(intent_drain * rmb_stam_penalty))

		if(L.checkmiss(src))
			return TRUE

		if(has_status_effect(/datum/status_effect/buff/empowered_strike) || !L.checkdefense(used_intent, src))
			if(LAZYACCESS(modifiers, RIGHT_CLICK))
				if(L.attack_hand_secondary(src, modifiers) != SECONDARY_ATTACK_CALL_NORMAL)
					return TRUE
			L.attack_hand(src, modifiers)
		return TRUE

	var/item_skip = FALSE
	if(isitem(A))
		var/obj/item/I = A
		if(I.w_class < WEIGHT_CLASS_GIGANTIC)
			item_skip = TRUE

	if(!item_skip && ismovable(A))
		var/atom/movable/thing = A
		if(istype(used_intent, INTENT_GRAB))
			if(!thing.anchored)
				start_pulling(thing) //add params to grab bodyparts based on loc
				return TRUE

		if(istype(used_intent, INTENT_DISARM))
			if(!thing.anchored)
				var/stam_loss = max(100 - (GET_MOB_ATTRIBUTE_VALUE(src, STAT_STRENGTH) * 10), 5)
				visible_message(span_info("[src] pushes [thing]."), span_info("I push [thing]."))
				if(adjust_stamina(stam_loss))
					PushAM(thing, MOVE_FORCE_STRONG)

				changeNext_move(CLICK_CD_MELEE)
				return TRUE

	if(LAZYACCESS(modifiers, RIGHT_CLICK))
		if(A.attack_hand_secondary(src, modifiers) != SECONDARY_ATTACK_CALL_NORMAL)
			return TRUE

	A.attack_hand(src, modifiers)

/mob/living/attack_hand(mob/living/user, list/modifiers)
	. = ..()
	if(.)
		return

	if(user.cmode || !istype(user.rmb_intent, /datum/rmb_intent/weak))
		return

	if(user.perform_surgery(src, IMPLEMENT_HAND, LAZYACCESS(modifiers, RIGHT_CLICK)))
		return TRUE

/mob/living/carbon/human/attack_hand_secondary(mob/user, list/modifiers)
	. = ..()
	if(. == SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN)
		return

	if(user.cmode)
		return SECONDARY_ATTACK_CALL_NORMAL // Punch

	if(!ishuman(user) || user == src)
		return

	if(istype(user.rmb_intent, /datum/rmb_intent/weak))
		var/zones = list(
			BODY_ZONE_PRECISE_NECK,
			BODY_ZONE_L_ARM,
			BODY_ZONE_R_ARM,
			BODY_ZONE_PRECISE_L_HAND,
			BODY_ZONE_PRECISE_R_HAND,
		)
		if(user.zone_selected in zones)
			check_pulse(user)
			return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN
		return ..()

	if(!mind)
		return

	. = SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

	if(length(user.return_apprentices()) >= user.return_max_apprentices())
		to_chat(user, span_notice("I have too many apprentices."))
		return

	if(is_apprentice())
		to_chat(user, span_notice("[p_they(TRUE)] are under the tutelage of someone else."))
		return

	var/datum/job/my_job = mind?.assigned_role
	if(istype(my_job))
		if(!my_job.can_be_apprentice)
			to_chat(user, span_notice("[p_they(TRUE)] cannot be tutored."))
			return

		if(my_job.parent_job && !my_job.parent_job.can_be_apprentice)
			to_chat(user, span_notice("[p_they(TRUE)] cannot be tutored."))
			return

	var/choice = tgui_alert(user, "Offer [src] apprenticeship?", "NOC'S WISDOM", DEFAULT_INPUT_CONFIRMATIONS, timeout = 10 SECONDS)
	if(choice != CHOICE_CONFIRM)
		return

	if(QDELETED(user) || QDELETED(src) || !Adjacent(user))
		return

	to_chat(user, span_notice("I offer apprenticeship to [src]."))
	user.make_apprentice(src)

/atom/proc/onkick(mob/user)
	return

/obj/item/onkick(mob/user)
	if(!ontable())
		if(w_class < WEIGHT_CLASS_HUGE)
			throw_at(get_ranged_target_turf(src, get_dir(user,src), 2), 2, 2, user, FALSE)

/mob/living/proc/bite(atom/A)
	if(SEND_SIGNAL(src, COMSIG_LIVING_PREBITE_SELF, A) & COMPONENT_CANCEL_ATTACK_CHAIN)
		return TRUE
	var/finished_attack_chain = !A.onbite(src)
	SEND_SIGNAL(src, COMSIG_LIVING_POSTBITE_SELF, A, finished_attack_chain)
	return finished_attack_chain

/// Returns true to cancel further attacks doesn't call
/atom/proc/onbite(mob/living/user)
	. = FALSE
	var/sig_return = SEND_SIGNAL(src, COMSIG_ATOM_BITTEN, user)
	if(sig_return || !istype(user))
		return TRUE

/mob/living/onbite(mob/living/user)
	. = ..()
	if(.)
		return
	if(HAS_TRAIT(user, TRAIT_PACIFISM))
		to_chat(user, span_warning("I don't want to harm [src]!"))
		return TRUE
	var/datum/intent/bite/bitten = new()
	if(checkdefense(bitten, user))
		return TRUE

/mob/living/carbon/onbite(mob/living/user)
	. = ..()
	if(.)
		return
	if(user.pulling != src)
		if(!lying_attack_check(user))
			return TRUE

	var/def_zone = check_zone(user.zone_selected)
	var/obj/item/bodypart/affecting = get_bodypart(def_zone)
	if(!affecting)
		to_chat(user, span_warning("Nothing to bite."))
		return TRUE

	user.do_attack_animation(src, ATTACK_EFFECT_BITE, used_item = FALSE, atom_bounce = TRUE)
	next_attack_msg.Cut()

	var/dmg = GET_MOB_ATTRIBUTE_VALUE(user, STAT_STRENGTH)*0.5
	dmg *= HAS_TRAIT(user, TRAIT_STRONGBITE) ? 2 : \
		affecting.has_wound(/datum/wound/bite) ? 1 : 0
	if(dmg)
		dmg = apply_damage(dmg, BRUTE, def_zone, run_armor_check(user.zone_selected, "stab", blade_dulling=BCLASS_BITE), user)
		if(dmg)
			affecting.bodypart_attacked_by(BCLASS_BITE, dmg, user, user.zone_selected, crit_message = TRUE, incoming_germ = 50)
			playsound(src, /datum/sound_effect/smallslash, 100, TRUE, -1)
			if(HAS_TRAIT(user, TRAIT_POISONBITE) && src.reagents)
				var/poison = GET_MOB_ATTRIBUTE_VALUE(user, STAT_CONSTITUTION)/2
				src.reagents.add_reagent(/datum/reagent/toxin/venom, poison/2)
				src.reagents.add_reagent(/datum/reagent/medicine/soporpot, poison)
				to_chat(user, span_warning("Your fangs inject venom into [src]!"))
		else
			next_attack_msg += span_warning("Armor stops the damage.")

	visible_message(span_danger("[user] bites [src]'s [parse_zone(user.zone_selected)]![next_attack_msg.Join()]"), \
					span_userdanger("[user] bites my [parse_zone(user.zone_selected)]![next_attack_msg.Join()]"))
	next_attack_msg.Cut()

	var/obj/item/grabbing/bite/B = new()
	if(user.equip_to_slot_or_del(B, ITEM_SLOT_MOUTH))
		var/used_limb = src.find_used_grab_limb(user, accurate = TRUE)
		B.name = "[src]'s [parse_zone(used_limb)]"
		var/obj/item/bodypart/BP = get_bodypart(check_zone(used_limb))
		LAZYADD(BP.grabbedby, B)
		B.grabbed = src
		B.grabbee = user // don't use set_grabber() since bites aren't actually pulls
		B.limb_grabbed = BP
		B.sublimb_grabbed = used_limb
		SEND_SIGNAL(BP, COMSIG_ATOM_ATTACK_HAND, user) // black briar uses this for triggering infection on grabbers

		lastattacker = user.real_name
		lastattackerckey = user.ckey
		if(mind)
			mind.attackedme[user.real_name] = world.time
		log_combat(user, src, "bit")
	return !dmg

/mob/living/carbon/human/onbite(mob/living/user)
	. = ..()
	if(.)
		return
	var/obj/item/bodypart/affecting = get_bodypart(check_zone(user.zone_selected))
	if(!affecting)
		return TRUE // how tf did we lose it between the carbon proc and this one
	var/datum/wound/bite/open_wound = affecting.has_wound(/datum/wound/bite)
	if(!open_wound)
		return TRUE
	if(user.mind && mind)
		if(is_species(user, /datum/species/werewolf))
			var/mob/living/carbon/human/H = user
			if(HAS_TRAIT(src, TRAIT_SILVER_BLESSED))
				to_chat(user, span_warning("BLEH! [src] tastes of SILVER! My gift cannot take hold."))
			else
				affecting.last_injury.werewolf_infect_attempt()
				if(prob(30))
					H.werewolf_feed(src)
		if(IS_DEADITE(user) && !IS_DEADITE(src))
			INVOKE_ASYNC(src, TYPE_PROC_REF(/mob/living/carbon/human, zombie_infect_attempt))


/mob/living/MiddleClickOn(atom/A, list/modifiers)
	. = ..()

	var/obj/item/held_item = get_active_held_item()
	if(istype(held_item, /obj/item/instrument))
		var/mob/living/carbon/human/human = src
		if(istype(human) && isliving(A))
			human.toggleaudience(A)

	if(!mmb_intent)
		if(!A.Adjacent(src))
			return
		A.MiddleClick(src, modifiers)
		return

	SEND_SIGNAL(src, COMSIG_MOB_PRE_SPECIAL_MIDDLE, A)

	switch(mmb_intent.type)
		if(INTENT_KICK)
			if(src.usable_legs < 2)
				return
			if(!A.Adjacent(src))
				return
			if(A == src)
				var/list/mobs_here = list()
				for(var/mob/M in get_turf(src))
					if(M.invisibility || M == src)
						continue
					mobs_here += M
				if(mobs_here.len)
					A = pick(mobs_here)
				if(A == src) //auto aim couldn't select another target
					return
			if(IsOffBalanced())
				to_chat(src, span_warning("I haven't regained my balance yet."))
				return
			changeNext_move(mmb_intent.clickcd)
			face_atom(A)

			if(ismob(A))
				var/mob/living/M = A
				if(src.used_intent)

					do_attack_animation(M, visual_effect_icon = ATTACK_EFFECT_KICK, used_item = FALSE, atom_bounce = TRUE)
					playsound(src, /datum/sound_effect/punchwoosh, 100, FALSE, -1)

					sleep(src.used_intent.swingdelay)
					if(QDELETED(src) || QDELETED(M))
						return
					if(!M.Adjacent(src))
						return
					if(src.incapacitated(IGNORE_GRAB))
						return
					if(M.checkmiss(src))
						return
					if(M.checkdefense(src.used_intent, src))
						return
				if(M.checkmiss(src))
					return
				if(!M.checkdefense(mmb_intent, src))
					if(ishuman(M))
						var/mob/living/carbon/human/H = M
						H.dna.species.kicked(src, H)
					else
						M.onkick(src)
						OffBalance(15) // Off balance for human enemies moved to dna.species.onkick
			else
				A.onkick(src)
				OffBalance(10)
		if(INTENT_JUMP)
			jump_action(A)
		if(INTENT_BITE)
			if(!A.Adjacent(src))
				return
			if(A == src)
				return
			if(src.incapacitated(IGNORE_GRAB))
				return
			if(stat != CONSCIOUS)
				return
			if(is_mouth_covered())
				to_chat(src, span_warning("My mouth is blocked."))
				return
			if(HAS_TRAIT(src, TRAIT_NO_BITE))
				to_chat(src, span_warning("I can't bite."))
				return
			if(iscarbon(src))
				var/mob/living/carbon/C = src
				if(C.mouth)
					to_chat(src, span_warning("My mouth has something in it."))
					return
			changeNext_move(mmb_intent.clickcd)
			face_atom(A)
			bite(A)
		if(INTENT_STEAL)
			steal_action(A)

//Return TRUE to cancel other attack hand effects that respect it.
/atom/proc/attack_hand(mob/user, list/modifiers)
	. = FALSE
	if(!(interaction_flags_atom & INTERACT_ATOM_NO_FINGERPRINT_ATTACK_HAND))
		add_fingerprint(user)
	if(SEND_SIGNAL(src, COMSIG_ATOM_ATTACK_HAND, user, modifiers) & COMPONENT_CANCEL_ATTACK_CHAIN)
		. |= TRUE
	if(interaction_flags_atom & INTERACT_ATOM_ATTACK_HAND)
		. |= _try_interact(user)

/// When the user uses their hand on an item while holding right-click
/// Returns a SECONDARY_ATTACK_* value.
/atom/proc/attack_hand_secondary(mob/user, list/modifiers)
	if(SEND_SIGNAL(src, COMSIG_ATOM_ATTACK_HAND_SECONDARY, user, modifiers) & COMPONENT_CANCEL_ATTACK_CHAIN)
		return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

	if(user.cmode && user.rmb_intent?.special_attack(user, src))
		user.changeNext_move(CLICK_CD_MELEE)
		return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

	return SECONDARY_ATTACK_CALL_NORMAL

//Return a non FALSE value to cancel whatever called this from propagating, if it respects it.
/atom/proc/_try_interact(mob/user)
	if(IsAdminGhost(user))		//admin abuse
		return interact(user)
	if(can_interact(user))
		return interact(user)
	return FALSE

/atom/proc/can_interact(mob/user)
	if(!user.can_interact_with(src))
		return FALSE
	if((interaction_flags_atom & INTERACT_ATOM_REQUIRES_DEXTERITY) && !user.IsAdvancedToolUser())
		to_chat(user, span_warning("I don't have the dexterity to do this!"))
		return FALSE
	if(!(interaction_flags_atom & INTERACT_ATOM_IGNORE_INCAPACITATED))
		var/ignore_flags = NONE
		if(interaction_flags_atom & INTERACT_ATOM_IGNORE_RESTRAINED)
			ignore_flags |= IGNORE_RESTRAINTS
		if(!(interaction_flags_atom & INTERACT_ATOM_CHECK_GRAB))
			ignore_flags |= IGNORE_GRAB

		if(user.incapacitated(ignore_flags))
			return FALSE
	return TRUE

/atom/ui_status(mob/user)
	. = ..()
	if(!can_interact(user))
		. = min(., UI_UPDATE)

/atom/movable/can_interact(mob/user)
	. = ..()
	if(!.)
		return
	if(!anchored && (interaction_flags_atom & INTERACT_ATOM_REQUIRES_ANCHORED))
		return FALSE

/atom/proc/interact(mob/user)
	if(interaction_flags_atom & INTERACT_ATOM_NO_FINGERPRINT_INTERACT)
		add_hiddenprint(user)
	else
		add_fingerprint(user)
	if(interaction_flags_atom & INTERACT_ATOM_UI_INTERACT)
		return ui_interact(user)
	return FALSE

/mob/living/carbon/human/ranged_attack(atom/A, list/modifiers)
	. = ..()
	if(gloves)
		var/obj/item/clothing/gloves/G = gloves
		if(istype(G) && G.Touch(A,0)) // for magic gloves
			return
	if(!used_intent.noaa && ismob(A))
		do_attack_animation(A, visual_effect_icon = used_intent.animname, used_item = FALSE, used_intent = used_intent)
		changeNext_move(used_intent.clickcd)
		playsound(src, used_intent.miss_sound, 100, FALSE)
		if(used_intent.miss_text)
			visible_message(span_warning("[src] [used_intent.miss_text]!"), \
							span_warning("I [used_intent.miss_text]!"))
		aftermiss()

/mob/living/proc/steal_action(atom/A)
	if(!A.Adjacent(src))
		return
	if(A == src)
		return
	if(!ishuman(A))
		return
	var/mob/living/carbon/human/victim = A
	var/mob/living/carbon/human/thief = src
	if(thief.get_active_held_item())
		to_chat(thief, span_warning("I can't pickpocket while my hand is full!"))
		return

	var/list/stealablezones = list(BODY_ZONE_CHEST, BODY_ZONE_L_ARM, BODY_ZONE_R_ARM, BODY_ZONE_PRECISE_NECK, BODY_ZONE_PRECISE_GROIN, BODY_ZONE_L_LEG, BODY_ZONE_R_LEG, BODY_ZONE_PRECISE_R_HAND, BODY_ZONE_PRECISE_L_HAND)
	if(!(zone_selected in stealablezones))
		to_chat(thief, span_warning("What am I going to steal from there?"))
		return

	var/thief_skill_base = GET_MOB_SKILL_VALUE_OLD(thief, /datum/attribute/skill/misc/stealing)
	var/thief_skill_modified = thief_skill_base + (has_world_trait(/datum/world_trait/matthios_fingers) ? (is_ascendant(MATTHIOS) ? 2 : 1) : 0)
	if(thief_skill_modified <= 0)
		thief_skill_modified = 1
	if(thief.rogue_sneaking)
		thief_skill_modified += 1

	if(HAS_TRAIT(victim, TRAIT_THIEFSENSE) && !victim.stat)
		to_chat(thief, span_warning("[victim] is too aware of their belongings, I can't steal from them while they're awake!"))
		return handle_steal_end(victim, 0, thief_skill_base, thief_skill_modified, TRUE)

	var/stealroll = roll("[floor(thief_skill_modified)]d6")
	var/target_perception = GET_MOB_ATTRIBUTE_VALUE(victim, STAT_PERCEPTION)
	var/exp_to_gain = GET_MOB_ATTRIBUTE_VALUE(thief, STAT_INTELLIGENCE) * 1.5

	if(client?.prefs.read_preference(/datum/preference/toggle/showrolls))
		to_chat(thief, span_info("Your stealing skill roll of [thief_skill_modified]d6 is [stealroll]..."))

	if(stealroll < target_perception)
		exp_to_gain /= 2
		to_chat(thief, span_danger("I failed to pick the pocket!")) //Critical fail, target knows you tried.
		return handle_steal_end(victim, exp_to_gain, thief_skill_base, thief_skill_modified, TRUE)

	//2.5 seconds for those without skill
	//better skill shortens time, up to one second with legendary
	if(!do_after(thief, (2.5 - (thief_skill_base * 0.25)) SECONDS, victim, progress = FALSE))
		exp_to_gain /= 2
		to_chat(thief, span_warning("I fumbled it!"))
		return handle_steal_end(victim, exp_to_gain, thief_skill_base, thief_skill_modified)

	var/list/stealpos = list()
	switch(thief.zone_selected)
		if(BODY_ZONE_CHEST)
			if (victim.get_item_by_slot(ITEM_SLOT_BACK_L))
				stealpos.Add(victim.get_item_by_slot(ITEM_SLOT_BACK_L))
			if (victim.get_item_by_slot(ITEM_SLOT_BACK_R))
				stealpos.Add(victim.get_item_by_slot(ITEM_SLOT_BACK_R))
		if(BODY_ZONE_L_ARM)
			if (victim.get_item_by_slot(ITEM_SLOT_BACK_L))
				stealpos.Add(victim.get_item_by_slot(ITEM_SLOT_BACK_L))
		if(BODY_ZONE_R_ARM)
			if (victim.get_item_by_slot(ITEM_SLOT_BACK_R))
				stealpos.Add(victim.get_item_by_slot(ITEM_SLOT_BACK_R))
		if(BODY_ZONE_PRECISE_NECK)
			if (victim.get_item_by_slot(ITEM_SLOT_NECK))
				stealpos.Add(victim.get_item_by_slot(ITEM_SLOT_NECK))
		if(BODY_ZONE_PRECISE_GROIN)
			if (victim.get_item_by_slot(ITEM_SLOT_BELT_R))
				stealpos.Add(victim.get_item_by_slot(ITEM_SLOT_BELT_R))
			if (victim.get_item_by_slot(ITEM_SLOT_BELT_L))
				stealpos.Add(victim.get_item_by_slot(ITEM_SLOT_BELT_L))
		if(BODY_ZONE_L_LEG)
			if (victim.get_item_by_slot(ITEM_SLOT_BELT_L))
				stealpos.Add(victim.get_item_by_slot(ITEM_SLOT_BELT_L))
		if(BODY_ZONE_R_LEG)
			if (victim.get_item_by_slot(ITEM_SLOT_BELT_R))
				stealpos.Add(victim.get_item_by_slot(ITEM_SLOT_BELT_R))
		if(BODY_ZONE_PRECISE_R_HAND, BODY_ZONE_PRECISE_L_HAND)
			if (victim.get_item_by_slot(ITEM_SLOT_RING))
				stealpos.Add(victim.get_item_by_slot(ITEM_SLOT_RING))

	if(!length(stealpos))
		exp_to_gain /= 2
		to_chat(thief, span_warning("I didn't find anything there. Perhaps I should look elsewhere."))
		return handle_steal_end(victim, exp_to_gain, thief_skill_base, thief_skill_modified)

	var/obj/item/picked = pick(stealpos)
	var/final_difficulty = picked.pickpocket_difficulty
	if(thief.zone_selected == BODY_ZONE_PRECISE_NECK)
		final_difficulty = min(final_difficulty + 1, SKILL_RANK_LEGENDARY)

	if(HAS_TRAIT(picked, TRAIT_CANT_BE_STOLEN))
		exp_to_gain /= 2
		to_chat(thief, span_danger("[picked] is strapped on tight, I can't steal it!"))
		return handle_steal_end(victim, exp_to_gain, thief_skill_base, thief_skill_modified)
	if(picked.has_enchantment(/datum/enchantment/anti_theft))
		exp_to_gain /= 2
		to_chat(thief, span_danger("[picked] is enchanted to prevent theft, I can't steal it!"))
		return handle_steal_end(victim, exp_to_gain, thief_skill_base, thief_skill_modified)
	if(thief_skill_base < final_difficulty)
		to_chat(thief, span_danger("I am not skilled enough to steal something like [picked]!"))
		return handle_steal_end(victim, exp_to_gain, thief_skill_base, thief_skill_modified)

	// Success!
	return handle_steal_end(victim, exp_to_gain, thief_skill_base, thief_skill_modified, stolen_item = picked)

/mob/living/proc/handle_steal_end(mob/living/carbon/human/victim, exp_to_gain, thief_skill, thief_mod_skill, force_notice = FALSE, obj/item/stolen_item)
	var/final_exp_to_gain = exp_to_gain
	var/thief_vs_perception = thief_mod_skill * 2
	var/victim_skill = GET_MOB_SKILL_VALUE_OLD(victim, /datum/attribute/skill/misc/stealing)
	var/victim_perception = GET_MOB_ATTRIBUTE_VALUE(victim, STAT_PERCEPTION)

	if(stolen_item)
		victim.dropItemToGround(stolen_item)
		put_in_active_hand(stolen_item)
		to_chat(src, span_green("I stole [stolen_item]!"))
		log_combat(src, victim, "stole [stolen_item] from ")
		final_exp_to_gain += get_learning_boon(/datum/attribute/skill/misc/stealing) * 5
		if(victim.client && victim.stat != DEAD)
			SEND_SIGNAL(src, COMSIG_ITEM_STOLEN, victim)
			record_featured_stat(FEATURED_STATS_THIEVES, src)
			record_featured_stat(FEATURED_STATS_CRIMINALS, src)
			record_round_statistic(STATS_ITEMS_PICKPOCKETED)
			SEND_SIGNAL(src, COMSIG_PICKPOCKET_SUCCESS)
		if(has_quirk(/datum/quirk/vice/addiction/kleptomaniac))
			sate_addiction(/datum/quirk/vice/addiction/kleptomaniac)
	else
		log_combat(src, victim, "tried to steal from ")

	if(force_notice || (thief_skill <= victim_skill) || (thief_vs_perception <= victim_perception))
		to_chat(victim, span_danger("Someone tried pickpocketing me!"))
		if(thief_skill >= 3)
			to_chat(src, span_danger("[victim] probably realized I tried pickpocketing them!"))

	adjust_experience(/datum/attribute/skill/misc/stealing, final_exp_to_gain, FALSE)
	changeNext_move(mmb_intent.clickcd)
	return TRUE

/mob/living/proc/jump_action(atom/A)
	if(HAS_TRAIT(src, TRAIT_IMMERSED) && !HAS_TRAIT(src, TRAIT_SWIMMER))
		to_chat(src, span_warning("I can't jump while floating."))
		return

	if(A == src || A == loc)
		return

	if(usable_legs < 2)
		return

	if(pulledby && pulledby != src)
		to_chat(src, span_warning("I'm being grabbed."))
		resist_grab()
		return

	if(IsOffBalanced())
		to_chat(src, span_warning("I haven't regained my balance yet."))
		return

	if(lying_angle)
		to_chat(src, span_warning("I should stand up first."))
		return

	if(!isatom(A))
		return

	if(A.z != z)
		if(!HAS_TRAIT(src, TRAIT_ZJUMP))
			to_chat(src, span_warning("That's too high for me..."))
			return

	if(has_status_effect(/datum/status_effect/debuff/exposed))
		to_chat(src, span_warning("I'm exposed and lost my footing! I can't jump!"))
		return FALSE

	changeNext_move(mmb_intent?.clickcd ? mmb_intent.clickcd : CLICK_CD_MELEE)

	face_atom(A)

	var/jadded
	var/jrange
	var/jextra = FALSE

	if(m_intent == MOVE_INTENT_RUN)
		emote("leap", forced = TRUE)
		OffBalance(2 SECONDS)
		jadded = 45
		jrange = 3
		jextra = TRUE
	else
		emote("jump", forced = TRUE)
		OffBalance(1 SECONDS)
		jadded = 25
		jrange = 2

	if(ishuman(src))
		var/mob/living/carbon/human/H = src
		jadded += H.getShockStage() / 50
		if(H.encumbrance >= ENCUMBRANCE_HEAVY)
			jadded += 50
			jrange = 1

	jump_action_resolve(A, jadded, jrange, jextra)
	return TRUE

#define FLIP_DIRECTION_CLOCKWISE 1
#define FLIP_DIRECTION_ANTICLOCKWISE 0

// https://www.youtube.com/watch?v=WQuL95_ckDo
/mob/living/proc/check_flippability()
	. = FALSE
	if(HAS_TRAIT(src, TRAIT_FLIP_JUMP) || GET_MOB_SKILL_VALUE_OLD(src, /datum/attribute/skill/misc/athletics) > 5)
		if(sprinted_tiles >= 2)
			. = TRUE

/mob/living/carbon/check_flippability()
	. = ..()
	if(encumbrance > ENCUMBRANCE_LIGHT) // being encumbered... encumbers your ability to flip.
		return FALSE

/**
 * Jump resolve
 * Args
 * * target - target atom we are jumping towards
 * * stamina_cost - amount of stamina we need / we take when we jump
 * * range - amount of tiles to throw
 * * extra_tile - when the jump has ended, throw another tile
 */
/mob/living/proc/jump_action_resolve(atom/target, stamina_cost, range, extra_tile)
	target = get_turf(target)
	var/do_a_flip = FALSE
	var/flip_direction = FLIP_DIRECTION_CLOCKWISE
	var/prev_pixel_z = pixel_z
	var/prev_transform = transform

	if(check_flippability())
		do_a_flip = TRUE
		pass_flags |= PASSMOB
		if((dir & SOUTH) || (dir & WEST))
			flip_direction = FLIP_DIRECTION_ANTICLOCKWISE

	if(!adjust_stamina(min(stamina_cost, 100)))
		animate(src, pixel_z = pixel_z + 6, time = 0.1 SECONDS, flags = ANIMATION_PARALLEL)
		animate(pixel_z = prev_pixel_z, transform = turn(transform, pick(-12, 0, 12)), time = 0.2 SECONDS)
		animate(transform = prev_transform, time = 0)
		throw_at(target, 1, 1, spin = FALSE)
		return

	if(do_a_flip)
		var/flip_angle = flip_direction ? 120 : -120
		animate(src, pixel_z = pixel_z + 6, transform = turn(transform, flip_angle), time = 0.1 SECONDS, flags = ANIMATION_PARALLEL)
		animate(transform = turn(transform, flip_angle), time = 0.1 SECONDS)
		animate(pixel_z = prev_pixel_z, transform = turn(transform, flip_angle), time = 0.1 SECONDS)
		animate(transform = prev_transform, time = 0)
	else
		animate(src, pixel_z = pixel_z + 6, time = 0.1 SECONDS, flags = ANIMATION_PARALLEL)
		animate(pixel_z = prev_pixel_z, transform = turn(transform, pick(-12, 0, 12)), time = 0.2 SECONDS)
		animate(transform = prev_transform, time = 0)

	throw_at(target, range, 1, spin = FALSE, callback = CALLBACK(src, PROC_REF(jump_ended), extra_tile))

/mob/living/proc/jump_ended(extra_tile)
	if(QDELETED(src))
		return

	if(isopenturf(loc))
		var/turf/open/open_turf = loc
		var/list/landsound = list()
		var/sigreturn = SEND_SIGNAL(open_turf, COMSIG_TURF_GET_LAND_SOUND, landsound)
		if(!(sigreturn & LAND_SOUND_RETURNED))
			landsound += open_turf.landsound
		if(landsound.len >= 1)
			playsound(open_turf, landsound[1], 100, FALSE)

	if(extra_tile)
		addtimer(CALLBACK(src, TYPE_PROC_REF(/atom/movable, throw_at), get_step(src, dir), 1, 1, null, FALSE), 0.1 SECONDS)

	pass_flags &= ~PASSMOB

#undef FLIP_DIRECTION_CLOCKWISE
#undef FLIP_DIRECTION_ANTICLOCKWISE

/*
	Animals & All Unspecified
*/
/mob/living/UnarmedAttack(atom/A, proximity_flag, list/modifiers, atom/source)
	if(!isliving(A))
		if(used_intent.type == INTENT_GRAB)
			var/obj/structure/AM = A
			if(istype(AM) && !AM.anchored)
				start_pulling(A) //add params to grab bodyparts based on loc
				return
		if(used_intent.type == INTENT_DISARM)
			var/obj/structure/AM = A
			if(istype(AM) && !AM.anchored)
				var/jadded = max(100-(GET_MOB_ATTRIBUTE_VALUE(src, STAT_STRENGTH)*10),5)
				if(adjust_stamina(jadded))
					visible_message(span_info("[src] pushes [AM]."))
					PushAM(AM, MOVE_FORCE_STRONG)
				else
					visible_message(span_warning("[src] pushes [AM]."))
				return

	A.attack_animal(src)

/atom/proc/attack_animal(mob/user)
	SEND_SIGNAL(src, COMSIG_ATOM_ATTACK_ANIMAL, user)

/atom/proc/attack_paw(mob/user)
	if(SEND_SIGNAL(src, COMSIG_ATOM_ATTACK_PAW, user) & COMPONENT_CANCEL_ATTACK_CHAIN)
		return TRUE
	return FALSE

/*
	Brain
*/

/mob/living/brain/UnarmedAttack(atom/A, proximity_flag, list/modifiers, atom/source)//Stops runtimes due to attack_animal being the default
	return

/*
	Simple animals
*/

/mob/living/simple_animal/UnarmedAttack(atom/A, proximity, list/modifiers, atom/source)
	if(!dextrous)
		return ..()
	if(!ismob(A))
		A.attack_hand(src, modifiers)
		update_inv_hands()

/*
	Hostile animals
*/

/mob/living/simple_animal/hostile/UnarmedAttack(atom/A, proximity_flag, list/modifiers, atom/source)
	target = A
	if(dextrous && !ismob(A))
		..()
	else
		AttackingTarget(A)

/*
	New Players:
	Have no reason to click on anything at all.
*/
/mob/dead/new_player/ClickOn(atom/clicked_atom, params)
	return
