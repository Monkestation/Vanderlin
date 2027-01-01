// Bound connectivity work between MC tick checks. Physical flow crosses group borders.
#define ENVIRONMENT_GROUP_LIMIT 64

/datum/environmental_group
	/// Turf -> local cell. Chemistry never moves just because the graph changes.
	var/list/members = list()
	/// Changed gradients are the current flow/diffusion frontier.
	var/list/active = list()
	/// Occupants and fire need periodic effects even on a settled tile.
	var/list/effects = list()
	var/next_effect = INFINITY
	/// Swap with active so callbacks can enqueue work for the next pass.
	var/list/spare = list()
	var/topology_dirty = FALSE
	var/next_maintenance = 0
	var/datum/controller/subsystem/processing/processor

/datum/environmental_group/New(datum/controller/subsystem/processing/subsystem)
	processor = subsystem
	START_PROCESSING(processor, src)

/datum/environmental_group/Destroy()
	STOP_PROCESSING(processor, src)
	processor = null
	members = null
	active = null
	effects = null
	spare = null
	return ..()

/datum/environmental_group/proc/group_at(turf/open/tile)
	if(processor == SSliquids)
		return tile.liquids?.group
	return tile.pollution?.group

/datum/environmental_group/proc/attach(turf/open/tile, datum/cell)
	members[tile] = cell
	if(processor == SSliquids)
		var/obj/effect/abstract/liquid_turf/pool = cell
		pool.group = src
	else
		var/datum/pollution/cloud = cell
		cloud.group = src

/datum/environmental_group/proc/wake_neighbors(turf/open/tile)
	. = 0
	for(var/turf/open/neighbor in tile.atmos_adjacent_turfs)
		var/datum/environmental_group/adjacent = group_at(neighbor)
		if(adjacent)
			adjacent.active[neighbor] = TRUE
			if(adjacent == src)
				.++

/datum/environmental_group/proc/remove_tile(turf/open/tile)
	var/local_edges = wake_neighbors(tile)
	members -= tile
	active -= tile
	effects -= tile
	if(!length(members))
		qdel(src)
	else if(local_edges > 1)
		topology_dirty = TRUE

/// Move only the smaller side. Pending work follows its turf, including decay deadlines.
/datum/environmental_group/proc/absorb(datum/environmental_group/other)
	// An expanding front may merge while the donor is iterating its detached work list.
	// Revisit those tiles even if their pending work is no longer in other.active.
	for(var/turf/open/tile as anything in other.members)
		attach(tile, other.members[tile])
		active[tile] = TRUE
	next_maintenance = 0
	topology_dirty ||= other.topology_dirty
	qdel(other)

/datum/environmental_group/proc/join_neighbors(turf/open/tile)
	var/datum/environmental_group/current = src
	for(var/turf/open/neighbor in tile.atmos_adjacent_turfs)
		var/datum/environmental_group/other = current.group_at(neighbor)
		if(!other || other == current || length(current.members) + length(other.members) > ENVIRONMENT_GROUP_LIMIT)
			continue
		if(length(current.members) < length(other.members))
			other.absorb(current)
			current = other
		else
			current.absorb(other)

/// Rebuild only the affected bounded region, retaining the largest component in place.
/datum/environmental_group/proc/check_split()
	topology_dirty = FALSE
	var/list/unseen = members.Copy()
	var/list/components = list()
	var/list/largest
	while(length(unseen))
		var/turf/open/seed = unseen[1]
		var/list/component = list(seed)
		unseen -= seed
		for(var/index = 1; index <= length(component); index++)
			var/turf/open/tile = component[index]
			for(var/turf/open/neighbor in tile.atmos_adjacent_turfs)
				if(unseen[neighbor])
					unseen -= neighbor
					component += neighbor
		if(length(component) > length(largest))
			largest = component
		components += list(component)
	for(var/list/component as anything in components)
		if(component == largest)
			continue
		var/datum/environmental_group/fragment = new(processor)
		for(var/turf/open/tile as anything in component)
			fragment.attach(tile, members[tile])
			members -= tile
			active -= tile
			effects -= tile
			fragment.active[tile] = TRUE

/datum/environmental_group/proc/schedule_effect(turf/open/tile, deadline)
	effects[tile] = deadline
	next_effect = min(next_effect, deadline)

/datum/environmental_group/process(seconds_per_tick)
	if(topology_dirty)
		check_split()
	var/maintenance = world.time >= next_maintenance
	if(!maintenance && !length(active) && world.time < next_effect)
		return
	var/list/frontier = active
	active = spare
	spare = frontier
	var/list/work = frontier
	if(maintenance)
		work = members.Copy()
		next_maintenance = INFINITY
		effects.Cut()
		next_effect = INFINITY
	else if(world.time >= next_effect)
		next_effect = INFINITY
		for(var/turf/open/tile as anything in effects)
			var/deadline = effects[tile]
			if(deadline <= world.time)
				// Plain list entries have a null value, so only active cells spread.
				frontier |= tile
			else
				next_effect = min(next_effect, deadline)
	for(var/turf/open/tile as anything in work)
		var/datum/cell = members[tile]
		if(!cell)
			continue
		if(length(effects))
			effects -= tile
		if(processor == SSliquids)
			var/obj/effect/abstract/liquid_turf/wet = cell
			wet.process(seconds_per_tick, frontier[tile])
		else
			var/datum/pollution/haze = cell
			haze.process(seconds_per_tick, frontier[tile])
		if(QDELETED(src))
			return
		if(!members[tile])
			continue
		if(processor == SSliquids)
			var/obj/effect/abstract/liquid_turf/pool = cell
			next_maintenance = min(next_maintenance, pool.next_evaporation)
			if(pool.fire_state || (pool.liquid_state > LIQUID_STATE_PUDDLE && (locate(/mob/living) in tile)))
				schedule_effect(tile, pool.next_effects)
		else
			var/datum/pollution/cloud = cell
			next_maintenance = min(next_maintenance, cloud.next_dissipation)
			if(locate(/mob/living/carbon) in tile)
				schedule_effect(tile, cloud.next_exposure)
	frontier.Cut()

/datum/environmental_group/proc/can_accept_tile()
	return length(members) < ENVIRONMENT_GROUP_LIMIT

#undef ENVIRONMENT_GROUP_LIMIT
