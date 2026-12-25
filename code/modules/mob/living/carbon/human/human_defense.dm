/mob/living/carbon/human/getarmor(def_zone, type, damage, armor_penetration, blade_dulling, simulate=FALSE)
	var/armorval = 0
	var/organnum = 0
	//!once phys mods are in change this
	if(has_status_effect(/datum/status_effect/buff/iron_skin))
		damage *= 0.75

	if(def_zone)
		return checkarmor(def_zone, type, damage, armor_penetration, blade_dulling, simulate)
		//If a specific bodypart is targeted, check how that bodypart is protected and return the value.

	//If you don't specify a bodypart, it checks ALL my bodyparts for protection, and averages out the values
	for(var/obj/item/bodypart/BP as anything in bodyparts)
		var/list/bp_result = checkarmor(BP, type, damage, armor_penetration, simulate)
		armorval += bp_result[ARMOR_BLOCK]
		organnum++
	return list(ARMOR_BLOCK = (armorval / max(organnum, 1)), "converted_type" = type)


/mob/living/carbon/human/proc/checkarmor(def_zone, d_type, damage, armor_penetration, blade_dulling, simulate=FALSE)
	if(!d_type)
		return list(ARMOR_BLOCK = 0, ARMOR_BLUNT_DMG = 0, ARMOR_TYPE_DMG = damage)
	if(isbodypart(def_zone))
		var/obj/item/bodypart/CBP = def_zone
		def_zone = CBP.body_zone
		if(def_zone == BODY_ZONE_PRECISE_MOUTH)
			def_zone = BODY_ZONE_HEAD

	var/protection = 0
	var/edge_protection = 0
	var/obj/item/clothing/used
	var/list/body_parts = list(skin_armor, head, wear_mask, wear_wrists, gloves, wear_neck, cloak, wear_armor, wear_shirt, shoes, wear_pants, backr, backl, belt, wear_ring)

	for(var/bp in body_parts)
		if(!bp)
			continue
		if(bp && istype(bp, /obj/item/clothing))
			var/obj/item/clothing/C = bp
			if(zone2covered(def_zone, C.body_parts_covered))
				if(C.uses_integrity)
					if(C.get_integrity() <= 0)
						continue
				var/datum/armor/C_armor = C.get_armor()
				var/val = C_armor.get_rating(d_type)
				var/obj/item/armorworn = src.get_item_by_slot(ITEM_SLOT_ARMOR)
				var/obj/item/shirtworn = src.get_item_by_slot(ITEM_SLOT_SHIRT)
				var/armor_protection = 0
				if(bp == armorworn && (armorworn.uses_integrity && armorworn.get_integrity() > 0) && zone2covered(def_zone, armorworn.body_parts_covered))
					if(val > 0)
						if(val > protection)
							protection = val
							armor_protection = val
							edge_protection = C_armor.get_edge_protection(d_type)
							used = armorworn
				else if(bp == shirtworn)
					if(val > 0)
						if(val > protection && val > armor_protection)
							protection = val
							edge_protection = C_armor.get_edge_protection(d_type)
							if(skin_armor)
								used = skin_armor
							else
								used = shirtworn
				else if(!istype(bp, wear_armor) && !istype(bp, wear_shirt))
					if(val > 0)
						if(val > protection)
							protection = val
							edge_protection = C_armor.get_edge_protection(d_type)
							used = C

	//drill into the next-best covering layer, as long as the layer we just hit allows it and the attack has enough AP to get through it
	var/list/damaged_layers = list()
	if(used)
		damaged_layers += used

	var/obj/item/clothing/current_layer = used
	var/current_protection = protection
	var/current_edge_protection = edge_protection

	/*
	 * If armor types supports layering, and damage pierces the current max protection we can go a layer below to add into it
	 *
	 * Per iteration:
	 *   Scans 'body_parts' for the next valid, intact, and un-broken layer covering 'def_zone'.
	 *   Selects the eligible piece with the highest armor rating for 'd_type'.
	 *   Scales protection and edge protection using a diminishing stack formula (LAYERED_ARMOR_STACK_BONUS).
	 *   Adds the new layer to 'damaged_layers' so it absorbs damage during execution so it can break aswell.
	 */

	while(current_layer && current_layer.get_armor().layered_defense && armor_penetration + damage > current_protection)
		var/obj/item/clothing/next_layer
		var/next_val = 0
		var/next_ep = 0
		for(var/bp in body_parts)
			if(!bp || (bp in damaged_layers))
				continue
			if(!istype(bp, /obj/item/clothing))
				continue
			var/obj/item/clothing/C2 = bp
			if(!zone2covered(def_zone, C2.body_parts_covered))
				continue
			if(C2.uses_integrity && C2.get_integrity() <= 0)
				continue
			var/datum/armor/C2_armor = C2.get_armor()
			var/val2 = C2_armor.get_rating(d_type)
			if(val2 >= next_val)
				next_val = val2
				next_ep = C2_armor.get_edge_protection(d_type)
				next_layer = C2

		if(!next_layer)
			break

		damaged_layers += next_layer
		current_protection = min(100, current_protection + (next_val * LAYERED_ARMOR_STACK_BONUS) * (100 - current_protection) / 100)
		current_edge_protection = min(100, current_edge_protection + (next_ep * LAYERED_ARMOR_STACK_BONUS) * (100 - current_edge_protection) / 100)
		protection = current_protection
		edge_protection = current_edge_protection
		current_layer = next_layer

	var/obj/item/clothing/cloak/boiler/steam_boiler = get_item_by_slot(ITEM_SLOT_BACK_R) || get_item_by_slot(ITEM_SLOT_BACK_L)
	if(!istype(steam_boiler))
		steam_boiler = null

	var/boiler_damage = damage / 5

	if(!simulate)
		for(var/obj/item/clothing/layer_item as anything in damaged_layers)
			if(layer_item.blocksound)
				playsound(src, get_armor_sound(layer_item.blocksound, blade_dulling), 100)
			layer_item.take_damage(damage, damage_flag = d_type, sound_effect = FALSE, armor_penetration = 100)

		if(steam_boiler && def_zone == BODY_ZONE_CHEST)
			steam_boiler.take_damage(boiler_damage, damage_flag = d_type, sound_effect = FALSE, armor_penetration = 100)

	if(physiology)
		protection += physiology.armor.get_rating(d_type)

	//EP math here, basically how much converts into ep from your original penetration
	var/effective_protection = max(0, protection - armor_penetration)
	var/remaining = max(0, damage - effective_protection)

	var/blunt_dmg = 0
	var/typed_dmg = 0

	if(remaining <= 0 || !edge_protection || !(d_type in list("slash", "stab", "piercing")))
		// no EP relevant (blunt attacks, or nothing got through DR anyway)
		typed_dmg = remaining
	else
		blunt_dmg = min(remaining, edge_protection) // EP untouched by armor_penetration as thats specifically for armor. Perhaps we add an ep_pen?
		typed_dmg = max(0, remaining - edge_protection)

	return list(ARMOR_BLOCK = protection, ARMOR_BLUNT_DMG = blunt_dmg, ARMOR_TYPE_DMG = typed_dmg)


