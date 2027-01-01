/obj/effect/abstract/pollution
	var/target_alpha
	var/target_color
	name = "haze"
	icon = 'icons/effects/pollution_haze.dmi'
	icon_state = ""
	pixel_x = -32
	pixel_y = -32
	anchored = TRUE
	plane = GAME_PLANE_UPPER
	layer = ABOVE_MOB_LAYER
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT

/datum/pollution
	var/datum/environmental_group/group
	var/next_dissipation
	var/received_wave = -1
	var/next_exposure = 0
	/// Reference to the turf we're on
	var/turf/open/my_turf
	/// List of all pollutant types to their amount
	var/list/pollutants = list()
	/// Total amount
	var/total_amount = 0
	/// Height of the pollution, used to create a sandpiling effect
	var/height = 0
	/// The vis content we are managing
	var/obj/effect/abstract/pollution/managed_overlay

/datum/pollution/New(turf/open/passed_turf)
	if(!isopenturf(passed_turf))
		stack_trace("Attempted to create a pollution datum on a non-open turf ([passed_turf?.type || null])")
		qdel(src)
		return
	. = ..()
	my_turf = passed_turf
	my_turf.pollution = src
	my_turf.ImmediateCalculateAdjacentTurfs()
	next_dissipation = world.time + POLLUTION_DISSIPATION_INTERVAL
	my_turf.join_environment(SSpollution, src)
	RegisterSignal(my_turf, COMSIG_TURF_CHANGE, PROC_REF(on_turf_change))
	RegisterSignal(my_turf, COMSIG_ATOM_ENTERED, PROC_REF(on_entered))

/datum/pollution/proc/on_turf_change()
	SIGNAL_HANDLER
	qdel(src)

/datum/pollution/proc/on_entered(turf/source, atom/movable/arrived)
	SIGNAL_HANDLER
	if(iscarbon(arrived))
		group.schedule_effect(my_turf, next_exposure)

/datum/pollution/Destroy()
	retire_overlay()
	group?.remove_tile(my_turf)
	group = null
	if(isopenturf(my_turf))
		if(my_turf?.pollution == src)
			my_turf.pollution = null
	my_turf = null // avoid invalid references to a turf that doesn't want us
	return ..()

/datum/pollution/proc/touch_act(mob/living/carbon/victim)
	if(!victim.can_inject())
		return
	var/list/singleton_cache = SSpollution.singletons
	for(var/type in pollutants)
		var/datum/pollutant/pollutant = singleton_cache[type]
		if(!(pollutant.pollutant_flags & POLLUTANT_TOUCH_ACT))
			continue
		var/amount = pollutants[type]
		pollutant.touch_act(victim, amount)

/datum/pollution/proc/breathe_act(mob/living/carbon/victim)
	var/list/singleton_cache = SSpollution.singletons
	for(var/type in pollutants)
		var/datum/pollutant/pollutant = singleton_cache[type]
		if(!(pollutant.pollutant_flags & POLLUTANT_BREATHE_ACT))
			continue
		var/amount = pollutants[type]
		pollutant.breathe_act(victim, amount, total_amount)

/// When a user smells this pollution
/datum/pollution/proc/smell_act(mob/living/sniffer)
	if(!sniffer.can_smell())
		return
	var/list/singleton_cache = SSpollution.singletons
	var/datum/pollutant/dominant_pollutant
	var/dominiant_smell_power
	for(var/type in pollutants)
		var/datum/pollutant/pollutant = singleton_cache[type]
		if(!(pollutant.pollutant_flags & POLLUTANT_SMELL))
			continue
		var/smelly_power = pollutant.smell_intensity * pollutants[type]
		if(smelly_power < POLLUTANT_SMELL_THRESHOLD)
			continue
		if(!dominant_pollutant || smelly_power > dominiant_smell_power)
			dominant_pollutant = pollutant
			dominiant_smell_power = smelly_power
	if(!dominant_pollutant)
		return

	var/smell_string
	switch(dominiant_smell_power)
		if(0 to POLLUTANT_SMELL_NORMAL)
			if(sniffer.mob_biotypes & MOB_ROBOTIC)
				smell_string = "Your sensors detect trace amounts of [dominant_pollutant.scent] in the air."
			else
				smell_string = "The subtle [dominant_pollutant.descriptor] of [dominant_pollutant.scent] tickles your nose..."
		if(POLLUTANT_SMELL_NORMAL to POLLUTANT_SMELL_STRONG)
			if(sniffer.mob_biotypes & MOB_ROBOTIC)
				smell_string = "Your sensors pick up the presence of [dominant_pollutant.scent] in the air."
			else
				smell_string = "The [dominant_pollutant.descriptor] of [dominant_pollutant.scent] fills the air."
		if(POLLUTANT_SMELL_STRONG to INFINITY)
			if(sniffer.mob_biotypes & MOB_ROBOTIC)
				smell_string = "Your sensors pick up an intense concentration of [dominant_pollutant.scent]."
			else
				smell_string = "The unmistakable [dominant_pollutant.descriptor] of [dominant_pollutant.scent] bombards your nostrils."

	if(dominant_pollutant.descriptor == SCENT_DESC_ODOR)
		to_chat(sniffer, span_warning(smell_string))
	else
		to_chat(sniffer, span_info(smell_string))

	dominant_pollutant.on_smell(sniffer)

