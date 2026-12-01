/obj/item/clothing/face/goggles
	name = "goggles"
	icon_state = "artigoggles"
	desc = "Protective goggles with green lenses. Perfect for staring into fires. A button on top turns on redstone vision."
	resistance_flags = FIRE_PROOF
	slot_flags = list(ITEM_SLOT_HEAD, ITEM_SLOT_MASK)
	body_parts_covered = EYES
	toggle_icon_state = TRUE
	adjustable = CAN_CADJUST
	item_weight = 95 GRAMS
	var/cooldown_time = 0
	var/recharge_time = 10 SECONDS

/obj/item/clothing/face/goggles/examine(mob/user)
	. = ..()
	if(world.time < cooldown_time + recharge_time)
		. += span_danger("The goggles are on cooldown for [(cooldown_time + recharge_time - world.time)/10] seconds.")
		return

/obj/item/clothing/face/goggles/get_mechanics_examine(mob/user)
	. = ..()
	. += span_notice("Middle click to scan the area for hidden redstone objects.")

/obj/item/clothing/face/goggles/AdjustClothes(mob/user)
	if(loc == user)
		if(adjustable == CAN_CADJUST)
			adjustable = CADJUSTED
			if(toggle_icon_state)
				icon_state = "[initial(icon_state)]_t"
			flags_inv = null
			body_parts_covered = EYES
			REMOVE_TRAIT(user, TRAIT_ENGINEERING_GOGGLES, "[ref(src)]")
			if(ishuman(user))
				var/mob/living/carbon/H = user
				H.update_inv_wear_mask()
				H.update_inv_head()
		else if(adjustable == CADJUSTED)
			ResetAdjust(user)
			ADD_TRAIT(user, TRAIT_ENGINEERING_GOGGLES, "[ref(src)]")
			if(user)
				if(ishuman(user))
					var/mob/living/carbon/H = user
					H.update_inv_wear_mask()
					H.update_inv_head()
		user.regenerate_clothes()

/obj/item/clothing/face/goggles/dropped(mob/user)
	. = ..()
	REMOVE_TRAIT(user, TRAIT_ENGINEERING_GOGGLES, "[ref(src)]")

/obj/item/clothing/face/goggles/equipped(mob/user, slot)
	. = ..()
	if(slot & ITEM_SLOT_MASK)
		if(adjustable == CAN_CADJUST)
			ADD_TRAIT(user, TRAIT_ENGINEERING_GOGGLES, "[ref(src)]")

/obj/item/clothing/face/goggles/MiddleClick(mob/living/user, list/modifiers)
	. = ..()
	if(world.time < cooldown_time + recharge_time)
		to_chat(user, span_danger("The goggles are recharging."))
		return
	if(loc == user && HAS_TRAIT(user, TRAIT_ENGINEERING_GOGGLES))
		redstone_scan(user)
		playsound(src, 'sound/items/night_vision_on.ogg', 30)
		cooldown_time = world.time


/obj/item/clothing/face/goggles/proc/redstone_scan(mob/viewer, flick_time = 10 SECONDS, distance = 12)
	if(!ismob(viewer) || !viewer.client)
		return
	var/list/t_ray_images = list()
	for(var/obj/O in orange(distance, viewer) )
		if(HAS_TRAIT(O, TRAIT_REDSTONE))
			var/image/I = new(loc = get_turf(O))
			var/mutable_appearance/MA = new(O)
			MA.alpha = 200
			MA.dir = O.dir
			MA.plane = SEETHROUGH_PLANE
			I.appearance = MA
			t_ray_images += I
	if(t_ray_images.len)
		flick_overlay(t_ray_images, list(viewer.client), flick_time)
