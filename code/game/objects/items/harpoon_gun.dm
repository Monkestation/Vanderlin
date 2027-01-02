/datum/looping_sound/harpoon
	mid_sounds = list('sound/zipline_mid.ogg' = 1) // place holder
	volume = 5

/// Fire a projectile from this atom at another atom
/atom/proc/fire_projectile(projectile_type, atom/target, sound, firer)
	if (!isnull(sound))
		playsound(src, sound, vol = 100, vary = TRUE)

	var/turf/startloc = get_turf(src)
	var/obj/projectile/bullet = new projectile_type(startloc)
	bullet.starting = startloc
	bullet.firer = firer || src
	bullet.fired_from = src
	bullet.yo = target.y - startloc.y
	bullet.xo = target.x - startloc.x
	bullet.original = target
	bullet.preparePixelProjectile(target, src)
	bullet.fire()
	return bullet

/obj/item/harpoon_gun
	name = "harpoon gun"
	desc = "Steam powered harpoon gun, lets you fly around, and subdue outlaws."

	icon = 'icons/obj/guns/harpoon.dmi'
	icon_state = "harpoon"

	gripped_intents = list(/datum/intent/mace/smash/heavy, /datum/intent/mace/thrust) //its practically a mace at this size
	possible_item_intents = list(/datum/intent/mace/strike)
	SET_BASE_PIXEL(-16, -16)
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	bigboy = TRUE
	wlength = WLENGTH_LONG
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_HIP
	item_weight = 6 KILOGRAMS

	///is the hook retracted
	var/retracted_hook = TRUE

	///the beam we draw
	var/datum/beam/zipline
	///our user currently ziplining
	var/datum/weakref/harpooner
	///ziplining sound
	var/datum/looping_sound/harpoon/harpoon_sound
	///our stored_launch
	var/atom/stored_launch
	///are we leashed (hit a mob)
	var/leashed = FALSE
	var/datum/component/leash/leash
	var/mob/living/leash_target

/obj/item/harpoon_gun/Initialize(mapload)
	. = ..()
	harpoon_sound = new(src)
	update_appearance(UPDATE_ICON_STATE)

/obj/item/harpoon_gun/apply_components()
	AddComponent(/datum/component/steam_storage, 300, 0, "harpoon_gun")
	AddComponent(/datum/component/two_handed, require_twohands=TRUE)

/obj/item/harpoon_gun/Destroy()
	leash_target = null
	if(leash)
		QDEL_NULL(leash)
	if(harpoon_sound)
		QDEL_NULL(harpoon_sound)
	if(zipline)
		QDEL_NULL(zipline)
	return ..()

/obj/item/harpoon_gun/afterattack(atom/target, mob/living/user, proximity, list/modifiers)
	. = ..()

	if(isgroundlessturf(target))
		return

	if(target == user || !retracted_hook)
		return

	if(get_dist(user, target) > 9)
		return

	var/turf/attacked_atom = get_turf(target)
	if(isnull(attacked_atom))
		return

	var/list/turf_list = (getline(user, attacked_atom) - get_turf(src))
	for(var/turf/singular_turf as anything in turf_list)
		if(!singular_turf.is_blocked_turf())
			continue
		attacked_atom = singular_turf
		break

	if(user.CanReach(attacked_atom))
		return

	if(!SEND_SIGNAL(src, COMSIG_ATOM_STEAM_USE, 50, "harpoon_gun"))
		return
	. |= TRUE

	var/atom/bullet = fire_projectile(/obj/projectile/grapple_hook, attacked_atom, 'sound/zipline_fire.ogg')
	zipline = user.Beam(bullet, icon_state = "chain", max_distance = 9, time = INFINITY)
	retracted_hook = FALSE
	RegisterSignal(bullet, COMSIG_PROJECTILE_SELF_ON_HIT, PROC_REF(on_grapple_hit))
	RegisterSignal(bullet, COMSIG_PREQDELETED, PROC_REF(on_grapple_fail))
	harpooner = WEAKREF(user)
	update_appearance(UPDATE_ICON_STATE)



