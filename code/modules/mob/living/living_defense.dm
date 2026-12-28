///so for things that care about EP you pass in a list to give its output as so you can apply both instances of damage. See spec_attacked_by() for an example
/mob/living/proc/run_armor_check(def_zone = null, attack_flag = "blunt", absorb_text = null, soften_text = null, armor_penetration, penetrated_text, damage, blade_dulling, list/split_output)
	var/result = getarmor(def_zone, attack_flag, damage, armor_penetration, blade_dulling)
	var/armor
	var/blunt_dmg
	var/typed_dmg

	if(islist(result))
		armor = result[ARMOR_BLOCK]
		blunt_dmg = result[ARMOR_BLUNT_DMG]
		typed_dmg = result[ARMOR_TYPE_DMG]
	else
		armor = result
		var/effective = max(0, armor - armor_penetration)
		typed_dmg = max(0, damage - effective)
		blunt_dmg = 0

	if(!isnull(split_output))
		split_output[DAMAGE_BLUNT] = blunt_dmg
		split_output[DAMAGE_TYPED] = typed_dmg

	var/total_through = blunt_dmg + typed_dmg
	var/armor_check = max(0, armor - damage)

	if(armor > 0)
		if(total_through <= 0 && armor_penetration)
			to_chat(src, "<span class='danger'>[penetrated_text || "My armor was penetrated!"]</span>")
		else if(armor_check > 0 || (blunt_dmg > 0 && typed_dmg == 0))
			if(armor_penetration)
				to_chat(src, "<span class='warning'>[soften_text || "My armor softens the blow!"]</span>")
			else
				to_chat(src, "<span class='notice'>[absorb_text || "My armor absorbs the blow!"]</span>")

	return armor

//simulate will cause no damage and play no sound
/mob/living/proc/getarmor(def_zone, type, damage, armor_penetration, blade_dulling, simulate=FALSE)
	return 0

//this returns the mob's protection against eye damage (number between -1 and 2) from bright lights
/mob/living/proc/get_eye_protection()
	return 0

///A easy to use proc to apply both organ damage and temporary deafness at once, so you don't have to get the ears everytime.
/mob/living/proc/sound_damage(damage, deafen)
	return

//this returns the mob's protection against ear damage (0:no protection; 1: some ear protection; 2: has no ears)
/mob/living/proc/get_ear_protection(ignore_deafness = FALSE)
	if(!ignore_deafness && HAS_TRAIT(src, TRAIT_DEAF))
		return INFINITY //For all my homies that can not hear in the world
	var/list/sig_protection = list(0)
	SEND_SIGNAL(src, COMSIG_LIVING_GET_EAR_PROTECTION, sig_protection)
	var/protection = sig_protection[EAR_PROTECTION_ARG]
	return protection

/**
 * Checks if our mob has their mouth covered.
 *
 * Note that we only care about [ITEM_SLOT_HEAD] and [ITEM_SLOT_MASK].
 *  (so if you check all slots, it'll return head, then mask)
 *That is also the priority order
 * Arguments
 * * check_flags: What item slots should we check?
 *
 * Retuns a truthy value (a ref to what is covering mouth), or a falsy value (null)
 */
/mob/living/proc/is_mouth_covered(check_flags)
	return FALSE

/mob/living/proc/is_eyes_covered(check_flags)
	return FALSE

/mob/living/proc/is_pepper_proof(check_head = TRUE, check_mask = TRUE)
	return FALSE

/mob/living/proc/on_hit(obj/projectile/P)
	return BULLET_ACT_HIT

