SUBSYSTEM_DEF(pathfinder)
	name = "Pathfinder"
	init_order = INIT_ORDER_PATH
	flags = SS_NO_FIRE
	var/datum/flowcache/mobs
	var/datum/flowcache/circuits

/datum/controller/subsystem/pathfinder/Initialize()
	init_nav_library()
	mobs = new(10)
	circuits = new(3)
	return ..()

/// Each search owns a timer ID, so a late completion cannot free a reused slot.
/datum/flowcache
	var/list/flow

/datum/flowcache/New(capacity)
	. = ..()
	flow = new/list(capacity)

/datum/flowcache/proc/getfree(atom/requester)
	for(var/slot in 1 to length(flow))
		if(flow[slot])
			continue
		var/timer_id = addtimer(CALLBACK(src, PROC_REF(toolong), slot, requester), 15 SECONDS, TIMER_STOPPABLE)
		flow[slot] = timer_id
		return timer_id
	return null

/datum/flowcache/proc/toolong(slot, atom/requester)
	flow[slot] = null
	log_game("Pathfinder route took longer than 15 seconds for [requester]")

/datum/flowcache/proc/found(timer_id)
	var/slot = flow.Find(timer_id)
	if(!slot)
		return
	flow[slot] = null
	deltimer(timer_id)