/obj/item/harpoon_gun/proc/setup_leash(mob/living/target, mob/firer)
	leash = target.AddComponent(/datum/component/leash, src, 5, null, null, "chain", 'icons/effects/beam.dmi', FALSE)
	if(QDELETED(leash))
		cancel_hook()
		return
	RegisterSignal(leash, COMSIG_QDELETING, PROC_REF(on_leash_removed))
	RegisterSignal(target, COMSIG_LEASH_PATH_COMPLETE, PROC_REF(on_reel_complete))
	leashed = TRUE
	leash_target = target

	RegisterSignal(target, COMSIG_ATOM_EXAMINE, PROC_REF(leashed_examine))
	if(istype(firer))
		target.apply_damage(15, BRUTE, firer.zone_selected, damage_type = BCLASS_PIERCE)
	else
		target.apply_damage(15, BRUTE, BODY_ZONE_CHEST, damage_type = BCLASS_PIERCE)

/obj/item/harpoon_gun/proc/leashed_examine(datum/source, mob/user, list/examine_list)
	examine_list += "<a href='byond://?src=[REF(src)];pull_harpoon=1'>embedded harpoon</a>"

/obj/item/harpoon_gun/Topic(href, href_list)
	. = ..()
	if(href_list["pull_harpoon"])
		if(leash_target != usr)
			return
		var/datum/component/leash/embedded = leash
		leash_target.visible_message(span_danger("[leash_target] starts to remove the harpoon embedded in them!"), span_danger("You start to remove the harpoon embedded in you!"))
		if(!do_after(leash_target, 5 SECONDS, src))
			return
		if(leash == embedded && leash_target == usr)
			qdel(leash)

/obj/item/harpoon_gun/proc/reel()
	if(QDELETED(leash))
		return
	leash.set_distance(max(1, leash.distance - 1))
	on_reel_complete()

/obj/item/harpoon_gun/proc/on_reel_complete()
	SIGNAL_HANDLER
	if(!QDELETED(leash) && leash.distance == 1 && get_dist(get_turf(src), get_turf(leash_target)) <= 1)
		qdel(leash)

/obj/item/harpoon_gun/proc/on_leash_removed()
	SIGNAL_HANDLER
	leash = null
	leashed = FALSE
	if(leash_target)
		UnregisterSignal(leash_target, list(COMSIG_ATOM_EXAMINE, COMSIG_LEASH_PATH_COMPLETE))
	leash_target = null
	if(!QDELETED(src))
		cancel_hook()

/obj/item/harpoon_gun/proc/on_grapple_hit(datum/source, atom/movable/firer, atom/target, Angle)
	SIGNAL_HANDLER
	UnregisterSignal(source, list(COMSIG_PROJECTILE_SELF_ON_HIT, COMSIG_PREQDELETED))
	var/list/seed = zipline?.get_last_geometry()
	QDEL_NULL(zipline)
	var/mob/living/user = harpooner?.resolve()
	if(isnull(user) || isnull(target))
		cancel_hook()
		return

	if(ismob(target))
		setup_leash(target, firer)
		return

	zipline = user.Beam(target, icon_state = "chain", max_distance = 9, time = INFINITY, glide_seed = seed, glide_time = world.tick_lag)
	RegisterSignal(zipline, COMSIG_PREQDELETED, PROC_REF(on_zipline_break))
	RegisterSignal(user, COMSIG_MOVABLE_MOVED, PROC_REF(determine_distance))
	RegisterSignal(user, COMSIG_MOVABLE_PRE_THROW, PROC_REF(apply_throw_traits))
	stored_launch = target

