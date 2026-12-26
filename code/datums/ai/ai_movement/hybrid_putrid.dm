/datum/ai_movement/hybrid_pathing/wormhole_aware
	max_path_distance = 100
	// Extends the hybrid pathing to consider wormholes as shortcuts
	var/wormhole_check_distance = 15 // How far to look for wormholes
	var/wormhole_check_cooldown = 3 SECONDS

/datum/ai_movement/hybrid_pathing/wormhole_aware/route_target(datum/ai_controller/controller)
	var/atom/movable/pawn = controller.pawn
	var/obj/structure/meatvine/intestine_wormhole/entrance = controller.blackboard[BB_WORMHOLE_TARGET]
	if(QDELETED(entrance))
		var/last_check = controller.blackboard[BB_LAST_WORMHOLE_CHECK]
		if(world.time <= last_check + wormhole_check_cooldown)
			return ..()
		controller.set_blackboard_key(BB_LAST_WORMHOLE_CHECK, world.time)
		entrance = find_wormhole_shortcut(pawn, controller.current_movement_target, controller)
		if(!entrance)
			return ..()
		controller.reset_movement_path()
		controller.set_blackboard_key(BB_WORMHOLE_TARGET, entrance)
		SEND_SIGNAL(pawn, COMSIG_AI_GENERAL_CHANGE, "Routing through wormhole")
	if(get_turf(pawn) != get_turf(entrance))
		return entrance
	var/obj/structure/meatvine/intestine_wormhole/best_exit = find_best_wormhole_exit(entrance, controller.current_movement_target)
	controller.reset_movement_path()
	if(!best_exit)
		return ..()
	pawn.forceMove(get_turf(best_exit))
	SEND_SIGNAL(pawn, COMSIG_AI_GENERAL_CHANGE, "Traveled through wormhole")
	return null

/datum/ai_movement/hybrid_pathing/wormhole_aware/is_blocked_by_bounds(atom/movable/pawn, datum/ai_controller/controller)
	// Check if the pawn has a bounded component
	var/datum/component/bounded/bounds = pawn.GetComponent(/datum/component/bounded)
	if(!bounds)
		return FALSE

	// Check if the pawn has a movement target
	if(!controller.current_movement_target)
		return FALSE

	var/turf/current_loc = get_turf(pawn)
	var/turf/target_loc = get_turf(controller.current_movement_target)

	if(!current_loc || !target_loc)
		return FALSE

	var/atom/bounds_origin = bounds.master
	if(!bounds_origin)
		return FALSE

	var/turf/origin_turf = get_turf(bounds_origin)
	if(!origin_turf)
		return FALSE

	var/current_distance = get_dist(current_loc, origin_turf)
	var/max_distance = bounds.max_dist

	if(current_distance >= max_distance)
		var/target_distance = get_dist(target_loc, origin_turf)
		if(target_distance > current_distance)
			return TRUE

	return FALSE

/datum/ai_movement/hybrid_pathing/wormhole_aware/proc/find_wormhole_shortcut(atom/movable/pawn, atom/target, datum/ai_controller/controller)
	// Find nearby wormholes
	var/turf/pawn_turf = get_turf(pawn)
	var/turf/target_turf = get_turf(target)

	if(!pawn_turf || !target_turf)
		return null

	var/current_distance = get_dist_3d(pawn_turf, target_turf)
	var/best_wormhole = null
	var/best_savings = 0

	// Search for wormholes within range
	for(var/obj/structure/meatvine/intestine_wormhole/wormhole in range(wormhole_check_distance, pawn))
		// Skip if we're already at this wormhole
		if(get_turf(wormhole) == pawn_turf)
			continue

		// Check if this wormhole has valid exits
		var/list/network_wormholes = list()
		if(wormhole.master)
			for(var/obj/structure/meatvine/intestine_wormhole/other in wormhole.master.vines)
				if(other.wormhole_id == wormhole.wormhole_id)
					network_wormholes += other

		if(length(network_wormholes) <= 1)
			continue

		// Find the exit that gets us closest to target
		for(var/obj/structure/meatvine/intestine_wormhole/exit in network_wormholes)
			if(exit == wormhole)
				continue

			var/turf/exit_turf = get_turf(exit)
			if(!exit_turf)
				continue

			// Calculate distance savings
			var/distance_to_entrance = get_dist_3d(pawn_turf, get_turf(wormhole))
			var/distance_from_exit = get_dist_3d(exit_turf, target_turf)
			var/total_distance = distance_to_entrance + distance_from_exit
			var/savings = current_distance - total_distance

			// Must save at least 5 tiles to be worth it
			if(savings > best_savings && savings > 5)
				best_savings = savings
				best_wormhole = wormhole

	return best_wormhole

/datum/ai_movement/hybrid_pathing/wormhole_aware/proc/find_best_wormhole_exit(obj/structure/meatvine/intestine_wormhole/entrance, atom/target)
	if(!entrance.master)
		return null

	var/turf/target_turf = get_turf(target)
	if(!target_turf)
		return null

	var/list/network_wormholes = list()
	for(var/obj/structure/meatvine/intestine_wormhole/wormhole in entrance.master.vines)
		if(wormhole.wormhole_id == entrance.wormhole_id)
			network_wormholes += wormhole

	if(length(network_wormholes) <= 1)
		return null

	var/obj/structure/meatvine/intestine_wormhole/best_exit = null
	var/best_distance = INFINITY

	for(var/obj/structure/meatvine/intestine_wormhole/exit in network_wormholes)
		if(exit == entrance)
			continue

		var/turf/exit_turf = get_turf(exit)
		if(!exit_turf)
			continue

		var/distance = get_dist_3d(exit_turf, target_turf)
		if(distance < best_distance)
			best_distance = distance
			best_exit = exit

	return best_exit
