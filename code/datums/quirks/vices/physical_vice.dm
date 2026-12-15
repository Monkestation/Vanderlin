/datum/status_effect/debuff/badvision
	id = "badvision"
	alert_type = null
	effectedstats = list(STAT_PERCEPTION = -10, STAT_SPEED = -2, STAT_FORTUNE = -5)
	duration = 5 SECONDS

/datum/quirk/vice/bad_sight
	name = "Poor Vision"
	desc = "I need spectacles to see normally from my years spent reading books."
	point_value = 2

/datum/quirk/vice/bad_sight/on_spawn()
	if(!ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	owner.adjust_skill_level(/datum/attribute/skill/educated/reading, 10)

	H.put_in_hands(new /obj/item/clothing/face/spectacles())
	H.become_nearsighted(type)
	return ..()

/datum/quirk/vice/bad_sight/on_remove()
	if(owner)
		owner.cure_nearsighted(type)
		owner.remove_status_effect(/datum/status_effect/debuff/badvision)
	. = ..()

/datum/quirk/vice/bad_sight/on_life(mob/living/user)
	if(!ishuman(user))
		return
	if(user.is_nearsighted_currently())
		user.apply_status_effect(/datum/status_effect/debuff/badvision)

/datum/quirk/vice/cyclops_right
	name = "Cyclops (R)"
	desc = "I lost my right eye long ago. But it made me great at noticing things."
	point_value = 2
	traits_to_add = list(TRAIT_CYCLOPS_RIGHT)

/datum/quirk/vice/cyclops_right/on_spawn()
	if(!ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	H.put_in_hands(new /obj/item/clothing/face/eyepatch())
	H.update_fov_angles()
	return ..()

/datum/quirk/vice/cyclops_left
	name = "Cyclops (L)"
	desc = "I lost my left eye long ago. But it made me great at noticing things."
	point_value = 2
	traits_to_add = list(TRAIT_CYCLOPS_LEFT)

/datum/quirk/vice/cyclops_left/on_spawn()
	if(!ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	H.put_in_hands(new /obj/item/clothing/face/eyepatch/left())
	H.update_fov_angles()
	return ..()

/datum/quirk/vice/tongueless
	name = "Tongueless"
	desc = "I said one word too many to a noble, they cut out my tongue. (Being mute is not an excuse to forego roleplay. Use of custom emotes is recommended.)"
	point_value = 4

/datum/quirk/vice/tongueless/on_spawn()
	if(!ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/obj/item/bodypart/head/head = H.get_bodypart(BODY_ZONE_HEAD)
	head?.add_wound(/datum/wound/facial/tongue/permanent)
	return ..()

/datum/quirk/vice/mute
	name = "Mute"
	desc = "I am entirely unable to speak, and must rely on gestures or writing to communicate. (Being mute is not an excuse to forego roleplay. Use of custom emotes is recommended. This quirk may inhibit spellcasting.)"
	point_value = 6
	incompatible_quirks = list(
		/datum/quirk/vice/tongueless
	)
	traits_to_add = list(TRAIT_MUTE)

/datum/quirk/vice/wooden_arm_right
	name = "Wooden Arm (R)"
	desc = "I lost my right arm long ago, but the wooden arm doesn't bleed as much."
	point_value = 3

/datum/quirk/vice/wooden_arm_right/on_spawn()
	if(!ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/obj/item/bodypart/O = H.get_bodypart(BODY_ZONE_R_ARM)
	if(O)
		O.drop_limb()
		qdel(O)
	var/obj/item/bodypart/r_arm/prosthetic/wood/L = new()
	L.attach_limb(H)
	return ..()

/datum/quirk/vice/wooden_arm_left
	name = "Wooden Arm (L)"
	desc = "I lost my left arm long ago, but the wooden arm doesn't bleed as much."
	point_value = 3

/datum/quirk/vice/wooden_arm_left/on_spawn()
	if(!ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/obj/item/bodypart/O = H.get_bodypart(BODY_ZONE_L_ARM)
	if(O)
		O.drop_limb()
		qdel(O)
	var/obj/item/bodypart/l_arm/prosthetic/wood/L = new()
	L.attach_limb(H)
	return ..()

/datum/quirk/vice/leprosy
	name = "Leprosy"
	desc = "Become a leper. You will be hated, you will be shunned, you will bleed and you will be weak."
	point_value = 8
	traits_to_add = list(TRAIT_LEPROSY, TRAIT_NOPAIN)

/datum/quirk/vice/leprosy/on_spawn()
	if(!ishuman(owner))
		return

	var/mob/living/carbon/human/H = owner

	// Equip iron mask - remove existing mask if present
	if(H.wear_mask)
		var/type = H.wear_mask.type
		QDEL_NULL(H.wear_mask)
		H.put_in_hands(new type(get_turf(H)))

	H.equip_to_slot_or_del(new /obj/item/clothing/face/facemask(H), ITEM_SLOT_MASK)
	return ..()

/datum/quirk/vice/leprosy/on_remove()
	if(!ishuman(owner))
		return
	return ..()

/datum/quirk/vice/crippled_arm
	name = "Missing Arm"
	desc = "You're missing an arm. It was lost in an accident or battle, and the stump is too damaged for anything but prosthetics."
	point_value = 5
	customization_label = "Choose Missing Arm"
	incompatible_quirks = list(
		/datum/quirk/vice/wooden_arm_right,
		/datum/quirk/vice/wooden_arm_left,
	)
	customization_options = list(
		BODY_ZONE_L_ARM,
		BODY_ZONE_R_ARM,
	)

/datum/quirk/vice/crippled_arm/on_spawn()
	if(!ishuman(owner))
		return
	if(!customization_value)
		customization_value = BODY_ZONE_L_ARM

	addtimer(CALLBACK(src, PROC_REF(remove_limb)), 0.5 SECONDS)
	return ..()

/datum/quirk/vice/crippled_arm/proc/remove_limb()
	if(!ishuman(owner))
		return

	var/mob/living/carbon/human/H = owner
	var/obj/item/bodypart/limb_to_remove = H.get_bodypart(customization_value)

	if(limb_to_remove)
		limb_to_remove.drop_limb()
		qdel(limb_to_remove)

/datum/quirk/vice/crippled_arm/get_option_name(option)
	switch(option)
		if(BODY_ZONE_L_ARM)
			return "Left Arm"
		if(BODY_ZONE_R_ARM)
			return "Right Arm"
	return "[option]"

/datum/quirk/vice/crippled_leg
	name = "Missing Leg"
	desc = "You're missing a leg. It was lost in an accident or battle, and the stump is too damaged for anything but prosthetics."
	point_value = 5
	customization_label = "Choose Missing Leg"
	customization_options = list(
		BODY_ZONE_L_LEG,
		BODY_ZONE_R_LEG
	)

/datum/quirk/vice/crippled_leg/on_spawn()
	if(!ishuman(owner))
		return
	if(!customization_value)
		customization_value = BODY_ZONE_L_ARM

	addtimer(CALLBACK(src, PROC_REF(remove_limb)), 0.5 SECONDS)
	return ..()

/datum/quirk/vice/crippled_leg/proc/remove_limb()
	if(!ishuman(owner))
		return

	var/mob/living/carbon/human/H = owner
	var/obj/item/bodypart/limb_to_remove = H.get_bodypart(customization_value)

	if(limb_to_remove)
		limb_to_remove.drop_limb()
		qdel(limb_to_remove)

/datum/quirk/vice/crippled_leg/get_option_name(option)
	switch(option)
		if(BODY_ZONE_L_LEG)
			return "Left Leg"
		if(BODY_ZONE_R_LEG)
			return "Right Leg"
	return "[option]"

/datum/quirk/vice/tainted_soul
	name = "Tainted Soul"
	desc = "You had an unfortunate run-in with a monster. A goblin saved you, but you've never felt the same since."
	point_value = 2
	blocked_species = list(
		/datum/species/kobold,
		/datum/species/demihuman,
		/datum/species/rakshari,
		/datum/species/rousman,
		/datum/species/goblin,
		/datum/species/orc,
	)
	incompatible_quirks = list(
		/datum/quirk/vice/luxless
	)
	traits_to_add = list(TRAIT_TAINTED_LUX)

/datum/quirk/vice/rough_start
	name = "Rough Start"
	desc = "You begin your journey drunk, drugged, beaten, with broken legs, and spawn somewhere random in the forest."
	point_value = 4
	apply_order = 10000 ///this should always be first tbh
	incompatible_quirks = list(
		/datum/quirk/vice/lost_keys,
		/datum/quirk/boon/always_prepared,
	)
	preview_render = FALSE

/datum/quirk/vice/rough_start/on_spawn()
	if(!owner || !ishuman(owner))
		return

	var/mob/living/carbon/human/H = owner
	if(H.reagents)
		H.reagents.add_reagent(/datum/reagent/consumable/ethanol, 15)

	if(H.reagents)
		H.reagents.add_reagent(/datum/reagent/drug/space_drugs, 15)

	for(var/i = 1 to 4)
		H.adjustBruteLoss(rand(9, 14), damage_type = BCLASS_BLUNT)
	var/obj/item/bodypart/l_leg/left = H.get_bodypart(BODY_ZONE_L_LEG)
	var/obj/item/bodypart/r_leg/right = H.get_bodypart(BODY_ZONE_R_LEG)

	if(left)
		var/datum/wound/fracture/F = left.add_wound(/datum/wound/fracture)
		if(F)
			F.whp = 10
	if(right)
		var/datum/wound/fracture/F = right.add_wound(/datum/wound/fracture)
		if(F)
			F.whp = 10

	var/list/spawn_points = list()
	for(var/obj/effect/landmark/start/outsider/L in GLOB.latejoin_landmarks)
		spawn_points += get_turf(L)

	if(length(spawn_points))
		var/turf/spawn_turf = pick(spawn_points)
		H.forceMove(spawn_turf)
	else
		for(var/obj/effect/landmark/start/L in GLOB.latejoin_landmarks)
			spawn_points += get_turf(L)
		if(length(spawn_points))
			H.forceMove(pick(spawn_points))

	to_chat(H, span_danger("You awaken battered and broken in an unfamiliar place..."))
	return ..()

/datum/quirk/vice/lost_keys
	name = "Lost Keys"
	desc = "You've lost your keys! They're somewhere nearby, and you spawn at a vagrant location."
	point_value = 1
	incompatible_quirks = list(
		/datum/quirk/vice/rough_start,
	)
	preview_render = FALSE

/datum/quirk/vice/lost_keys/on_spawn()
	if(!owner || !ishuman(owner))
		return

	var/mob/living/carbon/human/H = owner

	// Move owner to vagrant spawn first
	var/list/vagrant_spawns = list()
	for(var/obj/effect/landmark/start/vagrant/V in GLOB.roundstart_landmarks)
		vagrant_spawns += get_turf(V)

	if(length(vagrant_spawns))
		H.forceMove(pick(vagrant_spawns))

	to_chat(H, span_warning("Where did I leave my keys?"))
	return ..()

/datum/quirk/vice/lost_keys/after_job_spawn(datum/job/job)
	if(!owner || !ishuman(owner))
		return

	var/mob/living/carbon/human/H = owner

	// Find all keys on the player
	var/list/found_keys = list()
	for(var/obj/item/key/K in H.get_all_contents())
		found_keys += K

	if(!length(found_keys))
		return

	// Move keys to random nearby location
	var/list/nearby_turfs = list()
	for(var/turf/T in range(20, H))
		if(T.density || isgroundlessturf(T))
			continue
		nearby_turfs += T

	if(length(nearby_turfs))
		for(var/obj/item/key/K in found_keys)
			var/turf/key_location = pick(nearby_turfs)
			K.forceMove(key_location)
	return ..()

/datum/quirk/vice/nightmares
	name = "Nitemares"
	desc = "You suffer from terrible nitemares. You gain stress from sleep, scream in your sleep, and take longer to sleep."
	point_value = 1
	COOLDOWN_DECLARE(next_scream)
	var/comforted = FALSE

/datum/quirk/vice/nightmares/on_examined(mob/user, list/P, list/examine_contents)
	if(HAS_TRAIT(user, TRAIT_RECOGNIZE_ADDICTS))
		LAZYADDASSOCLIST(examine_contents, EXAMINE_SECT_PREGEAR, SPAN_GOD_BAOTHA("Nitemares..."))

/datum/quirk/vice/nightmares/on_spawn()
	if(!owner)
		return
	START_PROCESSING(SSobj, src)
	return ..()

/datum/quirk/vice/nightmares/process()
	if(!owner)
		return
	if(owner.stat == UNCONSCIOUS && owner.IsSleeping())
		if(owner.has_stress_type(/datum/stress_event/hug))
			comforted = TRUE

		if(COOLDOWN_FINISHED(src, next_scream))
			COOLDOWN_START(src, next_scream, rand(30 SECONDS, 60 SECONDS))
			if(comforted)
				to_chat(owner, span_green("I was comforted, so nitemares are not so vivid this time..."))
			else
				owner.emote("scream", forced = TRUE)
	else
		comforted = FALSE

/datum/quirk/vice/nightmares/on_remove()
	STOP_PROCESSING(SSobj, src)
	return ..()

/datum/stress_event/darkness
	stress_change = 2
	desc = span_red("I can't see! The darkness is terrifying!")
	timer = 1 MINUTES

/datum/quirk/vice/fear_darkness
	name = "Fear of Darkness"
	desc = "The dark terrifies you. Without light, you panic and lose control."
	point_value = 3
	var/in_darkness = FALSE
	var/next_panic = 0

/datum/quirk/vice/fear_darkness/on_examined(mob/user, list/P, list/examine_contents)
	if(HAS_TRAIT(user, TRAIT_RECOGNIZE_ADDICTS))
		LAZYADDASSOCLIST(examine_contents, EXAMINE_SECT_PREGEAR, SPAN_GOD_BAOTHA("Scared of the Dark..."))

/datum/quirk/vice/fear_darkness/on_life(mob/living/user)
	if(!owner)
		return

	var/turf/T = get_turf(owner)
	var/light_amount = T?.get_lumcount() || 0

	var/outside = T.can_see_sky()

	var/dark = FALSE
	if(outside)
		if(light_amount < 0.15 && GLOB.tod == NIGHT)
			dark = TRUE
	else if(light_amount < 0.15)
		dark = TRUE

	if(dark)
		if(!in_darkness)
			in_darkness = TRUE
			to_chat(owner, span_userdanger("THE DARKNESS! I CAN'T SEE!"))
			owner.add_stress(/datum/stress_event/darkness)

		if(world.time >= next_panic)
			next_panic = world.time + 8 SECONDS
			owner.emote("scream")
			var/move_dir = pick(GLOB.cardinals)
			step(owner, move_dir)

			owner.add_stress(/datum/stress_event/darkness)
	else
		if(in_darkness)
			in_darkness = FALSE
			to_chat(owner, span_notice("Finally, light! I can breathe again..."))

/datum/quirk/vice/missing_teeth
	name = "Missing Teeth"
	desc = "Years of brawling, bad luck, or bad hygiene have cost you several teeth. You lisp noticeably."
	point_value = 2

/datum/quirk/vice/missing_teeth/on_spawn()
	if(!ishuman(owner))
		return
	var/mob/living/carbon/human/H = owner
	var/obj/item/bodypart/mouth/jaw = H.get_bodypart(BODY_ZONE_PRECISE_MOUTH)
	if(!jaw)
		return
	var/to_remove = rand(6, 8)
	jaw.remove_teeth(to_remove)
	to_chat(H, span_warning("You run your tongue across the gaps where your teeth used to be."))
	return ..()

/datum/attribute_holder/sheet/job/weak_quirk
	raw_attribute_list = list(
		STAT_STRENGTH = -1,
		STAT_CONSTITUTION = -1
	)

/datum/quirk/vice/weak
	name = "Weak"
	desc = "You are simply weaker than your akins. You get -1 to Strength and -1 to Constitution."
	point_value = 1

/datum/quirk/vice/weak/on_spawn()
	if(!ishuman(owner))
		return
	owner.attributes?.add_sheet(/datum/attribute_holder/sheet/job/weak_quirk)
	return ..()

/datum/quirk/vice/weak/on_remove()
	if(!ishuman(owner))
		return
	owner.attributes?.subtract_sheet(/datum/attribute_holder/sheet/job/weak_quirk)
	return ..()

/datum/attribute_holder/sheet/job/frail_quirk
	raw_attribute_list = list(
		STAT_CONSTITUTION = -1,
		STAT_STRENGTH = -1
	)

/datum/quirk/vice/frail
	name = "Frail"
	desc = "Due injury, genetics or just any other reason, you are frailer than other people. You get -1 to Constitution and -1 to Strength."
	point_value = 1

/datum/quirk/vice/frail/on_spawn()
	if(!ishuman(owner))
		return
	owner.attributes?.add_sheet(/datum/attribute_holder/sheet/job/frail_quirk)
	return ..()

/datum/quirk/vice/frail/on_remove()
	if(!ishuman(owner))
		return
	owner.attributes?.subtract_sheet(/datum/attribute_holder/sheet/job/frail_quirk)
	return ..()

/datum/attribute_holder/sheet/job/blindness_quirk
	raw_attribute_list = list(
		STAT_PERCEPTION = -12,
		STAT_SPEED = -3,
		STAT_FORTUNE = -3
	)

/datum/quirk/vice/blindness
	name = "Blindness"
	desc = "You're blind! You were born that way, or lost your sight somehow!"
	point_value = 10
	traits_to_add = list(TRAIT_DARKVISION)
	traits_to_add = list(TRAIT_UNDODGING)
	incompatible_quirks = list(/datum/quirk/vice/cyclops_left, /datum/quirk/vice/cyclops_right, /datum/quirk/vice/bad_sight)

/datum/quirk/vice/blindness/on_spawn()
	owner.apply_status_effect(/datum/status_effect/grouped/blindness/special, type)
	owner.attributes?.add_sheet(/datum/attribute_holder/sheet/job/blindness_quirk)
	return ..()

/datum/quirk/vice/blindness/after_job_spawn(datum/job/job)
	. = ..()
	if(!istype(job, /datum/job/advclass/combat/monk))
		return
	owner.add_traits(list(TRAIT_BLINDFIGHTING), "[type]")

/datum/quirk/vice/blindness/on_remove()
	if(owner)
		owner.remove_status_effect(/datum/status_effect/grouped/blindness/special, type)
		owner.attributes?.subtract_sheet(/datum/attribute_holder/sheet/job/blindness_quirk)
	return ..()
