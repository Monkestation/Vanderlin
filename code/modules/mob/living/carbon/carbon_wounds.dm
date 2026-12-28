/mob/living/carbon/try_remove_embedded_item(mob/user, obj/item/item)
	if(QDELETED(item) || !user.can_perform_action(src, FORBID_TELEKINESIS_REACH))
		return
	var/obj/item/bodypart/limb = item.loc
	if(!istype(limb) || limb.owner != src || !limb.is_object_embedded(item))
		return
	if(user == src)
		user.visible_message(span_warning("[user] attempts to remove [item] from [user.p_their()] [limb.name]."), span_warning("I attempt to remove [item] from my [limb.name]..."))
	else
		user.visible_message(span_warning("[user] attempts to remove [item] from [src]'s [limb.name]."), span_warning("I attempt to remove [item] from [src]'s [limb.name]..."))
	if(!do_after(user, item.embedding.embedded_unsafe_removal_time * item.w_class, src))
		return
	if(QDELETED(item) || QDELETED(limb) || limb.owner != src || !limb.remove_embedded_object(item))
		return
	limb.receive_damage(10)
	if(!QDELETED(item))
		user.put_in_hands(item)
	emote("pain", TRUE)
	playsound(src, 'sound/foley/flesh_rem.ogg', 100, TRUE, -2)
	var/subject = QDELETED(item) ? "something" : item
	if(user == src)
		user.visible_message(span_notice("[user] rips [subject] out of [user.p_their()] [limb.name]!"), span_notice("I successfully remove [subject] from my [limb.name]."))
	else
		user.visible_message(span_notice("[user] rips [subject] out of [src]'s [limb.name]!"), span_notice("I successfully remove [subject] from [src]'s [limb.name]."))

/mob/living/carbon/get_embedded_objects()
	. = ..()
	for(var/obj/item/bodypart/bodypart as anything in bodyparts)
		if(!length(bodypart.embedded_objects))
			continue
		. += bodypart.embedded_objects

/mob/living/carbon/get_wounds()
	. = ..()
	for(var/obj/item/bodypart/bodypart as anything in bodyparts)
		if(!length(bodypart.wounds))
			continue
		. += bodypart.wounds
