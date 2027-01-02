/// Keeps the parent within the distance of its owner as naturally as possible,
/// but teleporting if necessary.
/datum/component/leash
	/// The owner of the leash. If this is qdeleted, the leash is as well.
	var/atom/movable/owner

	/// The maximum distance you can move from your owner
	var/distance

	/// The object type to create on the old turf when forcibly teleporting out
	var/force_teleport_out_effect

	/// The object type to create on the new turf when forcibly teleporting out
	var/force_teleport_in_effect

	var/beam_icon_state
	var/beam_icon
	var/force_teleports
	var/datum/callback/break_callback
	var/duration

	var/datum/beam/tether
	VAR_PRIVATE
		path_revision = 0
		performing_path_move = FALSE

/datum/component/leash/Initialize(
	atom/movable/owner,
	distance = 3,
	force_teleport_out_effect,
	force_teleport_in_effect,
	beam_icon_state,
	beam_icon,
	force_teleports = TRUE,
	break_callback,
	duration,
)
	. = ..()

	if (!ismovable(parent))
		stack_trace("Parent must be a movable")
		return COMPONENT_INCOMPATIBLE

	if (!ismovable(owner))
		stack_trace("[owner] (owner) is not a movable")
		return COMPONENT_INCOMPATIBLE

	if (!isnum(distance) || distance < 0)
		stack_trace("[distance] (distance) must be a number")
		return COMPONENT_INCOMPATIBLE

	if (!isnull(force_teleport_out_effect) && !ispath(force_teleport_out_effect))
		stack_trace("force_teleport_out_effect must be null or a path, not [force_teleport_out_effect]")
		return COMPONENT_INCOMPATIBLE

	if (!isnull(force_teleport_in_effect) && !ispath(force_teleport_in_effect))
		stack_trace("force_teleport_in_effect must be null or a path, not [force_teleport_in_effect]")
		return COMPONENT_INCOMPATIBLE

	src.owner = owner
	src.distance = distance
	src.force_teleport_out_effect = force_teleport_out_effect
	src.force_teleport_in_effect = force_teleport_in_effect
	src.beam_icon_state = beam_icon_state
	src.beam_icon = beam_icon
	src.force_teleports = force_teleports
	src.break_callback = break_callback
	src.duration = duration

	RegisterSignal(owner, COMSIG_QDELETING, PROC_REF(remove_leash))

	var/static/list/container_connections = list(
		COMSIG_MOVABLE_MOVED = PROC_REF(on_moved),
	)

	AddComponent(/datum/component/connect_containers, owner, container_connections)
	RegisterSignal(owner, COMSIG_MOVABLE_MOVED, PROC_REF(on_moved))
	RegisterSignal(parent, COMSIG_MOVABLE_MOVED, PROC_REF(on_moved))
	RegisterSignal(parent, COMSIG_MOVABLE_PRE_MOVE, PROC_REF(on_parent_pre_move))

	if(isnum(duration) && duration > 0)
		addtimer(CALLBACK(src, PROC_REF(remove_leash)), duration)

	check_distance()

/datum/component/leash/UnregisterFromParent()
	. = ..()
	UnregisterSignal(parent, list(COMSIG_MOVABLE_MOVED, COMSIG_MOVABLE_PRE_MOVE))
	UnregisterSignal(owner, list(COMSIG_MOVABLE_MOVED, COMSIG_QDELETING))

/datum/component/leash/Destroy()
	owner = null
	break_callback = null
	QDEL_NULL(tether)
	return ..()

/datum/component/leash/proc/set_distance(distance)
	ASSERT(isnum(distance) && distance >= 0)
	src.distance = distance
	check_distance()

/datum/component/leash/proc/remove_leash()
	SIGNAL_HANDLER
	PRIVATE_PROC(TRUE)

	var/datum/callback/on_break = break_callback
	break_callback = null
	on_break?.Invoke()
	if(!QDELETED(src))
		qdel(src)

/datum/component/leash/proc/on_moved(atom/movable/source)
	SIGNAL_HANDLER
	PRIVATE_PROC(TRUE)

	if(!performing_path_move || source != parent)
		check_distance(beam_glide_time(source))

/datum/component/leash/proc/on_parent_pre_move(atom/movable/source, atom/new_location)
	SIGNAL_HANDLER
	PRIVATE_PROC(TRUE)

	if (performing_path_move)
		return NONE

	var/turf/destination = get_turf(new_location)
	var/turf/anchor = get_turf(owner)
	if(!destination || !anchor)
		return NONE
	if(destination.z == anchor.z)
		var/new_distance = get_dist(destination, anchor)
		// Allow a stranded target to walk back while a pull is pending.
		if(new_distance <= distance || new_distance < get_dist(get_turf(source), anchor))
			return NONE

	if(ismob(source))
		to_chat(source, span_warning("The tether pulls taut!"))
	return COMPONENT_MOVABLE_BLOCK_PRE_MOVE

/// The anchor can be a harpoon gun in a hand or an artifact inside a container.
/datum/component/leash/proc/update_tether(glide_time)
	PRIVATE_PROC(TRUE)
	if(!beam_icon || !beam_icon_state)
		return
	var/atom/movable/anchor = get_atom_on_turf(owner)
	var/atom/movable/attached = parent
	if(!QDELETED(tether) && tether.target == anchor)
		return
	var/list/seed = tether?.get_last_geometry()
	QDEL_NULL(tether)
	tether = new /datum/beam/leash(attached, anchor, beam_icon, beam_icon_state, time = INFINITY, max_distance = max(10, distance + 2), render_on_z_levels = FALSE, override_origin_pixel_x = 0, override_origin_pixel_y = 0, override_target_pixel_x = 0, override_target_pixel_y = 0)
	tether.inherit_glide(seed, glide_time)
	tether.Start()