/datum/pollution/proc/scrub_amount(amount_to_scrub, update_active = TRUE)
	if(amount_to_scrub >= total_amount || !isopenturf(my_turf) || QDELING(my_turf))
		qdel(src)
		return
	var/remaining_fraction = 1 - amount_to_scrub / total_amount
	for(var/type in pollutants)
		pollutants[type] *= remaining_fraction
	total_amount -= amount_to_scrub
	update_height()
	handle_overlay()
	if(update_active)
		my_turf.update_adjacent_pollutants()

/datum/pollution/proc/add_pollutant(polutant_type, amount)
	if(!pollutants[polutant_type])
		pollutants[polutant_type] = 0
	pollutants[polutant_type] += amount
	total_amount += amount
	update_height()
	handle_overlay()
	SET_ACTIVE_POLLUTION(src)
	group.wake_neighbors(my_turf)

/datum/pollution/proc/add_pollutant_list(list/passed_pollutants)
	for(var/polutant_type in passed_pollutants)
		if(!pollutants[polutant_type])
			pollutants[polutant_type] = 0
		pollutants[polutant_type] += passed_pollutants[polutant_type]
		total_amount += passed_pollutants[polutant_type]
	update_height()
	handle_overlay()
	SET_ACTIVE_POLLUTION(src)
	group.wake_neighbors(my_turf)

/datum/pollution/proc/update_height()
	height = calculate_height(total_amount)

/datum/pollution/proc/calculate_height(passed_amount)
	return CEILING(passed_amount / POLLUTION_HEIGHT_DIVISOR, 1)

/// Only mobile species contribute to the gradient. Local scents stay on their origin turf.
/datum/pollution/proc/mobile_amount()
	. = total_amount
	for(var/datum/pollutant/kind as anything in pollutants)
		if(initial(kind.pollutant_flags) & POLLUTION_DO_NOT_SPREAD)
			. -= pollutants[kind]

/datum/pollution/proc/needs_mixing(datum/pollution/other, volume)
	if(other.received_wave == SSpollution.times_fired)
		return FALSE
	var/target_volume = other.mobile_amount()
	if(target_volume > volume)
		return FALSE
	if(volume - target_volume > POLLUTION_MIX_TOLERANCE)
		return TRUE
	for(var/datum/pollutant/kind as anything in pollutants)
		if(!(initial(kind.pollutant_flags) & POLLUTION_DO_NOT_SPREAD) && pollutants[kind] - other.pollutants[kind] > POLLUTION_MIX_TOLERANCE)
			return TRUE
	return FALSE

/datum/pollution/proc/process_cell()
	var/volume = mobile_amount()
	var/list/sharing
	for(var/turf/open/neighbor in my_turf.atmos_adjacent_turfs)
		if(neighbor.pollution ? needs_mixing(neighbor.pollution, volume) : volume > POLLUTION_HEIGHT_DIVISOR)
			LAZYADD(sharing, neighbor)
	if(!sharing)
		return
	sharing += my_turf
	var/list/mixture = list()
	var/combined = 0
	for(var/turf/open/tile as anything in sharing)
		var/datum/pollution/cloud = tile.pollution
		if(!cloud)
			continue
		for(var/datum/pollutant/kind as anything in cloud.pollutants)
			if(initial(kind.pollutant_flags) & POLLUTION_DO_NOT_SPREAD)
				continue
			mixture[kind] += cloud.pollutants[kind]
			combined += cloud.pollutants[kind]
	for(var/kind in mixture)
		mixture[kind] /= length(sharing)
	for(var/turf/open/tile as anything in sharing)
		var/datum/pollution/cloud = tile.pollution
		if(!cloud)
			cloud = new(tile)
		var/list/local = mixture.Copy()
		cloud.total_amount = combined / length(sharing)
		for(var/datum/pollutant/kind as anything in cloud.pollutants)
			if(initial(kind.pollutant_flags) & POLLUTION_DO_NOT_SPREAD)
				local[kind] = cloud.pollutants[kind]
				cloud.total_amount += local[kind]
		cloud.pollutants = local
		cloud.received_wave = SSpollution.times_fired
		cloud.update_height()
		cloud.handle_overlay()
		cloud.group.active[tile] = TRUE
		cloud.group.wake_neighbors(tile)

