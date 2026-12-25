/obj/effect/decal/hunting_track_closed
	var/last_track_direction

/obj/effect/decal/track_closed
	parent_type = /obj/effect/decal/hunting_track_closed
	name = "suspicious dirt pile"
	icon = 'icons/roguetown/misc/hunting.dmi'
	icon_state = "track_closed"
	anchored = TRUE
	plane = FLOOR_PLANE

/obj/effect/decal/track_closed_2
	parent_type = /obj/effect/decal/hunting_track_closed
	name = "suspicious dirt pile"
	icon = 'icons/roguetown/misc/hunting.dmi'
	icon_state = "track_closed"
	anchored = TRUE
	plane = FLOOR_PLANE

/obj/effect/decal/track_closed_2/Initialize(mapload)
	. = ..()
	if(. == INITIALIZE_HINT_QDEL)
		return .
	if(!move_hunting_track_to_valid_ground(src))
		return INITIALIZE_HINT_QDEL

/obj/effect/decal/track_closed_3
	parent_type = /obj/effect/decal/hunting_track_closed
	name = "suspicious dirt pile"
	icon = 'icons/roguetown/misc/hunting.dmi'
	icon_state = "track_closed"
	anchored = TRUE
	plane = FLOOR_PLANE

/obj/effect/decal/track_closed_3/Initialize(mapload)
	. = ..()
	if(. == INITIALIZE_HINT_QDEL)
		return .
	if(!move_hunting_track_to_valid_ground(src))
		return INITIALIZE_HINT_QDEL

/obj/effect/decal/track_closed_4
	parent_type = /obj/effect/decal/hunting_track_closed
	name = "suspicious dirt pile"
	icon = 'icons/roguetown/misc/hunting.dmi'
	icon_state = "track_closed"
	anchored = TRUE
	plane = FLOOR_PLANE

/obj/effect/decal/track_closed_4/Initialize(mapload)
	. = ..()
	if(. == INITIALIZE_HINT_QDEL)
		return .
	if(!move_hunting_track_to_valid_ground(src))
		return INITIALIZE_HINT_QDEL

/obj/effect/decal/hunting_track_reveal
/obj/effect/decal/hunting_track_reveal/initialize(mapload)
		. = ..()
		if(. == INITIALIZE_HINT_QDEL)
			return .
		QDEL_IN(src, 5 MINUTES)

/obj/effect/decal/track_reveal_north
	parent_type = /obj/effect/decal/hunting_track_reveal
	name = "animal tracks"
	icon = 'icons/roguetown/misc/hunting.dmi'
	icon_state = "track_reveal_north"
	anchored = TRUE
	plane = FLOOR_PLANE

/obj/effect/decal/track_reveal_south
	parent_type = /obj/effect/decal/hunting_track_reveal
	name = "animal tracks"
	icon = 'icons/roguetown/misc/hunting.dmi'
	icon_state = "track_reveal_south"
	anchored = TRUE
	plane = FLOOR_PLANE

/obj/effect/decal/track_reveal_east
	parent_type = /obj/effect/decal/hunting_track_reveal
	name = "animal tracks"
	icon = 'icons/roguetown/misc/hunting.dmi'
	icon_state = "track_reveal_east"
	anchored = TRUE
	plane = FLOOR_PLANE

/obj/effect/decal/track_reveal_west
	parent_type = /obj/effect/decal/hunting_track_reveal
	name = "animal tracks"
	icon = 'icons/roguetown/misc/hunting.dmi'
	icon_state = "track_reveal_west"
	anchored = TRUE
	plane = FLOOR_PLANE

/proc/is_hunting_track_ground(turf/ground)
	return istype(ground, /turf/open/floor/grass) || istype(ground, /turf/open/floor/dirt)

/proc/is_hunting_track_woods_area(area/woods_area)
	return istype(woods_area, /area/outdoors/wilderness) \
		|| istype(woods_area, /area/outdoors/bog) \
		|| istype(woods_area, /area/outdoors/woods_safe) \
		|| istype(woods_area, /area/outdoors/mountains/anvil/snowyforest)

