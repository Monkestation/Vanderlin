/obj/structure/fake_machine/mail_dispenser
	name = "mail dispenser"
	desc = "A wondrous machine that connects other postal networks to the city. Most outside mail arrives through it. The machine accepts signed mail slips in exchange for a reward."
	icon = 'icons/roguetown/misc/machines.dmi'
	icon_state = "mail"
	density = FALSE
	blade_dulling = DULLING_BASH
	var/stored_mail
	var/next_mail
	var/muted = FALSE
	var/mail_timer
	// These guys dont get antag datums, so we check it this way
	var/list/forbidden_jobs = list(
		"Inhumen Cleric",
		"Profane Paladin",
		"Assassin",
	)
	SET_BASE_PIXEL(0, 32)

/obj/structure/fake_machine/mail_dispenser/Initialize(mapload)
	. = ..()
	if(pick_candidate())
		stored_mail = rand(2, 4)
	mail_timer = addtimer(CALLBACK(src, PROC_REF(mail_arrived)), rand(4 MINUTES, 7 MINUTES), TIMER_STOPPABLE)

/obj/structure/fake_machine/mail_dispenser/proc/mail_arrived()
	if(pick_candidate())
		if(!muted)
			say("New mail has arrived!")
		stored_mail++
	mail_timer = addtimer(CALLBACK(src, PROC_REF(mail_arrived)), rand(4 MINUTES, 7 MINUTES), TIMER_STOPPABLE)

/obj/structure/fake_machine/mail_dispenser/proc/add_round_start_mail()
	if(QDELETED(src))
		return
	stored_mail += 3

/obj/structure/fake_machine/mail_dispenser/examine(mob/user)
	. = ..()
	if(stored_mail)
		. += "There [stored_mail > 1 ? "are" : "is"] [stored_mail] piece[stored_mail > 1 ? "s" : ""] of mail waiting to be collected. Next delivery is scheduled to be in [round(timeleft(mail_timer)/600)] minutes."
	else
		. += "There is no mail to be collected. Next delivery is scheduled to be in [round(timeleft(mail_timer)/600)] minutes."
	if(muted)
		. += "The machine is currently muted. Alt-click to unmute it."
	else
		. += "The machine is currently unmuted. Alt-click to mute it."

/obj/structure/fake_machine/mail_dispenser/attack_hand(mob/user)
	if(!ishuman(user))
		return
	if(!stored_mail)
		to_chat(user, "There is no mail to be collected. Next delivery is scheduled to be in [round(timeleft(mail_timer)/600)] minutes.")
	else
		stored_mail--
		spawn_mail(pick_candidate(), user)
		to_chat(user, "You pull out an envelope from the dispenser.")

/obj/structure/fake_machine/mail_dispenser/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(!istype(tool, /obj/item/mail_slip))
		return NONE

	var/obj/item/mail_slip/slip = tool
	if(!slip.signed)
		to_chat(user, "You need the recipient to sign the mail slip before you can send it.")
		return ITEM_INTERACT_BLOCKING

	to_chat(user, "You put the mail slip into the slot and a few coins fall out of the machine.")
	qdel(tool)
	budget2change(rand(4, 8), user)
	return ITEM_INTERACT_SUCCESS

/obj/structure/fake_machine/mail_dispenser/AltClick(mob/user, list/modifiers)
	. = ..()
	if(!ishuman(user) || !user.client)
		return
	if(!Adjacent(user))
		return
	muted = !muted
	user.balloon_alert(user, muted ? "muted" : "unmuted")

/obj/structure/fake_machine/mail_dispenser/proc/pick_candidate()
	var/list/candidates = list()

	for(var/mob/living/carbon/human/player in GLOB.player_list)
		if(!player.client || !player.mind)
			continue

		// no "mail for Bonelord McZizo" :(
		if(player.mind.has_antag_datum(/datum/antagonist/lich) \
			|| player.mind.has_antag_datum(/datum/antagonist/wretch) \
			|| player.mind.has_antag_datum(/datum/antagonist/vampire/lord) \
			|| player.mind.has_antag_datum(/datum/antagonist/blood_mage/herald) \
			|| player.mind.has_antag_datum(/datum/antagonist/bandit) \
			|| player.mind.has_antag_datum(/datum/antagonist/harlequinn) \
			|| player.mind.has_antag_datum(/datum/antagonist/skeleton/knight))
			continue
		if(player.mind.assigned_role.title in forbidden_jobs)
			continue
		if(!(get_job_category(player.mind.assigned_role) == "Wanderers"))
			candidates += player

	if(!length(candidates))
		return FALSE

	return pick(candidates)

/obj/structure/fake_machine/mail_dispenser/proc/spawn_mail(mob/living/carbon/human/candidate, mob/user)
	if(!candidate || !candidate.mind || !candidate.mind.assigned_role)
		return

	var/job_title = candidate.mind.assigned_role.get_informed_title(candidate)
	var/job_category = get_job_category(job_title)
	var/mail_type

	switch(job_category)
		if("Court")
			mail_type = /obj/item/mail/court
		if("Garrison", "Gallowband", "Inquisition")
			mail_type = /obj/item/mail/garrison
		if("Church")
			mail_type = /obj/item/mail/church
		if("Serfs")
			mail_type = /obj/item/mail/serf
		if("Company")
			mail_type = /obj/item/mail/company
		if("Peasants")
			mail_type = /obj/item/mail/peasants
		if("Apprentices")
			mail_type = /obj/item/mail/apprentices
		if("Youth")
			mail_type = /obj/item/mail/youngfolk
		else
			mail_type = /obj/item/mail/generic

	if(!mail_type)
		return

	var/obj/item/mail/new_mail = new mail_type(get_turf(src))
	new_mail.recipient = candidate.real_name
	new_mail.name = "mail to [new_mail.recipient], [candidate.mind.assigned_role.title]"
	new_mail.forceMove(get_turf(user))
	user.put_in_hands(new_mail)