/mob/living/bullet_act(obj/projectile/P, def_zone = BODY_ZONE_CHEST)
	if(!prob(P.accuracy + P.bonus_accuracy)) //if your accuracy check fails, you wont hit your intended target
		def_zone = ran_zone(BODY_ZONE_CHEST, 65)//Hits a random part of the body, geared towards the chest

	// A thrown blade must get through edge protection. Blunt damage alone cannot embed it.
	var/list/split = P.uses_visible_embedding() ? list() : null
	var/armor = run_armor_check(def_zone, P.flag, "", "", P.armor_penetration, damage = P.damage, split_output = split)
	if(split)
		P.def_zone = def_zone
		armor = max(0, P.damage - split[DAMAGE_TYPED] - split[DAMAGE_BLUNT])
		if(split[DAMAGE_TYPED] <= 0)
			P.embedchance = 0
			P.woundclass = BCLASS_BLUNT

	next_attack_msg.Cut()

	var/on_hit_state = P.on_hit(src, armor)
	var/nodmg = FALSE
	if(!P.nodamage && on_hit_state != BULLET_ACT_BLOCK)
		if(!apply_damage(P.damage, P.damage_type, def_zone, armor))
			nodmg = TRUE
			next_attack_msg += " <span class='warning'>Armor stops the damage.</span>"
		apply_effects(P.stun, 0, 0, 0,0, 0, 0, 0, armor, P.jitter, P.paralyze, 0)
		if(!nodmg)
			if(P.dismemberment)
				check_projectile_dismemberment(P, def_zone,armor)
			if(P.woundclass)
				check_projectile_wounding(P, def_zone)
			if(P.embedchance && !check_projectile_embed(P, def_zone))
				P.handle_drop()
		else
			P.handle_drop()

	var/organ_hit_text = ""
	var/limb_hit = check_limb_hit(def_zone)//to get the correct message info.
	if(limb_hit)
		organ_hit_text = " in \the [parse_zone(limb_hit)]"
	if(P.hitsound && !nodmg)
		var/volume = P.vol_by_damage()
		playsound(src, pick(P.hitsound), volume, TRUE, -1)
	visible_message("<span class='danger'>[src] is hit by \a [P][organ_hit_text]![next_attack_msg.Join()]</span>", \
			"<span class='danger'>I'm hit by \a [P][organ_hit_text]![next_attack_msg.Join()]</span>", null, COMBAT_MESSAGE_RANGE)
	next_attack_msg.Cut()


	return on_hit_state ? BULLET_ACT_HIT : BULLET_ACT_BLOCK

/mob/living/proc/check_projectile_dismemberment(obj/projectile/P, def_zone)
	return 0

/mob/living/proc/check_projectile_wounding(obj/projectile/P, def_zone)
	return simple_woundcritroll(P.woundclass, P.damage, null, def_zone, crit_message = TRUE)

/mob/living/proc/check_projectile_embed(obj/projectile/P, def_zone)
	if(!prob(P.embedchance) || !P.dropped)
		return FALSE
	simple_add_embedded_object(P.dropped, crit_message = TRUE)
	return TRUE

/obj/item/proc/get_volume_by_throwforce_and_or_w_class()
	if(throwforce && w_class)
		return CLAMP((throwforce + w_class) * 5, 30, 100)// Add the item's throwforce to its weight class and multiply by 5, then clamp the value between 30 and 100
	else if(w_class)
		return CLAMP(w_class * 8, 20, 100) // Multiply the item's weight class by 8, then clamp the value between 20 and 100
	else
		return 0

/mob/living/hitby(atom/movable/AM, skipcatch, hitpush = TRUE, blocked = FALSE, datum/thrownthing/throwingdatum, damage_type = "blunt")
	if(istype(AM, /obj/item))
		var/obj/item/I = AM
		var/zone = ran_zone(BODY_ZONE_CHEST, 65)//Hits a random part of the body, geared towards the chest
		SEND_SIGNAL(I, COMSIG_MOVABLE_IMPACT_ZONE, src, zone)
		if(!blocked)
			var/armor = run_armor_check(zone, damage_type, "", "",I.armor_penetration, damage = I.throwforce)
			next_attack_msg.Cut()
			var/nodmg = FALSE
			var/damagetype = damage_type
			switch(damage_type)
				if("blunt", "slash", "stab", "piercing")
					damagetype = BRUTE
				if("fire", "acid")
					damagetype = BURN
			var/real_damage = apply_damage(I.throwforce, damagetype, zone, armor)
			if(!real_damage)
				nodmg = TRUE
				next_attack_msg += span_warning(" Armor stops the damage.")
			var/mob/thrown_by = I.thrownby?.resolve()
			if(!nodmg)
				if(iscarbon(src))
					var/obj/item/bodypart/affecting = get_bodypart(zone)
					if(affecting)
						var/throwee = null
						if(throwingdatum)
							throwee = isliving(throwingdatum.thrower) ? throwingdatum.thrower : null
						affecting.bodypart_attacked_by(I.thrown_bclass, real_damage, throwee, affecting.body_zone, crit_message = TRUE, incoming_germ = I.germ_level, pre_applied = TRUE)
					I.do_special_attack_effect(I.thrownby, affecting, null, src, zone, thrown = TRUE)
				else
					simple_woundcritroll(I.thrown_bclass, I.throwforce, null, zone, crit_message = TRUE)
					if(((throwingdatum ? throwingdatum.speed : I.throw_speed) >= EMBED_THROWSPEED_THRESHOLD) || I.embedding.embedded_ignore_throwspeed_threshold)
						if(I.can_embed() && prob(I.embedding.embed_chance) && HAS_TRAIT(src, TRAIT_SIMPLE_WOUNDS) && !HAS_TRAIT(src, TRAIT_PIERCEIMMUNE))
							simple_add_embedded_object(I, silent = FALSE, crit_message = TRUE)
					I.do_special_attack_effect(thrown_by, null, null, src, null, thrown = TRUE)
			visible_message("<span class='danger'>[src] is hit by [I]![next_attack_msg.Join()]</span>", \
							"<span class='danger'>I'm hit by [I]![next_attack_msg.Join()]</span>")
			next_attack_msg.Cut()
			if(thrown_by)
				log_combat(thrown_by, src, "threw and hit", I)
		else
			return 1
	..()