/proc/is_empty_hunting_track_turf(turf/possible_turf, atom/source_to_ignore = null)
	if(!possible_turf || !is_hunting_track_ground(possible_turf) \
		|| possible_turf.is_blocked_turf(source_atom = source_to_ignore))
		return FALSE

	for(var/obj/occupying_object in possible_turf)
		if(occupying_object == source_to_ignore)
			continue
		return FALSE
	for(var/mob/occupying_mob in possible_turf)
		return FALSE
	return TRUE

/proc/find_empty_hunting_track_turf(turf/target_turf, atom/source_to_ignore = null)
	if(!target_turf)
		return null

	var/search_radius = 1
	var/max_search_radius = max(world.maxx, world.maxy)
	while(search_radius <= max_search_radius)
		var/best_distance = INFINITY
		var/list/closest_turfs = list()
		for(var/turf/possible_turf in range(search_radius, target_turf))
			if(!is_empty_hunting_track_turf(possible_turf, source_to_ignore))
				continue

			var/distance = get_dist(target_turf, possible_turf)
			if(distance > search_radius)
				continue
			if(distance < best_distance)
				best_distance = distance
				closest_turfs = list(possible_turf)
			else if(distance == best_distance)
				closest_turfs += possible_turf

		if(length(closest_turfs))
			return pick(closest_turfs)
		search_radius *= 2

	return null

/proc/clear_hunting_track_piles()
	for(var/obj/effect/decal/hunting_track_closed/old_track in world)
		qdel(old_track)

/proc/spawn_hunting_tracks_by_map()
	var/list/trees_by_z = list()
	for(var/obj/structure/flora/tree/normal_tree in world)
		if(!is_hunting_track_woods_area(get_area(normal_tree)))
			continue
		var/tree_z_key = "[normal_tree.z]"
		if(!trees_by_z[tree_z_key])
			trees_by_z[tree_z_key] = list()
		var/list/trees_on_z = trees_by_z[tree_z_key]
		trees_on_z |= normal_tree

	for(var/obj/structure/flora/newtree/new_tree in world)
		if(!is_hunting_track_woods_area(get_area(new_tree)))
			continue
		var/new_tree_z_key = "[new_tree.z]"
		if(!trees_by_z[new_tree_z_key])
			trees_by_z[new_tree_z_key] = list()
		var/list/new_trees_on_z = trees_by_z[new_tree_z_key]
		new_trees_on_z |= new_tree

	for(var/map_z_key in trees_by_z)
		var/list/map_trees = trees_by_z[map_z_key]
		var/list/empty_ground = list()
		var/list/occupied_ground = list()
		for(var/obj/woodland_tree in map_trees)
			for(var/turf/possible_turf in range(3, woodland_tree))
				if(!is_hunting_track_woods_area(get_area(possible_turf)) || !is_hunting_track_ground(possible_turf))
					continue
				if(is_empty_hunting_track_turf(possible_turf))
					empty_ground |= possible_turf
				else
					occupied_ground |= possible_turf

		var/spawned_count = 0
		while(spawned_count < 40 && (length(empty_ground) || length(occupied_ground)))
			var/list/candidate_ground = length(empty_ground) ? empty_ground : occupied_ground
			var/turf/spawn_turf = pick(candidate_ground)
			new /obj/effect/decal/track_closed(spawn_turf)
			spawned_count++
			for(var/turf/nearby_turf in range(15, spawn_turf))
				empty_ground -= nearby_turf
				occupied_ground -= nearby_turf

/proc/move_hunting_track_to_valid_ground(obj/effect/decal/track)
	var/turf/current_turf = get_turf(track)
	if(!current_turf)
		return FALSE

	var/turf/valid_turf = find_empty_hunting_track_turf(current_turf, track)
	if(!valid_turf)
		return TRUE
	if(valid_turf != current_turf)
		track.forceMove(valid_turf)
	return TRUE