/datum/pollution/proc/handle_overlay()
	var/haze_color
	var/haze_alpha = 0
	var/thickness = 0
	for(var/kind in pollutants)
		var/datum/pollutant/candidate = SSpollution.singletons[kind]
		if(!(candidate.pollutant_flags & POLLUTANT_APPEARANCE))
			continue
		var/density = candidate.thickness * pollutants[kind]
		if(density <= 0)
			continue
		var/tint = candidate.color || COLOR_WHITE
		thickness += density
		haze_color = haze_color ? BlendRGB(haze_color, tint, density / thickness) : tint
		haze_alpha += candidate.alpha * density
	haze_alpha = min(255, round(haze_alpha * THICKNESS_ALPHA_COEFFICIENT))
	if(thickness < POLLUTANT_APPEARANCE_THICKNESS_THRESHOLD)
		retire_overlay()
		return
	if(!managed_overlay)
		managed_overlay = new(my_turf)
		managed_overlay.dir = pick(GLOB.cardinals)
		managed_overlay.alpha = 0
		managed_overlay.color = haze_color
	// The feathered sprite covers less area. Compensate at low density
	// without clipping dense smoke or changing the underlying mixture.
	var/static/list/opacity = new /list(256)
	var/visual_alpha = opacity[haze_alpha + 1]
	if(isnull(visual_alpha))
		visual_alpha = round(255 * (1 - (1 - haze_alpha / 255) ** 1.8))
		opacity[haze_alpha + 1] = visual_alpha
	if(managed_overlay.target_alpha == visual_alpha && managed_overlay.target_color == haze_color)
		return
	managed_overlay.target_alpha = visual_alpha
	managed_overlay.target_color = haze_color
	animate(managed_overlay, alpha = visual_alpha, color = haze_color, time = SSpollution.wait)

/datum/pollution/proc/retire_overlay()
	if(!managed_overlay)
		return
	animate(managed_overlay, alpha = 0, time = SSpollution.wait)
	QDEL_IN(managed_overlay, SSpollution.wait)
	managed_overlay = null

///Atmos adjacency has been updated on this turf, see if it affects any of our pollutants
/turf/proc/update_adjacent_pollutants()
	for(var/turf/open/open_turf as anything in atmos_adjacent_turfs)
		if(!isopenturf(open_turf) || QDELING(open_turf) || QDELETED(open_turf.pollution))
			continue
		SET_ACTIVE_POLLUTION(open_turf.pollution)

/turf/proc/pollute_turf(pollution_type, amount, cap)
	return

/turf/proc/pollute_turf_list(list/pollutions, cap)
	return

/turf/open/pollute_turf(pollution_type, amount, cap)
	if(QDELING(src))
		return
	if(QDELETED(pollution))
		pollution = new(src)
	if(cap && pollution.total_amount >= cap)
		return
	pollution.add_pollutant(pollution_type, amount)

/turf/open/pollute_turf_list(list/pollutions, cap)
	if(QDELING(src))
		return
	if(QDELETED(pollution))
		pollution = new(src)
	if(cap && pollution.total_amount >= cap)
		return
	pollution.add_pollutant_list(pollutions)

/datum/pollution/process(seconds_per_tick, check_spread = TRUE)
	if(world.time >= next_dissipation)
		next_dissipation = world.time + POLLUTION_DISSIPATION_INTERVAL
		scrub_amount(POLLUTION_HEIGHT_DIVISOR)
	if(QDELETED(src))
		return
	if(world.time >= next_exposure)
		next_exposure = world.time + 2 SECONDS
		for(var/mob/living/carbon/occupant in my_turf)
			touch_act(occupant)
			if(QDELETED(src))
				return
	if(check_spread)
		if(received_wave == SSpollution.times_fired)
			group.active[my_turf] = TRUE
		else
			process_cell()
