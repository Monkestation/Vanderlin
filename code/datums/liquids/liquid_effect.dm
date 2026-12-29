/obj/effect/abstract/liquid_turf
	name = "liquid"
	icon = 'icons/effects/pool_liquids.dmi'
	icon_state = "puddle"
	anchored = TRUE
	layer = ABOVE_NORMAL_TURF_LAYER
	blocks_emissive = EMISSIVE_BLOCK_NONE
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	alpha = 175
	var/turf/open/my_turf
	var/fire_state = LIQUID_FIRE_STATE_NONE
	var/static/mutable_appearance/fire_overlay = mutable_appearance('icons/effects/fire.dmi', "1", BELOW_MOB_LAYER)
	var/liquid_state = LIQUID_STATE_PUDDLE
	var/datum/environmental_group/group
	var/color_dirty = TRUE
	var/mixture_color
	var/list/surface_rgba
	var/received_wave = -1
	/// Volume already present before this pass's first incoming transfer.
	var/drainable_volume = 0
	var/next_effects = 0
	var/next_evaporation

/obj/effect/abstract/liquid_turf/Initialize(mapload)
	. = ..()
	if(!isopenturf(loc))
		return INITIALIZE_HINT_QDEL
	my_turf = loc
	if(my_turf.liquids)
		return INITIALIZE_HINT_QDEL
	my_turf.liquids = src
	create_reagents(100000)
	// A neighbor can have populated only the reverse edge. Discover every exit on first fill.
	my_turf.ImmediateCalculateAdjacentTurfs()
	RegisterSignal(my_turf, COMSIG_ATOM_ENTERED, PROC_REF(on_entered))
	RegisterSignal(my_turf, COMSIG_ATOM_EXAMINE, PROC_REF(on_examine))
	RegisterSignal(my_turf, COMSIG_TURF_CHANGE, PROC_REF(on_turf_change))
	next_evaporation = world.time + 20 SECONDS
	my_turf.join_environment(SSliquids, src)
	RegisterSignal(reagents, COMSIG_REAGENTS_HOLDER_UPDATED, PROC_REF(on_mixture_changed))

/obj/effect/abstract/liquid_turf/proc/on_connections_changed()
	if(!group)
		return
	group.topology_dirty = TRUE
	group.active[my_turf] = TRUE
	group.join_neighbors(my_turf)
	refresh_surface(UPDATE_ICON)
	refresh_diagonals()

/obj/effect/abstract/liquid_turf/proc/on_turf_change()
	SIGNAL_HANDLER
	qdel(src)

/obj/effect/abstract/liquid_turf/Destroy()
	group?.remove_tile(my_turf)
	group = null
	if(my_turf?.liquids == src)
		my_turf.liquids = null
		refresh_connections()
	my_turf = null
	return ..()

/obj/effect/abstract/liquid_turf/wash(clean_types)
	. = ..()
	if(reagents?.total_volume)
		reagents.remove_all(50)
		refresh_depth()
		return TRUE

/obj/effect/abstract/liquid_turf/proc/refresh_surface(flags)
	if(!SSliquids.batching_appearances)
		update_appearance(flags)
		return
	SSliquids.pending_appearances[src] |= flags

/obj/effect/abstract/liquid_turf/proc/refresh_connections()
	for(var/turf/open/neighbor in my_turf.atmos_adjacent_turfs)
		neighbor.liquids?.refresh_surface(UPDATE_ICON)
	if(!QDELETED(src))
		refresh_surface(UPDATE_ICON)
	refresh_diagonals()

/// A corner can be shared with a diagonal tile through either wet side.
/obj/effect/abstract/liquid_turf/proc/refresh_diagonals()
	for(var/direction in GLOB.diagonals)
		var/turf/neighbor = get_step(my_turf, direction)
		neighbor?.liquids?.refresh_surface(UPDATE_OVERLAYS)

/obj/effect/abstract/liquid_turf/update_icon_state()
	. = ..()
	// The icon sheet encodes connected edges in this exact order.
	var/edges = ""
	for(var/direction in list(SOUTH, NORTH, WEST, EAST))
		var/turf/neighbor = get_step(my_turf, direction)
		if(neighbor?.liquids && LAZYACCESS(my_turf.atmos_adjacent_turfs, neighbor))
			edges += "[direction]"
	icon_state = edges || "puddle"