/// Return the armor that blocks the crit
/mob/living/carbon/human/proc/check_crit_armor(def_zone, d_type)
	if(!d_type)
		return FALSE
	var/obj/item/clothing/best_armor
	if(isbodypart(def_zone))
		var/obj/item/bodypart/CBP = def_zone
		def_zone = CBP.body_zone
	var/list/clothing_slots = list(head, wear_mask, wear_wrists, wear_shirt, wear_neck, cloak, wear_armor, wear_pants, backr, backl, gloves, shoes, belt, wear_ring)
	for(var/clothing in clothing_slots)
		if(!clothing)
			continue
		if(!istype(clothing, /obj/item/clothing))
			continue
		var/obj/item/clothing/article = clothing
		if(!zone2covered(def_zone, article.body_parts_covered))
			continue
		if(article.obj_broken)
			continue
		// Snowflake
		if(d_type == BCLASS_PIERCE)
			d_type = BCLASS_STAB

		if(d_type in article.prevent_crits)
			if(!best_armor)
				best_armor = article
			else if (round(((best_armor.get_integrity() / best_armor.max_integrity) * 100), 1) < round(((article.get_integrity() / article.max_integrity) * 100), 1)) //We want the armor with highest % integrity
				best_armor = article
	return best_armor

/mob/living/carbon/human/on_hit(obj/projectile/P)
	if(dna && dna.species)
		dna.species.on_hit(P, src)

/mob/living/carbon/human/bullet_act(obj/projectile/P, def_zone = BODY_ZONE_CHEST)
	if(dna && dna.species)
		var/spec_return = dna.species.bullet_act(P, src, def_zone)
		if(spec_return)
			return spec_return

	//MARTIAL ART STUFF
	if(mind)
		if(mind.martial_art && mind.martial_art.can_use(src)) //Some martial arts users can deflect projectiles!
			var/martial_art_result = mind.martial_art.on_projectile_hit(src, P, def_zone)
			if(!(martial_art_result == BULLET_ACT_HIT))
				return martial_art_result

	if(!(P.original == src && P.firer == src)) //can't block or reflect when shooting yourself
		if(P.reflectable & REFLECT_NORMAL)
			if(check_reflect(def_zone)) // Checks if you've passed a reflection% check
				visible_message("<span class='danger'>The [P.name] gets reflected by [src]!</span>", \
								"<span class='danger'>The [P.name] gets reflected by [src]!</span>")
				// Find a turf near or on the original location to bounce to
				if(!isturf(loc)) //Open canopy mech (ripley) check. if we're inside something and still got hit
					P.force_hit = TRUE //The thing we're in passed the bullet to us. Pass it back, and tell it to take the damage.
					loc.bullet_act(P)
					return BULLET_ACT_HIT
				if(P.starting)
					var/new_x = P.starting.x + pick(0, 0, 0, 0, 0, -1, 1, -2, 2)
					var/new_y = P.starting.y + pick(0, 0, 0, 0, 0, -1, 1, -2, 2)
					var/turf/curloc = get_turf(src)

					// redirect the projectile
					P.original = locate(new_x, new_y, P.z)
					P.starting = curloc
					P.firer = src
					P.yo = new_y - curloc.y
					P.xo = new_x - curloc.x
					var/new_angle_s = P.Angle + rand(120,240)
					while(new_angle_s > 180)	// Translate to regular projectile degrees
						new_angle_s -= 360
					P.setAngle(new_angle_s)

				return BULLET_ACT_FORCE_PIERCE // complete projectile permutation

		if(check_shields(P, P.damage, "the [P.name]", PROJECTILE_ATTACK, P.armor_penetration))
			P.on_hit(src, 100, def_zone)
			return BULLET_ACT_HIT
	return ..(P, def_zone)

/mob/living/carbon/human/proc/check_reflect(def_zone) //Reflection checks for anything in my l_hand, r_hand, or wear_armor based on the reflection chance of the object
	if(wear_armor)
		if(wear_armor.IsReflect(def_zone) == 1)
			return 1
	for(var/obj/item/I in held_items)
		if(I.IsReflect(def_zone) == 1)
			return 1
	return 0

