#define MAX_RANGE_FIND 32

/mob/living/carbon/human
	var/resisting = FALSE
	var/pickpocketing = FALSE
	var/del_on_deaggro = null
	var/last_aggro_loss = null
	var/wander = TRUE
	var/ai_when_client = FALSE
	var/flee_in_pain = FALSE
	var/stand_attempts = 0
	var/resist_attempts = 0
	var/attack_speed = 0

	var/returning_home = FALSE

/mob/living/carbon/human/proc/IsStandingStill()
	return resisting || pickpocketing

/mob/living/carbon/human/proc/npc_stand()
	// the sane way to do this would be to try and check if we can even realistically stand
	resisting = TRUE
	if(stand_up())
		stand_attempts = 0
		resisting = FALSE
		return TRUE
	else
		stand_attempts += rand(1,3)
		resisting = FALSE
		return FALSE

// taken from /mob/living/carbon/human/interactive/
/mob/living/carbon/human/proc/IsDeadOrIncap(checkDead = TRUE)
	// if(!(mobility_flags & MOBILITY_FLAGS_INTERACTION))
	// 	return 1
	if(health <= 0 && checkDead)
		return 1
	if(HAS_TRAIT(src, TRAIT_INCAPACITATED))
		return 1
	if(stat)
		return 1
	return 0


/mob/living/carbon/human/proc/equip_item(obj/item/I)
	if(I.loc == src)
		return TRUE

	if(I.anchored)
		return FALSE

	if(istype(I, /obj/item/clothing))
		if(pickup_and_wear(I))
			return TRUE

	// WEAPONS
	if(istype(I, /obj/item))
		if(get_active_held_item())
			dropItemToGround(get_active_held_item())
		if(put_in_hands(I))
			return TRUE

	return FALSE

/mob/living/carbon/human/proc/pickup_and_wear(obj/item/clothing/C)
	if(!equip_to_appropriate_slot(C))
		monkeyDrop(get_item_by_slot(C)) // remove the existing item if worn
		addtimer(CALLBACK(src, PROC_REF(equip_to_appropriate_slot), C), 5)
	return TRUE

/mob/living/carbon/human/proc/monkeyDrop(obj/item/A)
	if(A)
		dropItemToGround(A, TRUE)

/mob/living/carbon/human/resist_restraints(instant = FALSE)
	var/obj/item/I = null
	if(handcuffed)
		I = handcuffed
	else if(legcuffed)
		I = legcuffed
	if(I)
		changeNext_move(CLICK_CD_BREAKOUT)
		last_special = world.time + CLICK_CD_BREAKOUT
		cuff_resist(I, instant = instant)

// attack using a held weapon otherwise bite the enemy, then if we are angry there is a chance we might calm down a little
/mob/living/carbon/human/proc/monkey_attack(mob/living/L)
	if(next_move > world.time)
		return
	var/obj/item/Weapon = get_active_held_item()
	var/obj/item/OffWeapon = get_inactive_held_item()
	if(Weapon && OffWeapon)
		if(OffWeapon.force > Weapon.force)
			swap_hand()
			Weapon = get_active_held_item()
			OffWeapon = get_inactive_held_item()
	if(!Weapon)
		swap_hand()
		Weapon = get_active_held_item()
		OffWeapon = get_inactive_held_item()
	if(body_position == LYING_DOWN)
		aimheight_change(rand(1,10))
	else
		aimheight_change(rand(10,19))

	// attack with weapon if we have one
	if(Weapon)
		if(!HAS_TRAIT(Weapon, TRAIT_WIELDED))
			if(Weapon.force_wielded > Weapon.force)
				if(!OffWeapon)
					Weapon.attack_self(src)
		rog_intent_change(1)
		used_intent = a_intent
		cast_move = 0
		Weapon.melee_attack_chain(src, L)
	else
		rog_intent_change(4)
		used_intent = a_intent
		cast_move = 0
		UnarmedAttack(L,1)

	var/adf = ((used_intent.clickcd + 8) - round((GET_MOB_ATTRIBUTE_VALUE(src, STAT_SPEED) - 10) / 2) - attack_speed)
	if(istype(rmb_intent, /datum/rmb_intent/aimed))
		adf = round(adf * 1.4)
	if(istype(rmb_intent, /datum/rmb_intent/swift))
		adf = round(adf * 0.6)
	changeNext_move(adf)