// A matching diagonal still contributes to the average if either side differs.
// Only skip the entire corner when all possible samples match or both sides are dry.
#define LIQUID_CORNER(A, B, D) ((!A && !B) || ((!A || A.color == color) && (!B || B.color == color) && (!D?.liquids || D.liquids.color == color)) ? surface_rgba : corner_color(A, B, D))

/obj/effect/abstract/liquid_turf/update_overlays()
	. = ..()
	if(surface_rgba)
		var/list/adjacent = my_turf.atmos_adjacent_turfs
		var/turf/w = get_step(my_turf, WEST)
		var/turf/e = get_step(my_turf, EAST)
		var/turf/n = get_step(my_turf, NORTH)
		var/turf/s = get_step(my_turf, SOUTH)
		var/obj/effect/abstract/liquid_turf/west_pool = (w && adjacent?[w]) ? w.liquids : null
		var/obj/effect/abstract/liquid_turf/east_pool = (e && adjacent?[e]) ? e.liquids : null
		var/obj/effect/abstract/liquid_turf/north_pool = (n && adjacent?[n]) ? n.liquids : null
		var/obj/effect/abstract/liquid_turf/south_pool = (s && adjacent?[s]) ? s.liquids : null
		var/turf/southwest_tile = get_step(my_turf, SOUTHWEST)
		var/turf/northeast_tile = get_step(my_turf, NORTHEAST)
		var/turf/northwest_tile = get_step(my_turf, NORTHWEST)
		var/turf/southeast_tile = get_step(my_turf, SOUTHEAST)
		var/list/sw = LIQUID_CORNER(west_pool, south_pool, southwest_tile)
		var/list/ne = LIQUID_CORNER(east_pool, north_pool, northeast_tile)
		var/list/nw = LIQUID_CORNER(west_pool, north_pool, northwest_tile)
		var/list/se = LIQUID_CORNER(east_pool, south_pool, southeast_tile)
		if(sw == surface_rgba && ne == surface_rgba && nw == surface_rgba && se == surface_rgba)
			icon = initial(icon)
		else
			// Replace the base entirely. Stacking translucent gradients changes opacity.
			icon = null
			var/list/pieces = GLOB.liquid_surface_pieces[icon_state]
			. += tinted_piece(pieces[1], sw, ne, nw)
			. += tinted_piece(pieces[2], sw, ne, se)
	var/stage = liquid_state - 1
	if(stage)
		. += mutable_appearance('icons/effects/pool_liquid_overlays.dmi', "stage[stage]_bottom", ABOVE_MOB_LAYER)
		. += mutable_appearance('icons/effects/pool_liquid_overlays.dmi', "stage[stage]_top", BELOW_MOB_LAYER)

#undef LIQUID_CORNER

/// Sample only tiles connected through this corner. A dry diagonal never bridges a gap.
/obj/effect/abstract/liquid_turf/proc/corner_color(obj/effect/abstract/liquid_turf/side_a, obj/effect/abstract/liquid_turf/side_b, turf/diagonal)
	var/obj/effect/abstract/liquid_turf/across
	if(diagonal?.liquids && (side_a?.my_turf.atmos_adjacent_turfs?[diagonal] || side_b?.my_turf.atmos_adjacent_turfs?[diagonal]))
		across = diagonal.liquids
	if((!side_a || side_a.color == color) && (!side_b || side_b.color == color) && (!across || across.color == color))
		return surface_rgba
	var/list/result = surface_rgba.Copy()
	var/count = 1
	for(var/obj/effect/abstract/liquid_turf/sample as anything in list(side_a, side_b, across))
		if(!sample?.surface_rgba)
			continue
		count++
		for(var/channel in 1 to 4)
			result[channel] += sample.surface_rgba[channel]
	for(var/channel in 1 to 4)
		result[channel] /= count
	return result

GLOBAL_LIST_INIT(liquid_surface_pieces, build_liquid_surface_pieces())