/mob/living/carbon/human/proc/check_shields(atom/AM, damage, attack_text = "the attack", attack_type = MELEE_ATTACK, armor_penetration = 0)
	var/block_chance_modifier = round(damage / -3)

	for(var/obj/item/I in held_items)
		if(!istype(I, /obj/item/clothing))
			var/final_block_chance = I.block_chance - (CLAMP((armor_penetration-I.armor_penetration)/2,0,100)) + block_chance_modifier //So armour piercing blades can still be parried by other blades, for example
			if(I.hit_reaction(src, AM, attack_text, final_block_chance, damage, attack_type))
				return TRUE

	if(head)
		var/final_block_chance = head.block_chance - (CLAMP((armor_penetration-head.armor_penetration)/2,0,100)) + block_chance_modifier
		if(head.hit_reaction(src, AM, attack_text, final_block_chance, damage, attack_type))
			return TRUE

	if(wear_armor)
		var/final_block_chance = wear_armor.block_chance - (CLAMP((armor_penetration-wear_armor.armor_penetration)/2,0,100)) + block_chance_modifier
		if(wear_armor.hit_reaction(src, AM, attack_text, final_block_chance, damage, attack_type))
			return TRUE

	if(wear_pants)
		var/final_block_chance = wear_pants.block_chance - (CLAMP((armor_penetration-wear_pants.armor_penetration)/2,0,100)) + block_chance_modifier
		if(wear_pants.hit_reaction(src, AM, attack_text, final_block_chance, damage, attack_type))
			return TRUE

	if(wear_neck)
		var/final_block_chance = wear_neck.block_chance - (CLAMP((armor_penetration-wear_neck.armor_penetration)/2,0,100)) + block_chance_modifier
		if(wear_neck.hit_reaction(src, AM, attack_text, final_block_chance, damage, attack_type))
			return TRUE

	return FALSE

/mob/living/carbon/human/proc/check_block()
	if(mind)
		if(mind.martial_art && prob(mind.martial_art.block_chance) && mind.martial_art.can_use(src) && in_throw_mode && !incapacitated(IGNORE_GRAB))
			return TRUE
	return FALSE

/mob/living/carbon/human/hitby(atom/movable/AM, skipcatch = FALSE, hitpush = TRUE, blocked = FALSE, datum/thrownthing/throwingdatum, damage_type = "blunt")
	if(dna && dna.species)
		var/spec_return = dna.species.spec_hitby(AM, src)
		if(spec_return)
			return spec_return
	var/obj/item/I
	var/throwpower = 30
	if(istype(AM, /obj/item))
		I = AM
		throwpower = I.throwforce
		if(I.thrownby?.resolve() == src) //No throwing stuff at myself to trigger hit reactions
			return ..()
	if(check_shields(AM, throwpower, "\the [AM.name]", THROWN_PROJECTILE_ATTACK))
		hitpush = FALSE
		skipcatch = TRUE
		blocked = TRUE
	else if(I)
		if(((throwingdatum ? throwingdatum.speed : I.throw_speed) >= EMBED_THROWSPEED_THRESHOLD) || I.embedding.embedded_ignore_throwspeed_threshold)
			if(I.can_embed() && prob(I.embedding.embed_chance) && !HAS_TRAIT(src, TRAIT_PIERCEIMMUNE))
				//throw_alert("embeddedobject", /atom/movable/screen/alert/embeddedobject)
				var/obj/item/bodypart/L = pick(bodyparts)
				L.add_embedded_object(I, silent = FALSE, crit_message = TRUE)
				emote("embed")
				L.receive_damage(I.w_class*I.embedding.embedded_impact_pain_multiplier)
//					visible_message("<span class='danger'>[I] embeds itself in [src]'s [L.name]!</span>","<span class='danger'>[I] embeds itself in my [L.name]!</span>")
				add_stress(/datum/stress_event/embedded)
				hitpush = FALSE
				skipcatch = TRUE //can't catch the now embedded item

	return ..()

/mob/living/carbon/human/grippedby(mob/living/user, instant = FALSE)
	if(wear_pants)
		wear_pants.add_fingerprint(user)
	. = ..()


/mob/living/carbon/human/attacked_by(obj/item/I, mob/living/user, signal)
	if(!I || !user)
		return 0

	var/useder = user.zone_selected
	if(!lying_attack_check(user, I))
		return 0

	var/accurate = FALSE
	if(user.tempatarget)
		useder = user.tempatarget
		user.tempatarget = null
		accurate = TRUE

	var/obj/item/bodypart/affecting = get_bodypart(check_zone(useder)) //precise attacks, on yourself or someone you are grabbing

	if(!affecting)
		to_chat(user, "<span class='warning'>Unfortunately, there's nothing there.</span>")
		return 0

	SEND_SIGNAL(I, COMSIG_ITEM_ATTACK_ZONE, src, user, affecting)

	SSblackbox.record_feedback("nested tally", "item_used_for_combat", 1, list("[I.force]", "[I.type]"))
	SSblackbox.record_feedback("tally", "zone_targeted", 1, useder)

	// the attacked_by code varies among species
	return dna.species.spec_attacked_by(I, user, affecting, used_intent, src, useder, accurate, signal)

/mob/living/carbon/human/attack_hand(mob/user)
	. = ..()
	if(.)
		return TRUE

	if(ishuman(user))
		var/mob/living/carbon/human/H = user
		dna.species.spec_attack_hand(H, src)

