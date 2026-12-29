/datum/unit_test/navmap/Run()
	var/turf/start = run_loc_floor_bottom_left
	var/turf/middle = get_step(start, EAST)
	var/turf/goal = get_step(middle, EAST)
	var/obj/mover = allocate(/obj, start)
	var/list/route = get_path_to(mover, goal, TYPE_PROC_REF(/turf, Heuristic_cardinal_3d), 6)
	TEST_ASSERT(length(route) == 3 && route[1] == start && route[2] == middle && route[3] == goal, "Expected a direct route including the start turf.")

	middle.set_density(TRUE)
	var/list/detour = get_path_to(mover, goal, TYPE_PROC_REF(/turf, Heuristic_cardinal_3d), 6)
	middle.set_density(FALSE)
	TEST_ASSERT(length(detour) == 5 && !(middle in detour), "Path did not avoid newly blocked terrain.")
	TEST_ASSERT(start.nav_destination(EAST) == middle, "Reopening terrain left stale navigation data.")

	var/list/excluded = get_path_to(mover, goal, TYPE_PROC_REF(/turf, Heuristic_cardinal_3d), 6, exclude = middle)
	TEST_ASSERT(length(excluded) && !(middle in excluded), "Excluded turf appeared in route.")
	TEST_ASSERT(mover.follow_nav_path(route) && mover.loc == middle && length(route) == 1, "Path follower did not consume exactly one step.")
	mover.forceMove(start)
	TEST_ASSERT(!mover.follow_nav_path(route) && mover.loc == start && !length(route), "Displaced mover followed a non-adjacent route.")

	// A timed-out search must not release the slot of a subsequent search.
	var/datum/flowcache/cache = allocate(/datum/flowcache, 1)
	var/old_id = cache.getfree(mover)
	TEST_ASSERT(old_id && !cache.getfree(mover), "Concurrent path limit ignored.")
	cache.found(old_id)
	var/new_id = cache.getfree(mover)
	cache.found(old_id)
	TEST_ASSERT(new_id && !cache.getfree(mover), "A stale completion released the active search.")
	cache.found(new_id)
	TEST_ASSERT(length(cache.flow) == 1, "Path cache retained completed requests.")

	var/turf/diagonal = get_step(goal, NORTH)
	var/list/near = get_path_to(mover, diagonal, TYPE_PROC_REF(/turf, Heuristic_cardinal_3d), 1, mintargetdist = 1)
	TEST_ASSERT(length(near) == 2 && near[2] == middle, "Target radius ignored for a diagonal approach.")
	var/list/over_limit = get_path_to(mover, goal, TYPE_PROC_REF(/turf, Heuristic_cardinal_3d), 2, exclude = middle)
	TEST_ASSERT(!length(over_limit), "Detour exceeded the route length limit.")

	var/mob/living/simple_animal/pet/cat/cat = allocate(/mob/living/simple_animal/pet/cat/black, start)
	var/datum/ai_controller/controller = cat.ai_controller
	var/datum/ai_movement/hybrid_pathing/movement = controller.ai_movement
	TEST_ASSERT(istype(movement), "Cat did not use navmap movement.")
	controller.able_to_run = TRUE
	controller.max_target_distance = 0
	controller.set_movement_target(type, goal)
	movement.advance(controller)
	TEST_ASSERT(get_turf(cat) == middle, "AI failed to follow the first step of a new path.")
	var/revision = controller.movement_revision
	controller.set_movement_target(type, start)
	TEST_ASSERT(!length(controller.movement_path) && controller.movement_revision != revision, "Retargeting preserved a stale route.")
	movement.advance(controller)
	TEST_ASSERT(get_turf(cat) == start, "Previous target's repath cooldown prevented retargeting.")