/proc/build_liquid_surface_pieces()
	var/list/pieces = list()
	for(var/state in icon_states('icons/effects/pool_liquids.dmi'))
		pieces[state] = split_liquid_surface(state)
	return pieces

/// Two disjoint triangles per shape. RGB encodes the three corner weights, scaled
/// by the original sprite brightness. Transparent pixels stay empty in both icons.
/proc/split_liquid_surface(state) //! This might be possible to do with iconforge?
	var/icon/source = icon('icons/effects/pool_liquids.dmi', state)
	var/icon/upper = icon('icons/blanks/32x32.dmi', "nothing")
	var/icon/lower = icon('icons/blanks/32x32.dmi', "nothing")
	for(var/column in 0 to 31)
		for(var/row in 0 to 31)
			var/pixel = source.GetPixel(column + 1, row + 1)
			if(!pixel)
				continue
			var/list/channels = rgb2num(pixel)
			var/light = channels[1]
			var/sw = round(light * (31 - max(column, row)) / 31)
			var/ne = round(light * min(column, row) / 31)
			var/icon/piece = row >= column ? upper : lower
			piece.DrawBox(rgb(sw, ne, light - sw - ne), column + 1, row + 1)
	return list(upper, lower)

/obj/effect/abstract/liquid_turf/proc/tinted_piece(icon/piece, list/sw, list/ne, list/outer)
	var/mutable_appearance/surface = mutable_appearance(piece, appearance_flags = RESET_COLOR)
	// The sprite's flat gray is 174. Keep common opacity independent of highlights.
	var/base_alpha = min(sw[4], ne[4], outer[4])
	surface.color = list(
		sw[1], sw[2], sw[3], (sw[4] - base_alpha) * 255 / 174,
		ne[1], ne[2], ne[3], (ne[4] - base_alpha) * 255 / 174,
		outer[1], outer[2], outer[3], (outer[4] - base_alpha) * 255 / 174,
		0, 0, 0, base_alpha,
		0, 0, 0, 0,
	)
	return surface

/obj/effect/abstract/liquid_turf/proc/refresh_depth()
	if(!reagents?.total_volume)
		qdel(src)
		return
	var/height = reagents.total_volume / LIQUID_HEIGHT_DIVISOR
	var/old_state = liquid_state
	if(height >= LIQUID_FULLTILE_LEVEL_HEIGHT)
		liquid_state = LIQUID_STATE_FULLTILE
	else if(height >= LIQUID_SHOULDERS_LEVEL_HEIGHT)
		liquid_state = LIQUID_STATE_SHOULDERS
	else if(height >= LIQUID_WAIST_LEVEL_HEIGHT)
		liquid_state = LIQUID_STATE_WAIST
	else if(height >= LIQUID_ANKLES_LEVEL_HEIGHT)
		liquid_state = LIQUID_STATE_ANKLES
	else
		liquid_state = LIQUID_STATE_PUDDLE
	if(!color_dirty && old_state == liquid_state)
		return
	var/first_fill = !mixture_color
	if(color_dirty)
		color_dirty = FALSE
		if(length(reagents.reagent_list) == 1)
			var/datum/reagent/only_reagent = reagents.reagent_list[1]
			if(old_state == liquid_state && mixture_color && mixture_color == only_reagent.color)
				return
			mixture_color = only_reagent.color
		else
			mixture_color = mix_color_from_reagents(reagents.reagent_list)
	var/tint = mixture_color || COLOR_WHITE
	if(liquid_state > LIQUID_STATE_PUDDLE)
		tint = BlendRGB(tint, COLOR_BLACK, (liquid_state - 1) * 0.06)
	if(!first_fill && tint == color && old_state == liquid_state)
		return
	color = tint
	surface_rgba = rgb2num(tint)
	if(length(surface_rgba) == 3)
		surface_rgba += 255
	for(var/channel in 1 to 4)
		surface_rgba[channel] /= 255
	if(first_fill)
		refresh_connections()
		return
	refresh_surface(UPDATE_OVERLAYS)
	for(var/turf/open/neighbor in my_turf.atmos_adjacent_turfs)
		if(neighbor.z == my_turf.z)
			neighbor.liquids?.refresh_surface(UPDATE_OVERLAYS)
	refresh_diagonals()

