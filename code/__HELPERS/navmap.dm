// Packed turf layout and resumable FFI from tgstation #97312, navmap-pathfinder v1.0.14.
#define NAV_BAKED (1<<18)
#define NAV_SIMULATED (1<<19)
#define NAV_PACK(mask) (NAV_BAKED | NAV_SIMULATED | (mask) | ((mask)<<6) | ((mask)<<12))
#define NAV_CALL(entry) call_ext(SSpathfinder.nav_library, entry)

/datum/controller/subsystem/pathfinder
	var/nav_library
	/// Indexed by absolute z, then x. Each character describes one y coordinate.
	var/list/nav_columns = list()
	/// Shared immutable callback entries, indexed by BYOND direction (1,2,4,8).
	var/list/live_edges = list(list("live"), list("live"), null, list("live"), null, null, null, list("live"))

/datum/controller/subsystem/pathfinder/proc/init_nav_library()
	nav_library = world.system_type == UNIX ? "./libnavmap_pathfinder.so" : "navmap_pathfinder.dll"
	if(fexists(nav_library))
		try
			if(NAV_CALL("byond:get_version")() == "1.0.14")
				return
		catch(var/exception/error)
			log_world("Navmap load failed: [error]")
	nav_library = null
	log_world("Navmap using DM pathfinding.")

/datum/controller/subsystem/pathfinder/proc/load_navmap(source, first_z)
	var/path = replacetext(source, "_maps/map_files/", "_maps/navmaps/") + ".json"
	if(!fexists(path))
		return
	try
		var/list/data = json_decode(file2text(path))
		if(data["version"] != 1 || data["source"] != md5(file(source)))
			return
		var/list/levels = data["levels"]
		for(var/list/columns as anything in levels)
			nav_columns["[first_z]"] = columns
			first_z++
	catch(var/exception/error)
		log_world("Ignoring invalid navmap [path]: [error]")

/turf
	var/nav_pass
	var/list/nav_blockers
	var/nav_dirty = FALSE

/turf/proc/nav_bake()
	var/list/columns = SSpathfinder.nav_columns["[z]"]
	var/mask = -1
	if(!nav_dirty && islist(columns) && x <= length(columns) && istext(columns[x]) && y <= length(columns[x]))
		mask = findtext("0123456789abcdef", copytext(columns[x], y, y+1)) - 1
	if(mask < 0)
		mask = 0
		for(var/direction in GLOB.cardinals)
			var/turf/destination = get_step(src, direction)
			if(destination && !destination.density)
				mask |= direction
	nav_blockers = SSpathfinder.live_edges
	nav_pass = NAV_PACK(mask)

/// A changed tile affects incoming edges on its four neighbours as well.
/turf/proc/invalidate_navmap()
	if(!SSpathfinder || (!SSpathfinder.initialized && !SSpathfinder.nav_columns["[z]"]))
		return
	for(var/turf/tile in block(locate(max(1,x-1), max(1,y-1), z), locate(min(world.maxx,x+1), min(world.maxy,y+1), z)))
		if(tile.x != x && tile.y != y)
			continue
		tile.nav_dirty = TRUE
		tile.nav_pass = null
		if(SSpathfinder.nav_library)
			NAV_CALL("byond:navmap_update_ffi")(tile.x, tile.y, tile.z, 0, 0)

/turf/set_density(new_value)
	. = ..()
	if(!isnull(.))
		invalidate_navmap()

/turf/proc/nav_destination(direction)
	var/obj/structure/stairs/stairs = locate() in src
	if(stairs)
		return stairs.get_transit_destination(direction)
	if(!nav_pass)
		nav_bake()
	if(nav_pass & direction)
		return get_step(src, direction)

/datum/nav_request
	var/atom/movable/mover
	var/access
	var/pass_flags
	var/saw_stairs = FALSE

/// Called by the native solver. Objects, access, hazards and occupants are never cached.
/turf/proc/nav_blocker_can_pass(entry, direction, datum/nav_request/request)
	if(QDELETED(request.mover))
		return FALSE
	var/turf/destination = nav_destination(direction)
	if(destination && destination.z != z)
		request.saw_stairs = TRUE
		return FALSE
	return destination && destination == get_step(src, direction) && reachableTurftest(request.mover, destination, request.access)

/// Native edge costs are relative to ordinary floor (path_weight 50).
/turf/proc/get_nav_cost_flags()
	switch(path_weight)
		if(8)
			return 1
		if(10)
			return 2
		if(51 to 149)
			return 4
		if(150 to 449)
			return 8
		if(450 to INFINITY)
			return 16
	return 0

/turf/proc/adjust_nav_weight(delta)
	path_weight += delta
	if(SSpathfinder?.nav_library && nav_pass)
		NAV_CALL("byond:navmap_update_ffi")(x, y, z, nav_pass, get_nav_cost_flags())

/// Null asks the DM solver to retry, including routes which leave and re-enter this z.
/proc/native_nav_path(atom/movable/mover, turf/start, turf/goal, limit, minimum, access, turf/exclude)
	var/datum/nav_request/request = new
	request.mover = mover
	request.access = access
	request.pass_flags = mover.pass_flags
	try
		var/list/result = NAV_CALL("byond:navmap_pathfinder_start_ffi")(start, goal, request, !!(mover.movement_type & MOVETYPES_NOT_TOUCHING_GROUND), limit, minimum || 0, FALSE, exclude, 1, FALSE, FALSE, 0, FALSE, list(1, 0.16, 2, 0.2, 4, 2, 8, 7, 16, 10))
		while(result["status"] == "in_progress")
			stoplag(1)
			if(!SSpathfinder.nav_library)
				return null
			if(QDELETED(mover) || get_turf(mover) != start)
				NAV_CALL("byond:navmap_pathfinder_cancel_ffi")(result["job_id"])
				return list()
			request.pass_flags = mover.pass_flags
			result = NAV_CALL("byond:navmap_pathfinder_resume_ffi")(result["job_id"], request)
		if(result["status"] == "complete")
			var/list/path = result["path"]
			if(!limit || length(path) <= limit + 1)
				return path
		if(result["status"] == "no_path" && !request.saw_stairs)
			return list()
		if(result["status"] == "error")
			log_world("Navmap error: [result["error"]]")
			SSpathfinder.nav_library = null
	catch(var/exception/error)
		log_world("Navmap error: [error]")
		SSpathfinder.nav_library = null
	return null

#undef NAV_BAKED
#undef NAV_SIMULATED
#undef NAV_PACK
#undef NAV_CALL

/// Consume only the step actually reached. Discard a stale route after displacement.
/atom/movable/proc/follow_nav_path(list/path)
	var/turf/origin = get_turf(src)
	if(!origin || !length(path))
		return FALSE
	if(path[1] == origin)
		path.Cut(1, 2)
	if(!length(path))
		return FALSE
	var/turf/next = path[1]
	if(!next || next.density || !next.can_cross_safely(src))
		path.Cut()
		return FALSE
	for(var/direction in GLOB.cardinals)
		if(origin.nav_destination(direction) != next)
			continue
		Move(next, direction)
		if(get_turf(src) == next)
			path.Cut(1, 2)
			return TRUE
		break
	path.Cut()
	return FALSE