/mob/living/fire_act(added, maxstacks)
	if(added > 20)
		added = 20
	if(maxstacks > 20)
		maxstacks = 20
	if(!maxstacks)
		maxstacks = 1
	if(maxstacks)
		if(fire_stacks >= maxstacks)
			return
	if(added)
		adjust_fire_stacks(added)
	else
		adjust_fire_stacks(1)
	IgniteMob()

/mob/living/proc/grabbedby(mob/living/carbon/user, suppress_message = FALSE, item_override)
	if(!user || !src || anchored || !isturf(user.loc))
		return FALSE

	if(!user.pulling || user.pulling == src)
		user.start_pulling(src, suppress_message = suppress_message, item_override = item_override)
		return

//proc to upgrade a simple pull into a more aggressive grab.
/mob/living/proc/grippedby(mob/living/carbon/user, instant = FALSE)
	user.changeNext_move(CLICK_CD_GRABBING)
	var/skill_diff = 0
	var/combat_modifier = 1
	if(user.mind)
		skill_diff += (GET_MOB_SKILL_VALUE_OLD(user, /datum/attribute/skill/combat/wrestling)) //NPCs don't use this
	if(mind)
		skill_diff -= (GET_MOB_SKILL_VALUE_OLD(src, /datum/attribute/skill/combat/wrestling))

	if(user == src)
		instant = TRUE

	if(HAS_TRAIT(user, TRAIT_NOSTRUGGLE))
		instant = TRUE

	if(surrendering)
		combat_modifier = 2

	if(HAS_TRAIT(src, TRAIT_RESTRAINED))
		combat_modifier += 0.4

	if(body_position == LYING_DOWN && user.body_position != LYING_DOWN)
		combat_modifier += 0.05
	if(user.cmode && !cmode)
		combat_modifier += 0.3
	else if(!user.cmode && cmode)
		combat_modifier -= 0.3

	if(src.dir == turn(get_dir(src,user), 180))
		combat_modifier += 0.1

	for(var/obj/item/grabbing/G in grabbedby)
		if(G.chokehold)
			combat_modifier += 0.15

	var/probby = clamp((((8 + (((GET_MOB_ATTRIBUTE_VALUE(user, STAT_STRENGTH) - GET_MOB_ATTRIBUTE_VALUE(src, STAT_STRENGTH))/4) + skill_diff)) * 5 + rand(-5, 5)) * combat_modifier), 5, 95)

	if(!prob(probby) && !instant && !stat && cmode)
		var/self_message
		if(src.client?.prefs.read_preference(/datum/preference/toggle/showrolls))
			self_message = span_warning("I struggle with [user]! ([probby]%)")
		else
			self_message = span_warning("I struggle with [user]!")
		visible_message(span_warning("[user] struggles with [src]!"), self_message, span_hear("I hear aggressive shuffling!"))
		playsound(src, 'sound/foley/struggle.ogg', 100, FALSE, -1)
		user.Immobilize(0.5 SECONDS)
		user.changeNext_move(CLICK_CD_GRABBING)
		user.adjust_stamina(rand(2,6))
		src.Immobilize(0.25 SECONDS)
		return

	if(!instant)
		var/sound_to_play = 'sound/foley/grab.ogg'
		playsound(src, sound_to_play, 100, FALSE, -1)

	user.setGrabState(GRAB_AGGRESSIVE)
	if(user.active_hand_index == 1)
		var/obj/item/grabbing/grab_to_update = user.r_grab || user.l_grab
		grab_to_update?.grab_state = GRAB_AGGRESSIVE
		grab_to_update?.update_grab_intents()
	if(user.active_hand_index == 2)
		var/obj/item/grabbing/grab_to_update = user.l_grab || user.r_grab
		grab_to_update?.grab_state = GRAB_AGGRESSIVE
		grab_to_update?.update_grab_intents()

	var/add_log = ""
	if(HAS_TRAIT(user, TRAIT_PACIFISM))
		add_log = " (pacifist)"
	send_grabbed_message(user)
	if(user != src)
		if(pulling != user) // If the person we're pulling aggro grabs us don't break the grab
			stop_pulling()
		user.set_pull_offsets(src, user.grab_state)
	log_combat(user, src, "grabbed", addition="aggressive grab[add_log]")
	return 1

