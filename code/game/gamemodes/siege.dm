/obj/structure/siege_banner
	name = "siege control point"
	desc = "Only the active point can be contested. Captured points cannot be retaken."
	layer = ABOVE_MOB_LAYER
	var/capture_radius = 3
	icon = 'icons/roguetown/misc/decoration.dmi'
	icon_state = "Psybanner-RED"
	anchored = TRUE
	density = FALSE
	resistance_flags = INDESTRUCTIBLE

/obj/structure/siege_banner/examine(mob/user)
	. = ..()
	if(!SSsiege.active)
		return
	. += "Stand within [capture_radius] tiles while conscious. Each defender cancels one raider. The majority moves progress at up to four times the solo rate."
	if(SSsiege.preparing)
		. += "Preparations are underway. Capture opens in [DisplayTimeText(max(0, SSsiege.assault_start - SSsiege.siege_time()))]."
		return
	var/index = SSsiege.points.Find(src)
	if(index < SSsiege.active_index)
		. += "Ossland has captured this point."
	else if(index > SSsiege.active_index)
		. += "Locked until Ossland captures [SSsiege.points[index - 1]]."
	else
		. += "[SSsiege.capture_state]. Ossland control [SSsiege.percent()]%. [SSsiege.attackers_near] attacking, [SSsiege.defenders_near] defending."

/// EquipRank keeps the original job type when the mind takes a subclass.
/mob/living/proc/siege_role()
	if(!mind)
		return null
	if(istype(mind.assigned_role, /datum/job/advclass) && job_type)
		return SSjob.GetJobType(job_type)
	return mind.assigned_role

/datum/siege_leader
	var/title
	var/defeat_at

/datum/siege_leader/New(mob/living/leader, role_title)
	..()
	title = role_title
	RegisterSignal(leader, COMSIG_MOB_STATCHANGE, PROC_REF(on_stat_change))
	if(leader.stat == DEAD)
		on_stat_change(leader, DEAD)

/datum/siege_leader/proc/on_stat_change(mob/living/leader, new_stat)
	SIGNAL_HANDLER
	if(new_stat == DEAD)
		if(!defeat_at)
			defeat_at = SSsiege.siege_time() + 10 MINUTES
			to_chat(world, span_boldannounce("The [title] has fallen! Revive the [title] within ten minutes or lose the siege."))
	else if(defeat_at)
		defeat_at = null
		to_chat(world, span_boldannounce("The [title] lives again! The defeat countdown has stopped."))

/obj/structure/ossland_standard
	name = "Ossland camp standard"
	desc = "Hold one heir alive and bound within three tiles for five minutes to earn a shipment of blacksteel equipment."
	icon = 'icons/roguetown/misc/decoration.dmi'
	icon_state = "Psybanner-PURPLE"
	anchored = TRUE
	density = FALSE
	resistance_flags = INDESTRUCTIBLE
	var/list/captive_deadlines = list()
	var/shipment_at
	var/supplied = FALSE
	var/list/claimed = list()

/obj/structure/ossland_standard/proc/check_captives()
	// Each heir must serve their own uninterrupted five minutes in captivity.
	var/list/current = list()
	var/earliest
	for(var/mob/living/carbon/human/heir in range(3, src))
		if(!istype(heir.siege_role(), /datum/job/prince) || heir.stat == DEAD || !heir.handcuffed || !isturf(heir.loc))
			continue
		var/id = REF(heir)
		var/deadline = captive_deadlines[id]
		if(!deadline)
			deadline = SSsiege.siege_time() + 5 MINUTES
			to_chat(world, span_boldannounce("An heir has been taken captive at the Ossland camp! Rescue them within five minutes to prevent a blacksteel shipment."))
		current[id] = deadline
		if(!earliest || deadline < earliest)
			earliest = deadline
	captive_deadlines = current
	if(shipment_at && !earliest)
		to_chat(world, span_boldannounce("Ossland holds no living heirs at camp. The supply shipment has been cancelled."))
	else if(shipment_at && earliest > shipment_at)
		to_chat(world, span_boldannounce("Another heir remains captive! Blacksteel supplies arrive in [DisplayTimeText(earliest - SSsiege.siege_time())]."))
	shipment_at = earliest
	if(shipment_at && SSsiege.siege_time() >= shipment_at)
		deliver_supplies()

/obj/structure/ossland_standard/proc/deliver_supplies()
	if(supplied)
		return
	captive_deadlines.Cut()
	supplied = TRUE
	shipment_at = null
	to_chat(world, span_boldannounce("Blacksteel supplies have arrived! Each Ossland fighter can claim one kit at the camp standard with an empty hand."))

/obj/structure/ossland_standard/examine(mob/user)
	. = ..()
	if(shipment_at)
		. += "Supplies arrive in [DisplayTimeText(max(0, shipment_at - SSsiege.siege_time()))]."
	else if(supplied)
		. += "Ossland fighters may claim one blacksteel kit here with an empty hand."

/obj/structure/ossland_standard/attack_hand(mob/living/user, list/modifiers)
	. = ..()
	if(. || !supplied || !user.client || !user.Adjacent(src) || user.incapacitated())
		return
	var/datum/job/role = user.siege_role()
	if(!role || !(FACTION_OSSLAND in role.factions))
		return
	if(claimed[user.ckey])
		to_chat(user, span_warning("You have already claimed your kit."))
		return TRUE
	claimed[user.ckey] = TRUE
	var/turf/drop = get_turf(user)
	new /obj/item/weapon/sword/blacksteel(drop)
	new /obj/item/weapon/axe/battle/blacksteel(drop)
	new /obj/item/weapon/shield/tower/metal/blacksteel(drop)
	new /obj/item/clothing/head/helmet/blacksteel/bucket(drop)
	to_chat(user, span_notice("Your blacksteel sword, battle axe, tower shield and helmet are at your feet."))
	return TRUE