/mob/living/carbon/human/attack_paw(mob/living/carbon/M)
	var/dam_zone = pick(BODY_ZONE_CHEST, BODY_ZONE_PRECISE_L_HAND, BODY_ZONE_PRECISE_R_HAND, BODY_ZONE_L_LEG, BODY_ZONE_R_LEG)
	var/obj/item/bodypart/affecting = get_bodypart(ran_zone(dam_zone))
	if(!affecting)
		affecting = get_bodypart(BODY_ZONE_CHEST)
	if(M.used_intent.type == INTENT_HELP)
		..() //shaking
		return 0

	if(M.used_intent.type == INTENT_DISARM) //Always drop item in hand, if no item, get stunned instead.
		var/obj/item/I = get_active_held_item()
		if(I && dropItemToGround(I, silent = FALSE))
			visible_message("<span class='danger'>[M] disarmed [src]!</span>", \
							"<span class='danger'>[M] disarmed you!</span>", "<span class='hear'>I hear aggressive shuffling!</span>", null, M)
			to_chat(M, "<span class='danger'>I disarm [src]!</span>")
		else if(!M.client || prob(5)) // only natural monkeys get to stun reliably, (they only do it occasionaly)
			if(HAS_TRAIT(src, TRAIT_FLOORED) && !IsParalyzed())
				Paralyze(40)
				log_combat(M, src, "pinned")
				visible_message("<span class='danger'>[M] pins [src] down!</span>", \
								"<span class='danger'>[M] pins you down!</span>", "<span class='hear'>I hear shuffling and a muffled groan!</span>", null, M)
				to_chat(M, "<span class='danger'>I pin [src] down!</span>")
			else
				Knockdown(30)
				log_combat(M, src, "tackled")
				visible_message("<span class='danger'>[M] tackles [src] down!</span>", \
								"<span class='danger'>[M] tackles you down!</span>", "<span class='hear'>I hear aggressive shuffling followed by a loud thud!</span>", null, M)
				to_chat(M, "<span class='danger'>I tackle [src] down!</span>")

	if(M.limb_destroyer)
		dismembering_strike(M, affecting.body_zone)

	if(can_inject(M, 1, affecting))//Thick suits can stop monkey bites.
		if(..()) //successful monkey bite, this handles disease contraction.
			var/damage = rand(1, 3)
			if(check_shields(M, damage, "the [M.name]"))
				return 0
			if(stat != DEAD)
				apply_damage(damage, BRUTE, affecting, run_armor_check(affecting, "blunt", damage = damage))
		return 1


/mob/living/carbon/human/attack_animal(mob/living/simple_animal/M)
	. = ..()
	if(.)
		var/damage = rand(M.melee_damage_lower, M.melee_damage_upper)
		if(check_shields(M, damage, "the [M.name]", MELEE_ATTACK, M.armor_penetration))
			return FALSE
		var/zones = M.zone_selected
		if(!M.ckey)
			zones = pick(BODY_ZONE_HEAD, BODY_ZONE_CHEST, BODY_ZONE_PRECISE_NECK, BODY_ZONE_PRECISE_L_HAND, BODY_ZONE_PRECISE_R_HAND, BODY_ZONE_L_LEG, BODY_ZONE_R_LEG)
		var/dam_zone = dismembering_strike(M, zones)
		if(!dam_zone) //Dismemberment successful
			return TRUE

		var/obj/item/bodypart/affecting = get_bodypart(ran_zone(dam_zone))
		if(!affecting)
			affecting = get_bodypart(BODY_ZONE_CHEST)
		var/armor = run_armor_check(affecting, M.damage_type, armor_penetration = M.a_intent.penfactor, damage = damage)
		next_attack_msg.Cut()

		var/nodmg = FALSE
		if(!apply_damage(damage, M.melee_damage_type, affecting, armor))
			nodmg = TRUE
			next_attack_msg += " <span class='warning'>Armor stops the damage.</span>"
		else
			affecting.bodypart_attacked_by(M.a_intent.blade_class, damage - armor, M, dam_zone, crit_message = TRUE, pre_applied = TRUE)
		visible_message(
			"<span class='danger'>\The [M] [pick(M.a_intent.attack_verb)] [src]![next_attack_msg.Join()]</span>", \
			"<span class='danger'>\The [M] [pick(M.a_intent.attack_verb)] me![next_attack_msg.Join()]</span>", null, COMBAT_MESSAGE_RANGE)
		next_attack_msg.Cut()
		if(nodmg)
			return FALSE

