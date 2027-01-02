SUBSYSTEM_DEF(siege)
	name = "Siege"
	flags = SS_NO_INIT
	runlevels = RUNLEVEL_GAME
	wait = 1 SECONDS
	can_fire = FALSE

	/// Set when the map is ready, before jobs are equipped. Remains set for round-end checks.
	var/active = FALSE
	var/list/points = list()
	var/active_index = 1
	var/obj/structure/ossland_standard/camp
	var/turf/attacker_spawn
	var/turf/defender_spawn
	var/progress = 0
	var/duration = 60 MINUTES
	var/setup_duration = 15 MINUTES
	var/assault_start
	var/list/protected_gates = list()
	var/preparing = FALSE
	var/warned = FALSE
	var/datum/siege_leader/monarch
	var/datum/siege_leader/warlord
	var/last_tick
	var/next_wave
	var/waves = 3
	var/wave_size = 5
	var/wave_interval = 10 MINUTES
	var/recruiting = FALSE
	var/capture_duration = 3 MINUTES
	var/paused_at
	var/paused_duration = 0
	var/attackers_near = 0
	var/defenders_near = 0
	var/capture_state = "Secure"
	var/reported_state = "Secure"
	var/last_report = -10 SECONDS
	var/next_report = 0
	var/finished = FALSE

/// All objective deadlines use the same clock so a pause also freezes revivals and hostages.
/datum/controller/subsystem/siege/proc/siege_time()
	return (isnull(paused_at) ? world.time : paused_at) - paused_duration

/datum/controller/subsystem/siege/proc/set_paused(pause)
	if(pause && isnull(paused_at))
		paused_at = world.time
	else if(!pause && !isnull(paused_at))
		paused_duration += world.time - paused_at
		paused_at = null

/datum/controller/subsystem/siege/proc/prepare()
	if(active)
		return TRUE
	var/obj/structure/gate/north_gate
	var/obj/structure/gate/south_gate
	for(var/obj/structure/gate/gate in GLOB.biggates)
		switch(gate.redstone_id)
			if("towngatenorth")
				north_gate = gate
			if("towngatesouth")
				south_gate = gate
	if(!north_gate || !south_gate || north_gate.z != south_gate.z)
		return FALSE
	// Vanderlin gates extend east from their westernmost tile.
	var/turf/gatehouse = locate(south_gate.x + 1, south_gate.y + 12, south_gate.z)
	var/turf/plaza = locate(105, 115, 3)
	var/turf/throne = locate(south_gate.x + 8, south_gate.y + 131, south_gate.z)
	attacker_spawn = locate(south_gate.x + 1, south_gate.y - 10, south_gate.z)
	defender_spawn = locate(north_gate.x + 1, north_gate.y + 5, north_gate.z)
	// One tile east of the exterior gallows. Raiders still deploy by the south gate.
	var/turf/standard_tile = locate(south_gate.x - 4, south_gate.y - 21, south_gate.z)
	if(!gatehouse || !attacker_spawn || !defender_spawn || !standard_tile || !plaza || !throne)
		return FALSE
	if(!istype(get_area(plaza), /area/outdoors/town) || !istype(get_area(throne), /area/indoors/town/keep/throne))
		return FALSE
	for(var/obj/structure/gate/gate in list(north_gate, south_gate))
		protected_gates[gate] = gate.resistance_flags & INDESTRUCTIBLE
		gate.resistance_flags |= INDESTRUCTIBLE
		gate.close()
	camp = new(standard_tile)
	add_point(gatehouse, "Gatehouse")
	add_point(plaza, "Town Center", 5)
	add_point(throne, "Throne Room")
	active = TRUE
	preparing = TRUE
	return TRUE

/datum/controller/subsystem/siege/proc/add_point(turf/location, point_name, radius = 3)
	var/obj/structure/siege_banner/point = new(location)
	point.name = point_name
	point.capture_radius = radius
	points += point

/datum/controller/subsystem/siege/proc/spawn_tile(attacker)
	var/turf/origin = attacker ? attacker_spawn : defender_spawn
	var/list/options = list()
	for(var/turf/open/floor/tile in range(2, origin))
		if(get_area(tile) == get_area(origin) && !tile.is_blocked_turf())
			options += tile
	return length(options) ? pick(options) : origin

/datum/controller/subsystem/siege/proc/start()
	if(!active || can_fire || finished)
		return
	last_tick = siege_time()
	update_nextfire(reset_time = TRUE)
	can_fire = TRUE
	assault_start = siege_time() + setup_duration
	next_wave = assault_start + wave_interval
	to_chat(world, span_boldannounce("Siege preparations! Both sides have [setup_duration / (1 MINUTES)] minutes to equip and plan. Gates are locked and captures are paused. Check Status for the current objective, timers and reinforcement waves."))
	to_chat(world, span_boldannounce("Revive a fallen Monarch or Ossland Warlord within ten minutes or lose the siege. If both leaders are dead at once, the siege ends in stalemate."))