/turf/proc/grabbedintents(mob/living/user, atom/grabbed)
	//RTD up and down
	return list(/datum/intent/grab/move)

/obj/proc/grabbedintents(mob/living/user, atom/grabbed)
	return list(/datum/intent/grab/move)

/obj/item/grabbedintents(mob/living/user, atom/grabbed)
	return list(/datum/intent/grab/remove, /datum/intent/grab/twistitem)

/mob/proc/grabbedintents(mob/living/user, atom/grabbed, precise)
	return list(/datum/intent/grab/move)

/mob/living/proc/send_grabbed_message(mob/living/carbon/user)
	if(HAS_TRAIT(user, TRAIT_PACIFISM))
		visible_message(span_danger("[user] firmly grips [src]!"), \
						src != user ? span_danger("[user] firmly grips me!") : "", \
						span_hear("I hear aggressive shuffling!"), null, user)
		to_chat(user, span_danger("I firmly grip [src != user ? "[src]" : "myself"]!"))
	else
		visible_message(span_danger("[user] tightens [user.p_their()] grip on [src]!"), \
						src != user ? span_danger("[user] tightens [user.p_their()] grip on me!") : "", \
						span_hear("I hear aggressive shuffling!"), null, user)
		to_chat(user, span_danger("I tighten my grip on [src != user ? "[src]" : "myself"]!"))

/mob/living/attack_animal(mob/living/simple_animal/M)
	if(M.swinging)
		return
	M.swinging = TRUE
	M.face_atom(src)
	if(M.melee_damage_upper == 0)
		visible_message("<span class='notice'>\The [M] [pick(M.a_intent.attack_verb)] [src].</span>", \
						"<span class='notice'>\The [M] [pick(M.a_intent.attack_verb)] me!</span>", null, COMBAT_MESSAGE_RANGE)
		return FALSE
	if(HAS_TRAIT(M, TRAIT_PACIFISM))
		to_chat(M, "<span class='warning'>I don't want to hurt anyone!</span>")
		return FALSE

	M.do_attack_animation(src, visual_effect_icon = M.a_intent.animname)
	if(M.attack_sound)
		playsound(M, M.attack_sound, 100, FALSE)

	var/cached_intent = M.used_intent

	sleep(M.used_intent?.swingdelay)
	M.swinging = FALSE
	if(M.a_intent != cached_intent)
		return FALSE
	if(QDELETED(src) || QDELETED(M))
		return FALSE
	if(!M.Adjacent(src))
		return FALSE
	if(M.incapacitated(IGNORE_GRAB))
		return FALSE

	if(checkmiss(M))
		return FALSE

	if(checkdefense(M.a_intent, M))
		return FALSE

	if(M.attack_sound)
		playsound(src, M.a_intent.hitsound, 100, FALSE)

	got_attacked_effects(null, M)

	log_combat(M, src, "attacked")
	SEND_SIGNAL(src, COMSIG_ATOM_ATTACK_ANIMAL, M)
	return TRUE


/mob/living/attack_paw(mob/living/carbon/M)
	if(isturf(loc) && istype(loc.loc, /area/start))
//		to_chat(M, "No attacking people at spawn, you jackass.")
		return FALSE

	if (M.used_intent.type == INTENT_HARM)
		if(HAS_TRAIT(M, TRAIT_PACIFISM))
			to_chat(M, "<span class='info'>I don't want to hurt anyone!</span>")
			return FALSE

		if(M.is_muzzled() || M.is_mouth_covered(FALSE, TRUE))
			to_chat(M, "<span class='warning'>I can't bite with my mouth covered!</span>")
			return FALSE
		M.do_attack_animation(src, ATTACK_EFFECT_BITE)
		if (prob(75))
			log_combat(M, src, "attacked")
			visible_message("<span class='danger'>[M.name] bites [src]!</span>", \
							"<span class='danger'>[M.name] bites you!</span>", "<span class='hear'>I hear a chomp!</span>", COMBAT_MESSAGE_RANGE, M)
			to_chat(M, "<span class='danger'>I bite [src]!</span>")

			M.got_attacked_effects(null, src)

			return TRUE
		else
			visible_message("<span class='danger'>[M.name]'s bite misses [src]!</span>", \
							"<span class='danger'>I avoid [M.name]'s bite!</span>", "<span class='hear'>I hear the sound of jaws snapping shut!</span>", COMBAT_MESSAGE_RANGE, M)
			to_chat(M, "<span class='warning'>My bite misses [src]!</span>")
	return FALSE