/mob/living/carbon/human/ex_act(severity, target, epicenter, devastation_range, heavy_impact_range, light_impact_range, flame_range, burns)
	if(HAS_TRAIT(src, TRAIT_BOMBIMMUNE))
		return

	..()
	if (!severity)
		return
	var/ddist = devastation_range
	var/hdist = heavy_impact_range
	var/ldist = light_impact_range
	var/fdist = flame_range
	var/fodist = get_dist(src, epicenter)
	var/brute_loss = 0
	var/burn_loss = 0
	var/dmgmod = round(rand(0.5, 1.5), 0.1)
	var/bomb_armor = 0

	if(fdist && burns)
		var/stacks = ((fdist - fodist) * 2)
		fire_act(stacks)

	switch(severity)
		if(EXPLODE_DEVASTATE)
			brute_loss = ((120 * ddist) - (120 * fodist) * dmgmod)
			burn_loss = ((60 * ddist) - (60 * fodist) * dmgmod)
			if(bomb_armor)
				brute_loss = ((100 * (2 - round(bomb_armor*0.01, 0.05)) * ddist) - ((100 * (2 - round(bomb_armor*0.01, 0.05))) * fodist) * dmgmod)
				burn_loss = brute_loss
			damage_clothes(max(brute_loss - bomb_armor, 0), BRUTE, "blunt")
			Unconscious((50 * ddist) - (15 * fodist))
			Knockdown(((30 * ddist) - (30 * fodist)) - (bomb_armor * 1.6))

		if(EXPLODE_HEAVY)
			brute_loss = ((40 * hdist) - (40 * fodist) * dmgmod)
			burn_loss = ((20 * hdist) - (20 * fodist) * dmgmod)
			if(bomb_armor)
				brute_loss = ((30 * (2 - round(bomb_armor*0.01, 0.05)) * hdist) - ((30 * (2 - round(bomb_armor*0.01, 0.05))) * fodist) * dmgmod)
				burn_loss = brute_loss
			damage_clothes(max(brute_loss - bomb_armor, 0), BRUTE, "blunt")
			Unconscious((10 * hdist) - (5 * fodist))
			Knockdown(((30 * hdist) - (30 * fodist)) - (bomb_armor * 1.6))

		if(EXPLODE_LIGHT)
			brute_loss = ((10 * ldist) - (10 * fodist) * dmgmod)
			if(bomb_armor)
				brute_loss = (10 * (2 - round(bomb_armor*0.01, 0.05)) * ldist) - ((10 * (2 - round(bomb_armor*0.01, 0.05))) * fodist)
				damage_clothes(max(brute_loss - bomb_armor, 0), BRUTE, "blunt")
	if(!burns)
		brute_loss += burn_loss
		burn_loss = 0

	take_overall_damage(brute_loss,burn_loss, damage_type = BCLASS_BLUNT)

	//attempt to dismember bodyparts
	if(severity <= 2)
		var/max_limb_loss = rand(0, floor(3/severity))
		for(var/obj/item/bodypart/BP as anything in bodyparts)
			if(prob(25/severity) && !prob(15) && BP.body_zone != BODY_ZONE_HEAD && BP.body_zone != BODY_ZONE_CHEST)
				BP.brute_dam = BP.max_damage
				BP.dismember()
				max_limb_loss--
				if(!max_limb_loss)
					break

///Calculates the siemens coeff based on clothing and species, can also restart hearts.
/mob/living/carbon/human/electrocute_act(shock_damage, source, siemens_coeff = 1, flags = NONE)
	//Calculates the siemens coeff based on clothing. Completely ignores the arguments
	if(flags & SHOCK_TESLA) //I hate this entire block. This gets the siemens_coeff for tesla shocks
		if(gloves && gloves.siemens_coefficient <= 0)
			siemens_coeff -= 0.5
		if(wear_armor)
			if(wear_armor.siemens_coefficient == -1)
				siemens_coeff -= 1
			else if(wear_armor.siemens_coefficient <= 0)
				siemens_coeff -= 0.95
		siemens_coeff = max(siemens_coeff, 0)
	else if(!(flags & SHOCK_NOGLOVES)) //This gets the siemens_coeff for all non tesla shocks
		if(gloves)
			siemens_coeff *= gloves.siemens_coefficient
	siemens_coeff *= physiology.siemens_coeff
	siemens_coeff *= dna.species.siemens_coeff
	. = ..()
	//Don't go further if the shock was blocked/too weak.
	if(!.)
		return
	electrocution_animation(40)

/mob/living/carbon/human/acid_act(acidpwr, acid_volume, bodyzone_hit) //todo: update this to utilize check_obscured_slots() //and make sure it's check_obscured_slots(TRUE) to stop aciding through visors etc
	var/list/damaged = list()
	var/list/inventory_items_to_kill = list()
	var/acidity = acidpwr * min(acid_volume*0.005, 0.1)
	//HEAD//
	if(!bodyzone_hit || bodyzone_hit == BODY_ZONE_HEAD) //only if we didn't specify a zone or if that zone is the head.
		var/obj/item/clothing/head_clothes = null
		if(wear_mask)
			head_clothes = wear_mask
		if(wear_neck)
			head_clothes = wear_neck
		if(head)
			head_clothes = head
		if(head_clothes)
			if(!(head_clothes.resistance_flags & UNACIDABLE))
				head_clothes.acid_act(acidpwr, acid_volume)
				update_inv_wear_mask()
				update_inv_neck()
				update_inv_head()
			else
				to_chat(src, "<span class='notice'>My [head_clothes.name] protects my head and face from the acid!</span>")
		else
			. = get_bodypart(BODY_ZONE_HEAD)
			if(.)
				damaged += .

	//CHEST//
	if(!bodyzone_hit || bodyzone_hit == BODY_ZONE_CHEST)
		var/obj/item/clothing/chest_clothes = null
		if(wear_pants)
			chest_clothes = wear_pants
		if(wear_armor)
			chest_clothes = wear_armor
		if(chest_clothes)
			if(!(chest_clothes.resistance_flags & UNACIDABLE))
				chest_clothes.acid_act(acidpwr, acid_volume)
				update_inv_wear_suit()
			else
				to_chat(src, "<span class='notice'>My [chest_clothes.name] protects my body from the acid!</span>")
		else
			. = get_bodypart(BODY_ZONE_CHEST)
			if(.)
				damaged += .
			if(wear_ring)
				inventory_items_to_kill += wear_ring

	//ARMS & HANDS//
	if(!bodyzone_hit || bodyzone_hit == BODY_ZONE_L_ARM || bodyzone_hit == BODY_ZONE_R_ARM)
		var/obj/item/clothing/arm_clothes = null
		if(gloves)
			arm_clothes = gloves
		if(wear_pants && ((wear_pants.body_parts_covered & HANDS) || (wear_pants.body_parts_covered & ARMS)))
			arm_clothes = wear_pants
		if(wear_armor && ((wear_armor.body_parts_covered & HANDS) || (wear_armor.body_parts_covered & ARMS)))
			arm_clothes = wear_armor

		if(arm_clothes)
			if(!(arm_clothes.resistance_flags & UNACIDABLE))
				arm_clothes.acid_act(acidpwr, acid_volume)
				update_inv_gloves()
				update_inv_wear_suit()
			else
				to_chat(src, "<span class='notice'>My [arm_clothes.name] protects my arms and hands from the acid!</span>")
		else
			. = get_bodypart(BODY_ZONE_R_ARM)
			if(.)
				damaged += .
			. = get_bodypart(BODY_ZONE_L_ARM)
			if(.)
				damaged += .


	//LEGS & FEET//
	if(!bodyzone_hit || bodyzone_hit == BODY_ZONE_L_LEG || bodyzone_hit == BODY_ZONE_R_LEG || bodyzone_hit == "feet")
		var/obj/item/clothing/leg_clothes = null
		if(shoes)
			leg_clothes = shoes
		if(wear_pants && ((wear_pants.body_parts_covered & FEET) || (bodyzone_hit != "feet" && (wear_pants.body_parts_covered & LEGS))))
			leg_clothes = wear_pants
		if(wear_armor && ((wear_armor.body_parts_covered & FEET) || (bodyzone_hit != "feet" && (wear_armor.body_parts_covered & LEGS))))
			leg_clothes = wear_armor
		if(leg_clothes)
			if(!(leg_clothes.resistance_flags & UNACIDABLE))
				leg_clothes.acid_act(acidpwr, acid_volume)
				update_inv_shoes()
				update_inv_wear_suit()
			else
				to_chat(src, "<span class='notice'>My [leg_clothes.name] protects my legs and feet from the acid!</span>")
		else
			. = get_bodypart(BODY_ZONE_R_LEG)
			if(.)
				damaged += .
			. = get_bodypart(BODY_ZONE_L_LEG)
			if(.)
				damaged += .


	//DAMAGE//
	for(var/obj/item/bodypart/affecting in damaged)
		affecting.receive_damage(acidity, 2*acidity)

		if(affecting.name == BODY_ZONE_HEAD)
			if(prob(min(acidpwr*acid_volume/10, 90))) //Applies disfigurement
				affecting.receive_damage(acidity, 2*acidity)
				emote("scream")
				dna?.species.go_bald(src)
				ADD_TRAIT(src, TRAIT_DISFIGURED, TRAIT_GENERIC)

		update_damage_overlays()

	//MELTING INVENTORY ITEMS//
	//these items are all outside of armour visually, so melt regardless.
	if(!bodyzone_hit)
		if(backr)
			inventory_items_to_kill += backr
		if(backl)
			inventory_items_to_kill += backl
		if(belt)
			inventory_items_to_kill += belt

		inventory_items_to_kill += held_items

	for(var/obj/item/I in inventory_items_to_kill)
		I.acid_act(acidpwr, acid_volume)
	return 1