/obj/item/harpoon_gun/attack_hand_secondary(mob/user, list/modifiers)
	. = ..()
	if(. == SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN)
		return
	if(leashed)
		var/datum/component/leash/retracting = leash
		user.visible_message(span_danger("[user] starts to retract [src]."), span_danger("You start to retract [src]."))
		if(!do_after(user, 2.5 SECONDS, src) || leash != retracting)
			return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN
		qdel(leash)
		return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

/obj/item/harpoon_gun/attack_self(mob/user, list/modifiers)
	. = ..()
	if(leashed)
		var/datum/component/leash/reeling = leash
		user.visible_message(span_danger("[user] starts to reel in [src]."), span_danger("You start to reel in [src]."))
		if(!do_after(user, 2.5 SECONDS, src) || leash != reeling)
			return
		reel()

	else
		launch_user(stored_launch)
		stored_launch = null

/obj/item/harpoon_gun/proc/on_grapple_fail(datum/source)
	SIGNAL_HANDLER
	cancel_hook()

/obj/item/harpoon_gun/proc/on_zipline_break(datum/source)
	SIGNAL_HANDLER
	zipline = null
	cancel_hook()


/obj/item/harpoon_gun/proc/determine_distance(atom/movable/source)
	SIGNAL_HANDLER

	if(isnull(zipline))
		return
	var/atom/target = zipline.target
	if(isnull(target))
		return
	if(get_dist(source, target) > zipline.max_distance)
		cancel_hook()

/obj/item/harpoon_gun/proc/apply_throw_traits(mob/living/source, list/arguements)
	SIGNAL_HANDLER
	var/atom/target_atom = arguements[1]
	if(isnull(target_atom))
		return
	var/dir_to_turn = get_angle(source, target_atom)
	if(dir_to_turn > 175 && dir_to_turn < 190)
		dir_to_turn = 0

/obj/item/harpoon_gun/proc/launch_user(atom/target_atom)
	var/mob/living/my_user = harpooner?.resolve()
	if(isnull(my_user) || isnull(target_atom) || my_user.buckled)
		cancel_hook()
		return
	harpoon_sound.start()
	RegisterSignal(my_user, COMSIG_MOVABLE_IMPACT, PROC_REF(strike_target))
	my_user.throw_at(target = target_atom, range = 9, speed = 0.5, spin = FALSE, callback = CALLBACK(src, PROC_REF(post_land)))

/obj/item/harpoon_gun/proc/strike_target(mob/living/source, mob/living/victim, datum/thrownthing/throwingdatum)
	SIGNAL_HANDLER

	if(!istype(victim))
		return

	victim.apply_damage(20, damage_type = BCLASS_PIERCE)
	var/turf/target_turf = get_ranged_target_turf(victim, source.dir, 3)
	if(isnull(target_turf))
		return
	victim.throw_at(target = target_turf, speed = 1, spin = TRUE, range = 3)


/obj/item/harpoon_gun/proc/post_land()
	cancel_hook()

/obj/item/harpoon_gun/proc/cancel_hook()
	var/atom/my_zipliner = harpooner?.resolve()
	if(!isnull(my_zipliner))
		UnregisterSignal(my_zipliner, list(COMSIG_MOVABLE_IMPACT, COMSIG_MOVABLE_MOVED, COMSIG_MOVABLE_PRE_THROW))
	QDEL_NULL(zipline)
	harpooner = null
	retracted_hook = TRUE
	harpoon_sound.stop()
	update_appearance(UPDATE_ICON_STATE)

/obj/item/harpoon_gun/update_icon_state()
	. = ..()
	if(retracted_hook)
		icon_state = "[initial(icon_state)]_extended"
	else
		icon_state = initial(icon_state)

/obj/projectile/grapple_hook
	name = "grapple hook"
	icon = 'icons/obj/guns/harpoon.dmi'
	icon_state = "grapple_gun_hook"
	damage = 0
	range = 9
	speed = 0.7
	hitsound = 'sound/zipline_hit.ogg'
