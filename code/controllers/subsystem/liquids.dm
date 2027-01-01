PROCESSING_SUBSYSTEM_DEF(liquids)
	name = "Liquids"
	wait = 0.2 SECONDS
	runlevels = RUNLEVEL_GAME | RUNLEVEL_POSTGAME

	var/list/pending_appearances = list()
	var/batching_appearances = FALSE

/datum/controller/subsystem/processing/liquids/fire(resumed = FALSE)
	batching_appearances = TRUE
	. = ..()
	batching_appearances = FALSE
	flush_appearances()

/datum/controller/subsystem/processing/liquids/proc/flush_appearances()
	// Flush even on an MC pause so a partial pass never leaves stale edges.
	for(var/obj/effect/abstract/liquid_turf/pool as anything in pending_appearances)
		if(!QDELETED(pool))
			pool.update_appearance(pending_appearances[pool])
	pending_appearances.Cut()

/turf/proc/liquid_floor()
	var/turf/floor = src
	while(isopenspace(floor))
		var/turf/below = GET_TURF_BELOW(floor)
		if(!below || below == floor)
			return
		floor = below
	if(isopenturf(floor) && !isgroundlessturf(floor) && !floor.density)
		return floor

/turf/proc/ensure_liquids()
	var/turf/floor = liquid_floor()
	if(!floor)
		return
	if(!floor.liquids)
		new /obj/effect/abstract/liquid_turf(floor)
	return floor.liquids

/// Move, rather than copy, the spilled portion. The holder retains temperature, purity and reagent data.
/turf/proc/add_liquid_from_reagents(datum/reagents/giver, no_react = FALSE, chem_temp, amount)
	if(!giver?.total_volume || (!isnull(amount) && amount <= 0))
		return
	var/obj/effect/abstract/liquid_turf/pool = ensure_liquids()
	if(!pool || pool.reagents == giver)
		return
	var/empty_pool = !pool.reagents.total_volume
	giver.trans_to(pool, amount || giver.total_volume, no_react = TRUE)
	if(empty_pool && !isnull(chem_temp))
		pool.reagents.set_temperature(chem_temp)
	if(!no_react)
		pool.reagents.handle_reactions()
	if(!QDELETED(pool))
		pool.refresh_depth()
	return pool

/turf/proc/add_liquid(reagent, amount, no_react = FALSE, chem_temp = T20C)
	return add_liquid_list(list((reagent) = amount), no_react, chem_temp)

/turf/proc/add_liquid_list(list/reagent_list, no_react = FALSE, chem_temp = T20C)
	// Open vessels under a vent catch the incoming mixture before it reaches the floor.
	var/remaining_fraction = 1
	for(var/obj/item/reagent_containers/container in contents)
		if(!container.is_open_container() || !container.reagents)
			continue
		var/total = 0
		for(var/kind in reagent_list)
			total += reagent_list[kind]
		if(total <= 0)
			return
		var/free = container.reagents.maximum_volume - container.reagents.total_volume
		var/fraction = min(remaining_fraction, free / total)
		if(fraction <= 0)
			continue
		for(var/kind in reagent_list)
			container.reagents.add_reagent(kind, reagent_list[kind] * fraction, reagtemp = chem_temp, no_react = TRUE)
		remaining_fraction -= fraction
		if(!no_react)
			container.reagents.handle_reactions()
		if(remaining_fraction <= 0)
			return
	var/obj/effect/abstract/liquid_turf/pool = ensure_liquids()
	if(!pool)
		return
	for(var/kind in reagent_list)
		if(ispath(kind, /datum/reagent) && reagent_list[kind] > 0)
			pool.reagents.add_reagent(kind, reagent_list[kind] * remaining_fraction, reagtemp = chem_temp, no_react = TRUE)
	if(!no_react)
		pool.reagents.handle_reactions()
	if(!QDELETED(pool))
		pool.refresh_depth()
	return pool