/datum/controller/subsystem/siege/proc/unlock_gates()
	for(var/obj/structure/gate/gate in protected_gates)
		if(!QDELETED(gate) && !protected_gates[gate])
			gate.resistance_flags &= ~INDESTRUCTIBLE
	protected_gates.Cut()

/datum/controller/subsystem/siege/proc/begin_assault()
	preparing = FALSE
	unlock_gates()
	var/obj/structure/siege_banner/gatehouse = points[1]
	last_tick = assault_start
	to_chat(world, span_boldannounce("Ossland can earn blacksteel supplies by holding one heir alive and bound within three tiles of the camp standard beside the exterior gallows for five minutes. Rescue any captives before their timers expire!"))
	to_chat(world, span_boldannounce("The assault begins! Gate locks are released. Ossland has [duration / (1 MINUTES)] minutes to take the Gatehouse north of the gates, Town Center at the market tables, then the Throne Room. Vanderlin wins if time runs out."))

	to_chat(world, span_boldannounce("Stand within [gatehouse.capture_radius] tiles of the Gatehouse banner. One unopposed attacker captures in [DisplayTimeText(capture_duration)]. Each conscious defender cancels one attacker. A tie pauses capture and a defender majority reverses progress. Captured points stay captured."))

/datum/controller/subsystem/siege/proc/status_lines()
	if(finished)
		return list("Siege ended. [SSticker.mode_result].")
	if(!active || isnull(assault_start))
		return list("Siege needs two ready players with High preference for Monarch and Ossland Warlord.")
	var/list/lines = list()
	if(!isnull(paused_at))
		lines += "Siege timers paused by an administrator"
	if(preparing)
		lines += "Siege preparations | Assault in [DisplayTimeText(max(0, assault_start - siege_time()), 1)]"
		var/list/route = list()
		for(var/obj/structure/siege_banner/banner in points)
			route += "[banner.name] ([banner.capture_radius] tiles)"
		lines += jointext(route, " > ")
	else
		var/obj/structure/siege_banner/banner = points[active_index]
		lines += "Siege | [DisplayTimeText(max(0, assault_start + duration - siege_time()), 1)] remaining"
		lines += "Objective [active_index]/[length(points)] | [banner.name] | [banner.capture_radius] tiles"
		lines += "[capture_state] | Ossland [percent()]% | [attackers_near] attacking, [defenders_near] defending"
	if(recruiting)
		lines += "Ossland is recruiting ghost volunteers."
	else if(waves)
		lines += "Ossland waves left: [waves] | Next in [DisplayTimeText(max(0, next_wave - siege_time()), 1)]"
	for(var/datum/siege_leader/leader in list(monarch, warlord))
		if(leader?.defeat_at)
			lines += "Revive the [leader.title] within [DisplayTimeText(max(0, leader.defeat_at - siege_time()), 1)]"
	if(camp?.shipment_at)
		lines += "Rescue the heir at the gallows | Blacksteel in [DisplayTimeText(max(0, camp.shipment_at - siege_time()), 1)]"
	else if(camp?.supplied)
		lines += "Ossland can collect blacksteel kits at the gallows."
	return lines

/datum/controller/subsystem/siege/proc/percent()
	return progress ? clamp(round(100 * progress / capture_duration), 1, 99) : 0

/datum/controller/subsystem/siege/fire(resumed = FALSE)
	if(!active || finished || !isnull(paused_at) || !SSticker.setup_done || SSticker.roundend_check_paused)
		return
	if(monarch?.defeat_at && warlord?.defeat_at)
		return end_siege("Stalemate! Both the Monarch and the Ossland Warlord have fallen")
	if(monarch?.defeat_at && siege_time() >= monarch.defeat_at)
		return end_siege("Ossland wins! The Monarch was not revived in time")
	if(warlord?.defeat_at && siege_time() >= warlord.defeat_at)
		return end_siege("Vanderlin wins! The Ossland Warlord was not revived in time")
	if(preparing)
		if(siege_time() < assault_start)
			if(!warned && siege_time() >= assault_start - 1 MINUTES)
				warned = TRUE
				to_chat(world, span_boldannounce("One minute until the assault begins!"))
			return
		begin_assault()
	var/deadline = assault_start + duration
	if(siege_time() < deadline && !camp.supplied)
		camp.check_captives()
	var/elapsed = max(0, min(siege_time(), deadline) - last_tick)
	last_tick = siege_time()
	var/obj/structure/siege_banner/banner = points[active_index]
	attackers_near = 0
	defenders_near = 0
	for(var/mob/living/carbon/human/fighter in range(banner.capture_radius, banner))
		if(!fighter.client || fighter.stat != CONSCIOUS)
			continue
		var/datum/job/job = fighter.siege_role()
		if(!job)
			continue
		if(FACTION_OSSLAND in job.factions)
			attackers_near++
		else if(FACTION_TOWN in job.factions)
			defenders_near++
	var/balance = attackers_near - defenders_near
	progress = clamp(progress + elapsed * clamp(balance, -4, 4), 0, capture_duration)
	if(progress >= capture_duration)
		capture_point()
		if(finished)
			return
	else
		if(balance > 0)
			capture_state = "Ossland capturing"
		else if(balance < 0 && progress)
			capture_state = "Vanderlin pushing back"
		else if(attackers_near && !balance)
			capture_state = "Contested"
		else
			capture_state = progress ? "Capture paused" : "Secure"
		var/changed = capture_state != reported_state
		if(siege_time() >= last_report + 10 SECONDS && (changed || (balance > 0 && siege_time() >= next_report)))
			to_chat(world, span_boldannounce("[banner.name] | [capture_state]. Ossland control [percent()]%. Within [banner.capture_radius] tiles: [attackers_near] attacking, [defenders_near] defending."))
			reported_state = capture_state
			last_report = siege_time()
			next_report = siege_time() + 30 SECONDS
	if(siege_time() >= deadline)
		return end_siege("Vanderlin held the city against Ossland")
	if(waves && siege_time() >= next_wave)
		call_wave()