/mob/living/proc/npc_detect_sneak(mob/living/target, extra_prob = 0)
	if(stat == DEAD || !(target in viewers(src, 8)))
		return FALSE
	if(!MOBTIMER_FINISHED(target, MT_FOUNDSNEAK, 5 SECONDS) && MOBTIMER_EXISTS(target, MT_FOUNDSNEAK))
		MOBTIMER_SET(target, MT_FOUNDSNEAK)
		addtimer(CALLBACK(target, PROC_REF(stealth_detection_decay)), 5 SECONDS, TIMER_UNIQUE | TIMER_OVERRIDE)
		return TRUE
	var/probby = 4 * GET_MOB_ATTRIBUTE_VALUE(src, STAT_PERCEPTION) //this is 10 by default - npcs get an easier time to detect to slightly thwart cheese
	if(target.alpha > 0)
		probby += round(target.alpha/5)
	probby += extra_prob
	probby += 80 - get_dist(get_turf(src), get_turf(target)) * 10 //each tile of distance reduces detection chance by 10%
	var/sneak_bonus = 0
	if(target.mind)
		if(target.has_status_effect(/datum/status_effect/invisibility))
			// we're invisible as per the spell effect, so use the highest of our arcane magic (or holy) skill instead of our sneaking
			sneak_bonus = (max(GET_MOB_SKILL_VALUE(target, /datum/attribute/skill/magic/arcane), GET_MOB_SKILL_VALUE_OLD(target, /datum/attribute/skill/magic/holy) * 2))
			probby -= 20 // also just a fat lump of extra difficulty for the npc since spells are hard, you know?
		else
			sneak_bonus = (GET_MOB_SKILL_VALUE(target, /datum/attribute/skill/misc/sneaking) * 2)
		probby -= sneak_bonus

	probby += 200 * round(ENCUMBRANCE_TO_SIGMOID(target.encumbrance), 0.1)
	if(target.stat_roll(STAT_FORTUNE,5,10,TRUE))
		probby += (10 - GET_MOB_ATTRIBUTE_VALUE(target, STAT_FORTUNE)) * 5 // drop 5% chance for every bit of fortune we're missing
	if(target.stat_roll(STAT_FORTUNE,5,10))
		probby -= (10 - GET_MOB_ATTRIBUTE_VALUE(target, STAT_FORTUNE)) * 5 // make it 5% harder for every bit of fortune over 10 that we do have
	if(probby > 0)
		target.detection_meter += probby
		target.update_detection_indicator()
		addtimer(CALLBACK(target, PROC_REF(stealth_detection_decay)), 5 SECONDS, TIMER_UNIQUE | TIMER_OVERRIDE)
		if(target.detection_meter > 1000)
			MOBTIMER_SET(target, MT_FOUNDSNEAK)
			to_chat(target, span_danger("[src] sees me! I'm found!"))
			target.update_sneak_invis(TRUE)
			target.playsound_local(get_turf(target), 'sound/items/blackeye_warn.ogg', 100)
			return TRUE
	return FALSE

/mob/living/proc/update_detection_indicator()
	if(!client)
		return
	if(!detection_indicator)
		detection_indicator = image('icons/effects/32x48.dmi', src, "alert_effect")
		detection_indicator.alpha = 0
		detection_indicator.pixel_y = 32
	if(!(detection_indicator in client.images))
		client.images += detection_indicator
	var/new_alpha = clamp(round(detection_meter / 1000 * 255), 0, 255)
	animate(detection_indicator, alpha = new_alpha, time = 0.1 SECONDS)

/mob/living/proc/stealth_detection_decay()
	detection_meter = 0
	if(!detection_indicator)
		return
	animate(detection_indicator, alpha = 0, time = 1 SECONDS)
	if(client)
		client.images -= detection_indicator
	detection_indicator = null

#undef MAX_RANGE_FIND