/proc/reveal_hunting_track_and_get_next_turf(atom/source)
	var/obj/effect/decal/hunting_track_closed/current_track = source
	var/list/available_directions = GLOB.cardinals.Copy()
	if(current_track.last_track_direction)
		available_directions -= turn(current_track.last_track_direction, 180)
	var/track_direction = pick(available_directions)
	current_track.last_track_direction = track_direction
	var/turf/forward_turf = get_ranged_target_turf(source, track_direction, 15)
	var/turf/target_turf = forward_turf
	var/turf/next_turf = find_empty_hunting_track_turf(target_turf)
	if(!next_turf)
		next_turf = target_turf
	if(!next_turf)
		next_turf = get_turf(source)

	switch(track_direction)
		if(NORTH)
			new /obj/effect/decal/track_reveal_north(get_turf(source))
		if(SOUTH)
			new /obj/effect/decal/track_reveal_south(get_turf(source))
		if(EAST)
			new /obj/effect/decal/track_reveal_east(get_turf(source))
		if(WEST)
			new /obj/effect/decal/track_reveal_west(get_turf(source))
	return next_turf

/obj/effect/decal/track_closed/attack_hand(mob/living/user)
	. = ..()
	if(!ishuman(user))
		return

	var/turf/next_turf = reveal_hunting_track_and_get_next_turf(src)
	to_chat(user, span_notice("I reveal a track."))
	var/obj/effect/decal/track_closed_2/next_track = new(next_turf)
	next_track.last_track_direction = last_track_direction
	qdel(src)

/obj/effect/decal/track_closed_2/attack_hand(mob/living/user)
	. = ..()
	if(!ishuman(user))
		return

	var/turf/next_turf = reveal_hunting_track_and_get_next_turf(src)
	to_chat(user, span_notice("I reveal a track."))
	var/obj/effect/decal/track_closed_3/next_track = new(next_turf)
	next_track.last_track_direction = last_track_direction
	qdel(src)

/obj/effect/decal/track_closed_3/attack_hand(mob/living/user)
	. = ..()
	if(!ishuman(user))
		return

	var/turf/next_turf = reveal_hunting_track_and_get_next_turf(src)
	to_chat(user, span_notice("I reveal a track."))
	var/obj/effect/decal/track_closed_4/next_track = new(next_turf)
	next_track.last_track_direction = last_track_direction
	qdel(src)

/obj/effect/decal/track_closed_4/attack_hand(mob/living/user)
	. = ..()
	if(!ishuman(user))
		return

	var/turf/next_turf = reveal_hunting_track_and_get_next_turf(src)
	to_chat(user, span_notice("I reveal a track."))
	var/list/animal_types = list(
		/mob/living/simple_animal/hostile/retaliate/bobcat,
		/mob/living/simple_animal/hostile/retaliate/bull,
		/mob/living/simple_animal/hostile/retaliate/chicken,
		/mob/living/simple_animal/hostile/retaliate/cow,
		/mob/living/simple_animal/pet/cat/cabbit,
		/mob/living/simple_animal/hostile/retaliate/direbear,
		/mob/living/simple_animal/hostile/retaliate/fox,
		/mob/living/simple_animal/hostile/retaliate/goat,
		/mob/living/simple_animal/hostile/retaliate/goatmale,
		/mob/living/simple_animal/hostile/retaliate/mole,
		/mob/living/simple_animal/hostile/retaliate/raccoon,
		/mob/living/simple_animal/hostile/retaliate/saiga,
		/mob/living/simple_animal/hostile/retaliate/saigabuck,
		/mob/living/simple_animal/hostile/retaliate/trufflepig,
		/mob/living/simple_animal/hostile/retaliate/wolf
	)
	var/animal_type = pick(animal_types)
	new animal_type(next_turf)
	qdel(src)

SUBSYSTEM_DEF(hunting_tracks)
	name = "Hunting Tracks"
	wait = 10 MINUTES
	runlevels = RUNLEVEL_GAME

/datum/controller/subsystem/hunting_tracks/fire(resumed = 0)
	clear_hunting_track_piles()
	spawn_hunting_tracks_by_map()