/mob/living/carbon/human/help_shake_act(mob/living/carbon/M)
	if(!istype(M))
		return

	if(src == M)
		if(has_status_effect(/datum/status_effect/debuff/blood_choke/herald))
			to_chat(src, span_bloody("I attempt to free myself from the grip of blood magic."))
			if(do_after(src, 3.5 SECONDS, src))
				to_chat(src, span_bloody("I successfully escape death's grasp!"))
				remove_status_effect(/datum/status_effect/debuff/blood_choke/herald)
			return
		check_for_injuries(M)
		return

	if(has_status_effect(/datum/status_effect/debuff/blood_choke/herald))
		visible_message(span_bloody("[M] attempts to free [src] from the grip of blood magic."), span_bloody("[M] is trying to free me from the grip of blood magic."))
		if(do_after(src, 3.5 SECONDS, src))
			visible_message(span_bloody("[M] successfully frees [src] from the grip of blood magic."), span_bloody("[M] has freed me from death's grasp!"))
			remove_status_effect(/datum/status_effect/debuff/blood_choke/herald)
		return

	if(wear_armor)
		wear_armor.add_fingerprint(M)
	else if(wear_pants)
		wear_pants.add_fingerprint(M)

	return ..()

/mob/living/carbon/human/proc/check_for_injuries(mob/user = src, advanced = FALSE, silent = FALSE, additional = FALSE, show_reagents = FALSE, show_infection = FALSE)
	var/list/examination = list("<span class='info'>ø ------------ ø")
	var/m1
	var/deep_examination = advanced
	if(user == src)
		m1 = "I am"
		examination += "<span class='notice'>Let's see how I am doing.</span>"
		if(!stat && !silent)
			visible_message("<span class='notice'>[src] examines [p_them()]self.</span>", \
				"<span class='notice'>I check myself for injuries.</span>")
	else if(user)
		m1 = "[p_they(TRUE)] [p_are()]"
		examination += "<span class='notice'>Let's see how [src] is doing.</span>"
		if(!user.stat && !silent)
			user.visible_message("<span class='notice'>[user] examines [src].</span>", \
				"<span class='notice'>I check [src] for injuries.</span>")

	if(stat < DEAD)
		examination += "[m1] still alive."
		if(stat >= UNCONSCIOUS)
			examination += "[m1] [IsSleeping() ? "asleep" : "unconscious"]."
	else
		examination += "<span class='dead'>[m1] dead.</span>"

	if(CAN_HAVE_BLOOD(src))
		switch(get_blood_volume())
			if(-INFINITY to BLOOD_VOLUME_SURVIVE)
				examination += "<span class='artery'><B>[m1] extremely anemic.</B></span>"
			if(BLOOD_VOLUME_SURVIVE to BLOOD_VOLUME_BAD)
				examination += "<span class='artery'><B>[m1] very anemic.</B></span>"
			if(BLOOD_VOLUME_BAD to BLOOD_VOLUME_OKAY)
				examination += "<span class='artery'>[m1] anemic.</span>"
			if(BLOOD_VOLUME_OKAY to BLOOD_VOLUME_SAFE)
				examination += "<span class='artery'>[m1] a little anemic.</span>"

	if(HAS_TRAIT(src, TRAIT_PARALYSIS))
		if(HAS_TRAIT(src, TRAIT_NO_BITE))
			examination += "<span class='danger'>[m1] PARALYZED!</span>"
		else
			examination += "<span class='danger'>[m1] TETRAPLEGIC!</span>"
	else if(HAS_TRAIT(src, TRAIT_PARALYSIS_R_LEG) && HAS_TRAIT(src, TRAIT_PARALYSIS_L_LEG))
		examination += "<span class='warning'>[m1] PARAPLEGIC!</span>"

	var/static/list/body_zones = list(
		BODY_ZONE_HEAD,
		BODY_ZONE_PRECISE_MOUTH,
		BODY_ZONE_CHEST,
		BODY_ZONE_L_ARM,
		BODY_ZONE_R_ARM,
		BODY_ZONE_L_LEG,
		BODY_ZONE_R_LEG,
	)
	var/list/all_untreated = list()
	for(var/body_zone in body_zones)
		var/obj/item/bodypart/bodypart = get_bodypart(body_zone)
		if(!bodypart)
			examination += "<span class='info'>☼ [capitalize(parse_zone(body_zone))]: <span class='deadsay'><b>MISSING</b></span></span>"
			continue
		examination += bodypart.check_for_injuries(user, deep_examination)
		all_untreated |= bodypart.get_injury_types()

	var/list/organ_status = list()
	for(var/obj/item/organ/organ as anything in internal_organs)
		if(!organ)
			continue
		if(show_infection && organ.germ_level >= INFECTION_LEVEL_ONE)
			organ_status += span_infection("[capitalize(organ.name)] ([parse_zone(organ.current_zone)]): infected")
		if(istype(organ, /obj/item/organ/artery))
			continue
		if(organ.damage <= 0 && !CHECK_BITFIELD(organ.organ_flags, ORGAN_FAILING|ORGAN_DESTROYED|ORGAN_NECROTIC|ORGAN_CUT_AWAY))
			continue
		organ_status += "[capitalize(organ.name)]: damaged ([round(organ.damage, 1)]/[organ.maxHealth])"

	var/list/organ_wounds = list()
	for(var/obj/item/bodypart/bodypart as anything in bodyparts)
		for(var/datum/wound/wound as anything in bodypart.wounds)
			if(length(wound.organ_efficiency_reduction))
				organ_wounds |= wound.name
	for(var/datum/wound/wound as anything in get_wounds())
		if(!istype(wound, /datum/wound/facial))
			continue
		var/datum/wound/facial/facial_wound = wound
		if(istype(facial_wound, /datum/wound/facial/ears) || istype(facial_wound, /datum/wound/facial/eyes) || istype(facial_wound, /datum/wound/facial/tongue))
			organ_wounds |= facial_wound.name

	var/organ_summary = "<details><summary>Organs</summary>"
	if(!length(organ_status) && !length(organ_wounds))
		organ_summary += "Organs are healthy."
	else
		for(var/status_line in organ_status)
			organ_summary += "[status_line]\n"
		if(length(organ_wounds))
			organ_summary += "Wounds: [english_list(organ_wounds)]"
	organ_summary += "</details>"
	examination += organ_summary

	if(length(all_untreated))
		var/list/mechanics_result = list()
		for(var/wound_type in all_untreated)
			switch(wound_type)
				if(WOUND_SLASH, WOUND_PUNCTURE, WOUND_BITE)
					mechanics_result += "Suture or bandage cuts, bites, or punctures to allow them to heal."
				if(WOUND_BLUNT, WOUND_LASH)
					mechanics_result += "Bandage bruises and lashes to allow them to heal."
				if(WOUND_BURN, WOUND_INTENSE_BURN)
					mechanics_result += "Disinfect and salve burns to allow them to heal."
				if("germs")
					mechanics_result += "Infected injuries can be disinfected by covering them in beer or other disinfectent soaked bandages."
				if("self_heal")
					mechanics_result += "Small injuries will heal on their own. Bandage to stop the bleed."

		var/list/result = list()
		if(length(mechanics_result))
			var/mechanics_result_str = "<details><summary>Mechanics</summary>"
			for(var/line in mechanics_result)
				mechanics_result_str += " - " + span_blue(line) + "\n"
			mechanics_result_str += "</details>"
			result += mechanics_result_str
		for(var/i in 1 to (length(result) - 1))
			result[i] += "\n"

		examination += result.Join()

	if(show_infection)
		examination += get_infection_report()

	if(additional)
		examination += span_info(span_green("[getToxLoss()] TOXIN"))
		examination += span_info(span_blue("[getOxyLoss()] OXYGEN"))

	if(show_reagents && length(reagents.reagent_list))
		examination += "ø ------------ ø"
		for(var/datum/reagent/reagent in reagents.reagent_list)
			var/toxin_report = ""
			if(istype(reagent, /datum/reagent/toxin) || istype(reagent, /datum/reagent/poison))
				toxin_report = " [span_red("\[DANGER\]")]"
			examination += "<font color = '[reagent.color]'>[reagent.name] ([floor(reagent.volume)])[toxin_report]</font>"

	examination += "ø ------------ ø</span>"
	if(!silent)
		to_chat(user, examination.Join("\n"))
	return examination