/mob/living/ex_act(severity, target)
	..()

/mob/living/acid_act(acidpwr, acid_volume)
	take_bodypart_damage(acidpwr * min(1, acid_volume * 0.1))
	return 1

///As the name suggests, this should be called to apply electric shocks.
/mob/living/proc/electrocute_act(shock_damage, source, siemens_coeff = 1, flags = NONE)
	SEND_SIGNAL(src, COMSIG_LIVING_ELECTROCUTE_ACT, shock_damage, source, siemens_coeff, flags)
	shock_damage *= siemens_coeff
	if((flags & SHOCK_TESLA) && (flags_1 & TESLA_IGNORE_1))
		return FALSE
	if(HAS_TRAIT(src, TRAIT_SHOCKIMMUNE))
		return FALSE
	if(!(flags & SHOCK_VISUAL_ONLY))
		if(shock_damage < 1)
			return FALSE
		if(!(flags & SHOCK_ILLUSION))
			adjustFireLoss(shock_damage)

	visible_message(
		"<span class='danger'>[src] was shocked by [source ? "\the [source]" : "something"]!</span>", \
		"<span class='danger'>I feel a powerful shock coursing through my body!</span>", \
		"<span class='hear'>I hear a heavy electrical crack.</span>" \
	)
	playsound(src, pick('sound/misc/elec (1).ogg', 'sound/misc/elec (2).ogg', 'sound/misc/elec (3).ogg'), 100, FALSE)
	return shock_damage

//called when the mob receives a bright flash
/mob/living/proc/flash_act(intensity = 1, override_blindness_check = 0, affect_silicon = 0, visual = 0, type = /atom/movable/screen/fullscreen/flash)
	if(HAS_TRAIT(src, TRAIT_NOFLASH))
		return FALSE
	if(get_eye_protection() < intensity && (override_blindness_check || !is_blind()))
		overlay_fullscreen("flash", type)
		addtimer(CALLBACK(src, PROC_REF(clear_fullscreen), "flash", 25), 25)
		return TRUE
	return FALSE

//called when the mob receives a loud bang
/mob/living/proc/soundbang_act(intensity = SOUNDBANG_NORMAL, stun_pwr = 2 SECONDS, damage_pwr = 5, deafen_pwr = 1.5 SECONDS, ignore_deafness = FALSE, send_sound = TRUE)
	var/protection = get_ear_protection(ignore_deafness)
	if(protection >= intensity)
		return FALSE

	///The amplitude of the effect is reduced by sound protection, while weakness only makes it worse.
	var/effect_amount = protection > 0 ? 1 - (protection/intensity) : 1 - protection
	if(stun_pwr)
		Paralyze(stun_pwr * effect_amount * 0.1)
		Knockdown(stun_pwr * effect_amount)

	var/obj/item/organ/ears/ears = getorganslot(ORGAN_SLOT_EARS)

	. = effect_amount //how soundbanged we are
	if(!ears || !(deafen_pwr || damage_pwr))
		return

	var/ear_damage = damage_pwr * effect_amount
	var/deaf = deafen_pwr * effect_amount
	sound_damage(ear_damage, deaf)

	if(send_sound)
		SEND_SOUND(src, sound('sound/flash_ring.ogg',0, 1, 0, 250))

	if(ears.damage >= 15 && prob(ears.damage - 5))
		to_chat(src, span_userdanger("You can't hear anything!"))
		// Makes you deaf, enough that you need a proper source of healing, it won't self heal
		// you need earmuffs, inacusiate, or replacement
		ears.setOrganDamage(ears.maxHealth)
	else if(ears.damage >= 5)
		to_chat(src, span_warning("Your ears start to ring[ears.damage >= 15 ? " badly!":"!"]"))

//to damage the clothes worn by a mob
/mob/living/proc/damage_clothes(damage_amount, damage_type = BRUTE, damage_flag = 0, def_zone)
	return

/mob/living/do_attack_animation(atom/A, visual_effect_icon, obj/item/used_item, no_effect, item_animation_override = null, datum/intent/used_intent, atom_bounce)
	if(isnull(used_item) && (used_item != 0))
		used_item = get_active_held_item()
	return ..()