/obj/effect/abstract/liquid_turf/proc/on_examine(turf/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	var/static/list/descriptions = list("a puddle of", "ankle-deep", "waist-deep", "shoulder-deep", "a full tile of")
	examine_list += span_notice("You see [descriptions[liquid_state]] liquid. Use a glass container with fill intent to scoop some up.")
	if(user.can_see_reagents())
		for(var/datum/reagent/chemical as anything in reagents.reagent_list)
			examine_list += span_notice("[round(chemical.volume, 0.1)] units of [chemical.name].")

/obj/effect/abstract/liquid_turf/proc/on_mixture_changed()
	SIGNAL_HANDLER
	if(!group || color_dirty)
		return
	color_dirty = TRUE
	group.active[my_turf] = TRUE
	group.wake_neighbors(my_turf)

/obj/effect/abstract/liquid_turf/proc/on_fire_update()
	if(fire_state)
		return
	for(var/datum/reagent/chemical as anything in reagents.reagent_list)
		if(chemical.liquid_fire_power)
			fire_state = LIQUID_FIRE_STATE_SMALL
			add_overlay(fire_overlay)
			set_light(2, 1, LIGHT_COLOR_FIRE)
			group.schedule_effect(my_turf, next_effects)
			return

/obj/effect/abstract/liquid_turf/process(seconds_per_tick, check_spread = TRUE)
	if(!reagents?.total_volume || loc != my_turf)
		qdel(src)
		return
	var/apply_effects = world.time >= next_effects
	if(apply_effects)
		next_effects = world.time + 1 SECONDS
	if(apply_effects && fire_state)
		process_fire()
	if(world.time >= next_evaporation)
		next_evaporation = world.time + 20 SECONDS
		if(liquid_state <= LIQUID_STATE_ANKLES)
			reagents.remove_all(2)
	refresh_depth()
	if(QDELETED(src))
		return
	if(apply_effects && liquid_state > LIQUID_STATE_PUDDLE)
		for(var/mob/living/occupant in my_turf)
			expose_occupant(occupant)
			if(QDELETED(src) || !reagents?.total_volume)
				return
	if(check_spread)
		// Groups can run in any order, including across an MC pause.
		if(received_wave == SSliquids.times_fired)
			group.active[my_turf] = TRUE
			if(drainable_volume > 0)
				flow(min(drainable_volume, reagents.total_volume))
				drainable_volume = 0
		else
			flow()
	if(!QDELETED(src) && color_dirty)
		refresh_depth()

/// Each tile owns its mixture. Closing a door immediately separates the pools without splitting a shared holder.
/obj/effect/abstract/liquid_turf/proc/flow(volume = reagents.total_volume)
	var/list/transfers
	var/surface = volume + my_turf.turf_height * LIQUID_HEIGHT_DIVISOR
	var/requested = 0
	var/largest_transfer = 0
	for(var/turf/open/neighbor in my_turf.atmos_adjacent_turfs)
		if(neighbor.z > my_turf.z)
			continue
		var/turf/target = neighbor.liquid_floor()
		if(!target || target == my_turf)
			continue
		var/target_volume = target.liquids?.reagents?.total_volume || 0
		if(target.z < my_turf.z)
			send_wave(target, volume)
			return
		var/difference = surface - (target_volume + target.turf_height * LIQUID_HEIGHT_DIVISOR)
		// Leave a film on level floors and avoid creating cells for trace amounts.
		if(difference <= (target_volume ? 3 : LIQUID_HEIGHT_DIVISOR))
			continue
		var/amount = difference * 0.5
		LAZYINITLIST(transfers)
		transfers[target] = amount
		requested += amount
		largest_transfer = max(largest_transfer, amount)
	if(!requested)
		return
	// Reserve an equal share at the source when several dry tiles draw from it at once.
	var/scale = min(1, volume / (requested + largest_transfer), 2 * largest_transfer / (requested + largest_transfer))
	for(var/turf/target as anything in transfers)
		send_wave(target, transfers[target] * scale)
		if(QDELETED(src) || !reagents?.total_volume)
			return

/obj/effect/abstract/liquid_turf/proc/send_wave(turf/target, amount)
	var/obj/effect/abstract/liquid_turf/existing = target.liquids
	var/budget = 0
	// Only identical pure liquids can drain without forwarding newly mixed chemicals.
	if(existing && length(existing.reagents.reagent_list) == 1 && length(reagents.reagent_list) == 1)
		var/datum/reagent/incoming = reagents.reagent_list[1]
		var/datum/reagent/resident = existing.reagents.reagent_list[1]
		if(incoming.type == resident.type)
			budget = existing.received_wave == SSliquids.times_fired ? existing.drainable_volume : existing.reagents.total_volume
	var/obj/effect/abstract/liquid_turf/recipient = target.add_liquid_from_reagents(reagents, amount = amount)
	if(!QDELETED(recipient))
		recipient.received_wave = SSliquids.times_fired
		recipient.drainable_volume = budget

/obj/effect/abstract/liquid_turf/proc/process_fire()
	if(reagents.get_reagent_amount(/datum/reagent/water) >= 5)
		reagents.remove_reagent(/datum/reagent/water, 5)
	else
		for(var/datum/reagent/chemical as anything in reagents.reagent_list)
			if(!chemical.liquid_fire_power)
				continue
			reagents.remove_reagent(chemical.type, min(chemical.volume, max(1, chemical.liquid_fire_burnrate)))
			for(var/mob/living/victim in my_turf)
				victim.adjustFireLoss(2)
			for(var/turf/open/neighbor in my_turf.atmos_adjacent_turfs)
				if(!neighbor.liquids?.fire_state)
					neighbor.liquids?.on_fire_update()
			return
	fire_state = LIQUID_FIRE_STATE_NONE
	cut_overlay(fire_overlay)
	set_light(0)

/obj/effect/abstract/liquid_turf/proc/on_entered(turf/source, atom/movable/arrived)
	SIGNAL_HANDLER
	if(!isliving(arrived) || !reagents?.total_volume)
		return
	group.schedule_effect(my_turf, next_effects)
	var/mob/living/occupant = arrived
	if(occupant.movement_type & MOVETYPES_NOT_TOUCHING_GROUND)
		return
	if(liquid_state >= LIQUID_STATE_ANKLES)
		if(prob(30))
			playsound(source, 'sound/effects/splash.ogg', 50, TRUE)
	else if(occupant.body_position != LYING_DOWN && prob(7) && reagents.has_reagent(/datum/reagent/water))
		occupant.slip(3 SECONDS, src, NO_SLIP_WHEN_WALKING)
	expose_occupant(occupant)

/obj/effect/abstract/liquid_turf/proc/expose_occupant(mob/living/occupant)
	if(!reagents?.total_volume || HAS_TRAIT(occupant, LIQUID_PROTECTION) || (occupant.movement_type & MOVETYPES_NOT_TOUCHING_GROUND))
		return
	var/depth = liquid_state
	if(occupant.body_position == LYING_DOWN)
		depth += LYING_DOWN_SUBMERGEMENT_STATE_BONUS
	var/dose = min(reagents.total_volume, depth * 0.6)
	reagents.reaction(occupant, TOUCH, dose / reagents.total_volume)
	if(QDELETED(src) || QDELETED(occupant))
		return
	reagents.remove_all(dose)
	if(depth >= LIQUID_STATE_FULLTILE && iscarbon(occupant) && !HAS_TRAIT(occupant, TRAIT_NOBREATH))
		var/mob/living/carbon/submerged = occupant
		submerged.adjustOxyLoss(2)
		reagents.trans_to(submerged, 2, method = INGEST)

/obj/effect/temp_visual/liquid_splash
	icon = 'icons/effects/splash.dmi'
	icon_state = "splash"
	layer = FLY_LAYER
	randomdir = FALSE

/obj/effect/abstract/fire
	icon = 'icons/effects/fire.dmi'
	plane = FLOOR_PLANE
	layer = BELOW_MOB_LAYER
	mouse_opacity = FALSE
	appearance_flags = RESET_COLOR | RESET_ALPHA

/obj/effect/abstract/fire/small_fire
	icon_state = "1"

/obj/effect/abstract/fire/medium_fire
	icon_state = "2"

/obj/effect/abstract/fire/big_fire
	icon_state = "3"