/datum/controller/subsystem/siege/proc/activate_point(index)
	for(var/i in 1 to length(points))
		var/obj/structure/siege_banner/point = points[i]
		point.icon_state = i < index ? "Psybanner-PURPLE" : "Psybanner-RED"
	active_index = index
	progress = 0
	capture_state = "Secure"
	reported_state = capture_state
	attackers_near = 0
	defenders_near = 0
	last_report = -10 SECONDS
	last_tick = siege_time()

/datum/controller/subsystem/siege/proc/capture_point()
	var/obj/structure/siege_banner/banner = points[active_index]
	activate_point(active_index + 1)
	if(active_index > length(points))
		return end_siege("Ossland captured the Throne Room and conquered Vanderlin")
	var/obj/structure/siege_banner/next_point = points[active_index]
	to_chat(world, span_boldannounce("Ossland has taken the [banner.name]! The [next_point.name] is now open. Stand within [next_point.capture_radius] tiles of its banner to contest it."))

/datum/controller/subsystem/siege/proc/call_wave()
	if(!waves || recruiting || preparing || finished || !isnull(paused_at))
		return FALSE
	recruiting = TRUE
	waves--
	next_wave = siege_time() + wave_interval
	to_chat(world, span_boldannounce("Ossland is calling for reinforcements! Ghosts have 30 seconds to volunteer. Up to [wave_size] Raiders can join."))
	INVOKE_ASYNC(src, PROC_REF(reinforce), wave_size)
	return TRUE

/datum/controller/subsystem/siege/proc/end_siege(result)
	finished = TRUE
	can_fire = FALSE
	unlock_gates()
	QDEL_NULL(monarch)
	QDEL_NULL(warlord)
	SSticker.mode_result = result
	to_chat(world, span_boldannounce("Siege ended! [result]."))
	return TRUE

/datum/controller/subsystem/siege/proc/reinforce(limit)
	var/datum/job/job = SSjob.GetJobType(/datum/job/siege/raider/reinforcement)
	var/list/volunteers = pollGhostCandidates("Join the siege as an Ossland Raider?", /datum/job/siege/raider::title, poll_time = 30 SECONDS)
	var/joined = 0
	while(length(volunteers) && joined < limit && !finished && SSticker.IsRoundInProgress())
		var/mob/dead/observer/ghost = pick_n_take(volunteers)
		if(!istype(ghost) || !ghost.client || (ghost.mind?.current && ghost.mind.current.stat != DEAD))
			continue
		var/mob/living/carbon/human/raider = new(spawn_tile(TRUE))
		raider.mind_initialize()
		raider.key = ghost.key
		job.adjust_current_positions(1)
		SSjob.EquipRank(raider, job, raider.client)
		joined++
	recruiting = FALSE
	if(!finished && SSticker.IsRoundInProgress())
		to_chat(world, span_boldannounce("Ossland reinforcement wave complete. [joined] raiders arrived outside the south gate. [waves] waves remain."))

// Only a filled leadership role can start a defeat countdown. Keep tracking
// the original body through disconnects, ghosting and corpse destruction.
/datum/controller/subsystem/siege/proc/track_leader(mob/living/leader, datum/job/job)
	if(!active || finished)
		return
	if(is_lord_job(job) && !monarch)
		monarch = new(leader, "Monarch")
	else if(istype(job, /datum/job/siege/warlord) && !warlord)
		warlord = new(leader, "Ossland Warlord")

/// A leader left during setup. No assault has started, so the lobby can retry.
/datum/controller/subsystem/siege/proc/cancel_setup()
	can_fire = FALSE
	active = FALSE
	preparing = FALSE
	unlock_gates()
	QDEL_LIST(points)
	QDEL_NULL(camp)
	QDEL_NULL(monarch)
	QDEL_NULL(warlord)
	attacker_spawn = null
	defender_spawn = null

/datum/controller/subsystem/siege/stat_entry(msg)
	if(!active)
		msg = "Inactive"
	else if(finished)
		msg = "Finished"
	else if(preparing)
		msg = "Preparing"
	else
		msg = "[points[active_index]]: [percent()]% | Waves left: [waves]"
	return ..()