/mob/living/carbon/human/proc/get_infection_report()
	var/list/sites = list()
	var/total_germs = 0
	for(var/obj/item/bodypart/part as anything in bodyparts)
		if(part.germ_level > 0)
			total_germs += part.germ_level
			sites += format_germ_level(capitalize(part.name), part.germ_level)
		for(var/datum/injury/injury as anything in part.injuries)
			if(injury.germ_level <= 0)
				continue
			total_germs += injury.germ_level
			sites += format_germ_level("[capitalize(part.name)] ([injury.get_desc() || "injury"])", injury.germ_level)

	for(var/obj/item/organ/organ as anything in internal_organs)
		if(!organ || organ.germ_level <= 0)
			continue
		var/side = ""
		if(organ.side == LEFT_SIDE)
			side = "left "
		else if(organ.side == RIGHT_SIDE)
			side = "right "
		total_germs += organ.germ_level
		sites += format_germ_level("[capitalize(parse_zone(organ.current_zone))] ([side][organ.name])", organ.germ_level)

	if(!length(sites))
		return "Total germs: 0"
	return "<b>Total germs: [round(total_germs, 0.01)]</b>\n[sites.Join("\n")]"

/mob/living/carbon/human/proc/format_germ_level(site, level)
	var/reading = "[site]: [round(level, 0.01)]"
	if(level >= INFECTION_LEVEL_ONE)
		return span_infection("[reading] (infected)")
	return reading