/// Client movement can set the final glide speed after COMSIG_MOVABLE_MOVED.
/datum/beam/leash
	stretch_to_endpoints = TRUE
	var/atom/movable/last_mover
	var/turf/step_start
	var/step_tick = -1

/datum/beam/leash/Start()
	. = ..()
	if(QDELETED(src))
		return
	RegisterSignal(origin, COMSIG_MOVABLE_UPDATE_GLIDE_SIZE, PROC_REF(sync_glide))
	if(target != origin)
		RegisterSignal(target, COMSIG_MOVABLE_UPDATE_GLIDE_SIZE, PROC_REF(sync_glide))

/datum/beam/leash/Destroy()
	UnregisterSignal(origin, COMSIG_MOVABLE_UPDATE_GLIDE_SIZE)
	UnregisterSignal(target, COMSIG_MOVABLE_UPDATE_GLIDE_SIZE)
	last_mover = null
	step_start = null
	return ..()

/datum/beam/leash/redrawing(atom/movable/mover, atom/oldloc, direction)
	SIGNAL_HANDLER
	if(QDELETED(origin) || QDELETED(target) || get_dist(origin, target) >= max_distance)
		qdel(src)
		return
	// Both cardinal halves of a diagonal arrive in the same server tick.
	if(step_tick != world.time || last_mover != mover)
		step_start = get_turf(oldloc)
		step_tick = world.time
		last_mover = mover
	Draw(step_duration(mover, mover.glide_size))

/datum/beam/leash/proc/step_duration(atom/movable/mover, speed)
	var/turf/end = get_turf(mover)
	if(!step_start || !end || step_start.z != end.z || get_dist(step_start, end) > 1 || speed <= 0 || mover.animate_movement == NO_STEPS)
		return 0
	// Draw() resumes at the visible frame. Only the current step determines
	// its duration, so an interrupted animation cannot build up a backlog.
	var/pixels = ICON_SIZE_ALL
	if(!(mover.appearance_flags & LONG_GLIDE) && step_start.x != end.x && step_start.y != end.y)
		pixels *= sqrt(2)
	return pixels / speed * world.tick_lag

/datum/beam/leash/proc/sync_glide(atom/movable/mover, speed)
	SIGNAL_HANDLER
	if(mover != last_mover || step_tick != world.time || speed == mover.glide_size)
		return
	Draw(step_duration(mover, speed))

/datum/component/leash/proc/check_distance(glide_time = world.tick_lag)
	set waitfor = FALSE
	PRIVATE_PROC(TRUE)

	if(QDELETED(src) || QDELETED(owner) || QDELETED(parent))
		return
	var/revision = ++path_revision
	var/atom/movable/attached = parent
	var/turf/start = get_turf(attached)
	var/turf/anchor = get_turf(owner)
	if(!anchor)
		QDEL_NULL(tether)
		if(start)
			attached.moveToNullspace()
		return
	if(!start || start.z != anchor.z)
		QDEL_NULL(tether)
		force_teleport_back("disconnected endpoints")
		return

	if(get_dist(start, anchor) <= distance)
		update_tether(glide_time)
		return

	SEND_SIGNAL(parent, COMSIG_LEASH_PATH_STARTED)
	var/list/path = get_path_to(attached, anchor, TYPE_PROC_REF(/turf, Heuristic_cardinal_3d), mintargetdist = distance)
	if(QDELETED(src) || revision != path_revision || QDELETED(owner) || QDELETED(attached))
		return

	performing_path_move = TRUE
	for(var/turf/step_turf as anything in path)
		if(get_dist(get_turf(attached), anchor) <= distance)
			break
		if(step_turf == get_turf(attached))
			continue
		if(!step_turf.Adjacent(attached) || !attached.Move(step_turf))
			break
		if(QDELETED(src) || revision != path_revision)
			performing_path_move = FALSE
			return
	performing_path_move = FALSE
	if(QDELETED(src) || revision != path_revision)
		return
	if(get_dist(get_turf(attached), anchor) > distance)
		force_teleport_back("incomplete path")
		if(QDELETED(src))
			return
	update_tether(glide_time)
	SEND_SIGNAL(parent, COMSIG_LEASH_PATH_COMPLETE)

/datum/component/leash/proc/force_teleport_back(reason)
	PRIVATE_PROC(TRUE)

	if(!force_teleports)
		remove_leash()
		return

	var/atom/movable/movable_parent = parent

	SSblackbox.record_feedback("tally", "leash_force_teleport_back", 1, reason)

	if (force_teleport_out_effect)
		new force_teleport_out_effect(movable_parent.loc)

	movable_parent.forceMove(get_turf(owner))

	if (force_teleport_in_effect)
		new force_teleport_in_effect(movable_parent.loc)

	SEND_SIGNAL(parent, COMSIG_LEASH_FORCE_TELEPORT)

/// Spawn a trufflepig tethered to a whip for movement testing.
/obj/effect/spawner/debug_leash

/obj/effect/spawner/debug_leash/Initialize(mapload)
	. = ..()

	var/obj/item/weapon/whip/whip = new(loc)
	var/mob/living/simple_animal/hostile/retaliate/trufflepig/pig = new(loc)

	pig.AddComponent(/datum/component/leash, whip, 5, null, null, "chain", 'icons/effects/beam.dmi', FALSE)
