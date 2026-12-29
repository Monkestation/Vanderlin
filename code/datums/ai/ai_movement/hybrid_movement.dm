/datum/ai_movement/hybrid_pathing/gnome
	max_path_distance = 100 //gnomes are psydon's smartest genetic freak

/datum/ai_movement/hybrid_pathing/wave_defense
	max_path_distance = 50
	path_to_closest_on_fail = TRUE

/datum/ai_movement/hybrid_pathing
	requires_processing = TRUE
	max_pathing_attempts = 12
	max_path_distance = 30

	var/path_to_closest_on_fail = FALSE

/datum/ai_movement/hybrid_pathing/process(delta_time)
	for(var/datum/ai_controller/controller as anything in moving_controllers)
		if(!COOLDOWN_FINISHED(controller, movement_cooldown) || !controller.can_move())
			continue
		COOLDOWN_START(controller, movement_cooldown, controller.movement_delay)
		advance(controller)

/// Return an intermediate destination, or null when the pawn already moved.
/datum/ai_movement/hybrid_pathing/proc/route_target(datum/ai_controller/controller)
	return controller.current_movement_target

/datum/ai_movement/hybrid_pathing/proc/is_blocked_by_bounds(atom/movable/pawn, datum/ai_controller/controller)
	return FALSE

/datum/ai_movement/hybrid_pathing/proc/advance(datum/ai_controller/controller)
	var/atom/movable/pawn = controller.pawn
	var/atom/target = controller.current_movement_target
	var/turf/start = get_turf(pawn)
	var/turf/goal = get_turf(target)
	if(!start || !goal || target.loc == pawn)
		return

	var/minimum = controller.max_target_distance
	for(var/datum/ai_behavior/behavior as anything in controller.current_behaviors)
		minimum = min(minimum, behavior.required_distance)
	if(ispath(controller.movement_target_source, /datum/action_state_manager))
		minimum = 1
	if(start.z == goal.z && get_dist(start, goal) <= minimum)
		return

	var/atom/waypoint = route_target(controller)
	if(!waypoint)
		return
	if(waypoint != target)
		minimum = 0
		goal = get_turf(waypoint)
		if(!goal)
			return

	// Keep a usable route during the repath cooldown when chasing a moving target.
	var/list/path = controller.movement_path
	if(length(path) && !controller.using_closest_approach && COOLDOWN_FINISHED(controller, repath_cooldown))
		var/turf/last = path[length(path)]
		if(!last || last.z != goal.z || get_dist(last, goal) > minimum)
			controller.movement_path = null
			path = null

	if(!length(path))
		if(!COOLDOWN_FINISHED(controller, repath_cooldown))
			return
		var/revision = controller.movement_revision
		var/limit = max_path_distance + 1
		COOLDOWN_START(controller, repath_cooldown, 1.5 SECONDS)
		if(controller.using_closest_approach)
			path = get_path_to_closest_approach(pawn, waypoint, TYPE_PROC_REF(/turf, Heuristic_cardinal_3d), limit, limit, minimum, id = controller.get_access())
		else
			path = get_path_to(pawn, waypoint, TYPE_PROC_REF(/turf, Heuristic_cardinal_3d), limit, limit, minimum, id = controller.get_access())
		// Both solvers can sleep. Never install a route from an obsolete movement order.
		if(QDELETED(controller) || controller.movement_revision != revision || controller.pawn != pawn || QDELETED(pawn) || QDELETED(waypoint) || get_turf(pawn) != start)
			return
		if(!length(path))
			if(waypoint != target)
				controller.clear_blackboard_key(BB_WORMHOLE_TARGET)
				COOLDOWN_RESET(controller, repath_cooldown)
				return
			record_failure(controller)
			return
		controller.movement_path = path
		SEND_SIGNAL(pawn, COMSIG_AI_PATH_GENERATED, path)
		if(controller.movement_revision != revision || !controller.can_move())
			return

	if(pawn.follow_nav_path(path))
		controller.pathing_attempts = 0
		return
	if(is_blocked_by_bounds(pawn, controller))
		controller.CancelActions()
		stop_moving_towards(controller)
		return
	record_failure(controller)

/datum/ai_movement/hybrid_pathing/proc/record_failure(datum/ai_controller/controller)
	controller.pathing_attempts++
	if(!controller.using_closest_approach && controller.pathing_attempts < max_pathing_attempts)
		return
	if(path_to_closest_on_fail && !controller.using_closest_approach)
		controller.using_closest_approach = TRUE
		controller.pathing_attempts = 0
		COOLDOWN_RESET(controller, repath_cooldown)
		return
	controller.CancelActions()
	SEND_SIGNAL(controller, COMSIG_AI_PATHING_FAILED)