/mob/living/carbon/human/proc/check_limb_for_injuries(mob/user = src, choice = BODY_ZONE_CHEST, advanced = FALSE, silent = FALSE)
	choice = check_zone(choice)
	var/list/examination = list("<span class='info'>ø ------------ ø")
	var/deep_examination = advanced || HAS_TRAIT(user, TRAIT_EMPATH)
	if(user == src)
		examination += "<span class='notice'>Let's see how my [parse_zone(choice)] is doing.</span>"
		if(!stat && !silent)
			visible_message("<span class='notice'>[src] examines [p_their()] [parse_zone(choice)].</span>")
	else if(user)
		examination += "<span class='notice'>Let's see how [src]'s [parse_zone(choice)] is doing.</span>"
		if(!user.stat && !silent)
			visible_message("<span class='notice'>[user] examines [src]'s [parse_zone(choice)].</span>")

	var/obj/item/bodypart/examined_part = get_bodypart(choice)
	if(examined_part)
		examination += examined_part.check_for_injuries(user, deep_examination, TRUE)
	else
		examination += "<span class='info'>☼ [capitalize(parse_zone(choice))]: <span class='deadsay'><B>MISSING</B></span></span>"
	examination += "ø ------------ ø</span>"
	if(!silent)
		to_chat(user, examination.Join("\n"))
	return examination

/mob/living/carbon/human/damage_clothes(damage_amount, damage_type = BRUTE, damage_flag = 0, def_zone)
	if(damage_type != BRUTE && damage_type != BURN)
		return
	damage_amount *= 0.5 //0.5 multiplier for balance reason, we don't want clothes to be too easily destroyed
	var/list/torn_items = list()

	//HEAD//
	if(!def_zone || def_zone == BODY_ZONE_HEAD)
		var/obj/item/clothing/head_clothes = null
		if(wear_mask)
			head_clothes = wear_mask
		if(wear_neck)
			head_clothes = wear_neck
		if(head)
			head_clothes = head
		if(head_clothes)
			torn_items += head_clothes

	//CHEST//
	if(!def_zone || def_zone == BODY_ZONE_CHEST)
		var/obj/item/clothing/chest_clothes = null
		if(wear_pants)
			chest_clothes = wear_pants
		if(wear_armor)
			chest_clothes = wear_armor
		if(chest_clothes)
			torn_items += chest_clothes

	//ARMS & HANDS//
	if(!def_zone || def_zone == BODY_ZONE_L_ARM || def_zone == BODY_ZONE_R_ARM)
		var/obj/item/clothing/arm_clothes = null
		if(gloves)
			arm_clothes = gloves
		if(wear_pants && ((wear_pants.body_parts_covered & HANDS) || (wear_pants.body_parts_covered & ARMS)))
			arm_clothes = wear_pants
		if(wear_armor && ((wear_armor.body_parts_covered & HANDS) || (wear_armor.body_parts_covered & ARMS)))
			arm_clothes = wear_armor
		if(arm_clothes)
			torn_items |= arm_clothes

	//LEGS & FEET//
	if(!def_zone || def_zone == BODY_ZONE_L_LEG || def_zone == BODY_ZONE_R_LEG)
		var/obj/item/clothing/leg_clothes = null
		if(shoes)
			leg_clothes = shoes
		if(wear_pants && ((wear_pants.body_parts_covered & FEET) || (wear_pants.body_parts_covered & LEGS)))
			leg_clothes = wear_pants
		if(wear_armor && ((wear_armor.body_parts_covered & FEET) || (wear_armor.body_parts_covered & LEGS)))
			leg_clothes = wear_armor
		if(leg_clothes)
			torn_items |= leg_clothes

	for(var/obj/item/I in torn_items)
		I.take_damage(damage_amount, damage_type, damage_flag, 0)

///Get all the clothing on a specific body part
/mob/living/carbon/human/proc/clothingonpart(obj/item/bodypart/def_zone)
	var/list/covering_part = list()
	var/list/clothing_slots = list(head, wear_mask, wear_wrists, wear_shirt, wear_neck, cloak, wear_armor, wear_pants, backr, backl, gloves, shoes, belt, wear_ring)
	for(var/bp in clothing_slots)
		if(!bp)
			continue
		if(bp && istype(bp , /obj/item/clothing))
			var/obj/item/clothing/C = bp
			if(C.body_parts_covered & def_zone.body_part)
				covering_part += C
	return covering_part

/mob/living/carbon/human/getShock(painkiller_included)
	. = ..()
	if(dna?.species)
		return . * dna?.species.pain_mod
