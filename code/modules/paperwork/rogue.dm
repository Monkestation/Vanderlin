/obj/item/paper/scroll
	name = "parchment scroll"
	icon_state = "scroll"
	slot_flags = null
	dropshrink = 0.6
	firefuel = 30 SECONDS
	sellprice = 2
	textper = 108
	maxlen = 2000
	throw_range = 3
	var/open = FALSE
	var/old_render = TRUE

/obj/item/paper/scroll/attackby(obj/item/P, mob/living/carbon/human/user, list/modifiers)
	if(istype(P, /obj/item/natural/thorn) || istype(P, /obj/item/natural/feather))
		if(!open)
			to_chat(user, "<span class='warning'>Open me.</span>")
			return
	. = ..()

/obj/item/paper/scroll/getonmobprop(tag)
	. = ..()
	if(tag)
		if(open)
			switch(tag)
				if("gen")
					return list("shrink" = 0.3,"sx" = 0,"sy" = -1,"nx" = 13,"ny" = -1,"wx" = 4,"wy" = 0,"ex" = 7,"ey" = -1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 2,"sflip" = 0,"wflip" = 0,"eflip" = 8)
				if("onbelt")
					return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)
		else
			switch(tag)
				if("gen")
					return list("shrink" = 0.4,"sx" = 0,"sy" = 0,"nx" = 8,"ny" = 1,"wx" = 0,"wy" = 2,"ex" = 5,"ey" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = 63,"wturn" = -27,"eturn" = 63,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0)
				if("onbelt")
					return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

/obj/item/paper/scroll/attack_self(mob/user, list/modifiers)
	if(mailer)
		user.visible_message("<span class='notice'>[user] opens the missive from [mailer].</span>")
		mailer = null
		mailedto = null
		update_appearance(UPDATE_ICON_STATE | UPDATE_NAME)
		return
	if(!open)
		attack_hand_secondary(user, modifiers)
		return
	..()
	user.update_inv_hands()

/obj/item/paper/scroll/read(mob/user)
	if(!open && !isobserver(user))
		to_chat(user, "<span class='info'>Open me.</span>")
		return
	. = ..()

/obj/item/paper/scroll/show_paper_hud(mob/user)
	if(old_render)
		user << browse_rsc('html/book.png')
		var/dat = {"<!DOCTYPE HTML PUBLIC \"-//W3C//DTD HTML 4.01 Transitional//EN\" \"http://www.w3.org/TR/html4/loose.dtd\">
		<html><head><style type=\"text/css\">
		body { background-image:url('book.png');background-repeat: repeat; }</style></head><body scroll=yes>"}
		dat += "[info]<br>"
		dat += "<a href='byond://?src=[REF(src)];close=1' style='position:absolute;right:50px'>Close</a>"
		dat += "</body></html>"
		user << browse(dat, "window=reading;size=460x460;can_close=0;can_minimize=0;can_maximize=0;can_resize=0")
	else
		user.hud_used.reads.icon_state = "scroll"
		user.hud_used.reads.show()
		user.hud_used.reads.maptext = MAPTEXT(info)
		user.hud_used.reads.maptext_width = 230
		user.hud_used.reads.maptext_height = 200
		user.hud_used.reads.maptext_y = 150
		user.hud_used.reads.maptext_x = 120

	onclose(user, "reading", src)

/obj/item/paper/scroll/Initialize()
	. = ..()
	update_appearance(UPDATE_ICON_STATE | UPDATE_NAME)

/obj/item/paper/scroll/attack_self_secondary(mob/user, list/modifiers)
	attack_hand_secondary(user, modifiers)

/obj/item/paper/scroll/attack_hand_secondary(mob/user, list/modifiers)
	. = ..()
	if(. == SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN)
		return
	if(open)
		slot_flags |= ITEM_SLOT_HIP
		open = FALSE
		playsound(src, 'sound/items/scroll_close.ogg', 100, FALSE)
	else
		slot_flags &= ~ITEM_SLOT_HIP
		open = TRUE
		playsound(src, 'sound/items/scroll_open.ogg', 100, FALSE)
	update_appearance(UPDATE_ICON_STATE | UPDATE_NAME)
	user.update_inv_hands()
	return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

/obj/item/paper/scroll/update_icon_state()
	. = ..()
	if(mailer)
		icon_state = "scroll_prep"
		open = FALSE
		slot_flags |= ITEM_SLOT_HIP
		throw_range = 7
		return
	throw_range = initial(throw_range)
	if(!open)
		icon_state = "scroll_closed"
		return
	if(info)
		icon_state = "scrollwrite"
	else
		icon_state = "scroll"

/obj/item/paper/scroll/update_name()
	. = ..()
	if(mailer)
		name = "missive"
		return
	if(!open)
		name = "scroll"
	else
		name = initial(name)

/obj/item/paper/scroll/cargo
	name = "shipping order"
	icon_state = "contractunsigned"
	open = TRUE
	textper = 150
	var/signedname
	var/signedjob
	var/list/orders = list()
	var/datum/world_faction/buying_from
	var/list/fufilled_orders = list()

/obj/item/paper/scroll/cargo/Destroy()
	for(var/datum/supply_pack/SO in orders)
		orders -= SO
	return ..()

/obj/item/paper/scroll/cargo/examine(mob/user)
	. = ..()
	if(signedname)
		. += "This was signed by [signedname] the [signedjob]."

	//for each order, add up total price and display orders

/obj/item/paper/scroll/cargo/update_icon_state()
	. = ..()
	if(!open)
		icon_state = "scroll_closed"
		return ..()
	if(signedname)
		icon_state = "contractsigned"
	else
		icon_state = "contractunsigned"

/obj/item/paper/scroll/cargo/update_name()
	. = ..()
	if(!open)
		name = "scroll"
	else
		name = initial(name)

/obj/item/paper/scroll/cargo/attackby(obj/item/P, mob/living/carbon/human/user, list/modifiers)
	if(istype(P, /obj/item/natural/feather))
		if(user.is_literate() && open)
			if(signedname)
				to_chat(user, span_warning("[signedname]"))
				return
			switch(tgui_alert(usr, "Sign your name?","Sign", list("Yes","No")))
				if("No")
					return
				if("Yes")
					if(user.mind?.assigned_role)
						if(do_after(user, 2 SECONDS, src))
							signedname = user.real_name
							signedjob = user.mind.assigned_role.get_informed_title(user)
							user.visible_message(span_notice("[user] signs [src]."), span_notice("I sign [src]."))
							update_appearance(UPDATE_ICON_STATE)
							playsound(src, /datum/sound_effect/writing_pen, 100, FALSE)
							rebuild_info()

/obj/item/paper/scroll/cargo/proc/rebuild_info()
	info = null
	info += "<div style='vertical-align:top'>"

	var/faction_header = buying_from ? "[buying_from.faction_name] Manifest" : "Shipping Order"
	info += "<h2 style='color:#06080F;font-family:\"Segoe Script\"'>[faction_header]</h2>"
	info += "<hr/>"

	if(orders.len)
		info += "<ul>"
		for(var/datum/supply_pack/A in orders)
			// Determine faction local price vs fallback core value
			var/target_cost = A.cost
			if(buying_from && islist(buying_from.faction_supply_packs) && buying_from.faction_supply_packs[A.type])
				var/datum/supply_pack/faction_pack = buying_from.faction_supply_packs[A.type]
				target_cost = faction_pack.cost

			var/item_total = target_cost * orders[A]

			if(!A.contraband)
				info += "<li style='color:#06080F;font-size:11px;font-family:\"Segoe Script\"'>[A.name] x[orders[A]] - [item_total] mammons</li><br/>"
			else
				info += "<li style='color:#610018;font-size:11px;font-family:\"Segoe Script\"'>[A.name] x[orders[A]] - [item_total] mammons</li><br/>"
		info += "</ul>"

	info += "<br/></font>"

	if(signedname)
		info += "<font size=\"2\" face=\"[FOUNTAIN_PEN_FONT]\" color=#27293f>[signedname] the [signedjob] of [SSmapping.config.map_name]</font>"

	info += "</div>"

/obj/item/paper/inqslip
	name = "inquisition slip"
	base_icon_state = "slip"
	dropshrink = 0.75
	icon_state = "slip"
	obj_flags = CAN_BE_HIT
	var/signed
	var/mob/living/carbon/signee
	var/marquevalue = 2
	var/sealed
	var/waxed
	var/sliptype = 1
	var/obj/item/inqarticles/indexer/paired

/obj/item/paper/inqslip/Destroy()
	paired = null
	signee = null
	return ..()

/obj/item/paper/inqslip/read(mob/user)
	if(!user.client || !user.hud_used)
		return
	if(!user.hud_used.reads)
		return
	if(!user.can_read(src))
		return
	if(in_range(user, src) || isobserver(user))
		if(waxed)
			to_chat(user, span_notice("This writ has been signed by [signee.real_name], sealed with redtallow, and can now be mailed back through the Hermes. The Archbishop will be pleased with this one."))
		if(signed)
			to_chat(user, span_notice("This writ has been signed by [signee.real_name], and can now be mailed back through the Hermes. Sealing it with redtallow would garner more favor from the Archbishop."))
		else if(signee)
			to_chat(user, span_notice("This writ is intended to be signed by [signee.real_name]."))
		else
			to_chat(user, span_notice("This writ has not yet been signed."))

/obj/item/paper/inqslip/accusation
	name = "accusation"
	desc = "A writ of religious suspicion, printed on Grenzelhoftian parchment: one signed not in ink, but blood. Press the accusation against your own bleeding wound in order to obtain a signature. Then pair it with an INDEXER full of the accused's blood. Once done, it is ready to be mailed back to the Oratorium. Fold and seal it, it's only proper."
	marquevalue = 4
	sliptype = 0

/obj/item/paper/inqslip/confession
	name = "confession"
	base_icon_state = "confession"
	marquevalue = 6
	desc = "A writ of religious guilt, printed on Grenzelhoftian parchment: one signed not in ink, but blood. Press the confession against a suspect's bleeding wound, in order to obtain their signature. Once done, it is ready to be mailed back to the Oratorium. Fold and seal it, it's only proper."
	sliptype = 2
	var/bad_type // Type of crime confessed to
	var/antag // Specific antagonist type
	var/false_confession

/obj/item/paper/inqslip/confession/attemptsign(mob/user, mob/living/carbon/human/M)
	// Check if they've confessed via torture
	to_chat(M, span_notice("You hold the confession paper up to [user.p_their()] bleeding wound."))

	var/forced_signing = HAS_TRAIT(user, TRAIT_HAS_CONFESSED)

	if(user.stat == DEAD)
		to_chat(M, span_warning("This one has little to confess, other than being dead."))
		return

	if(paired)
		if(paired.subject != user)
			to_chat(M, span_warning("Why am I trying to make them sign this with the wrong [paired] paired with it?"))
			return
		else if(forced_signing || (tgui_alert(user, "SIGN THE CONFESSION?", "CONFIRM OR DENY", list("YES", "NO")) != "NO"))
			signed = TRUE
			signee = user
			marquevalue += 2
			REMOVE_TRAIT(user, TRAIT_HAS_CONFESSED, TRAIT_GENERIC)
			update_appearance()

	else if(tgui_alert(user, "SIGN THE CONFESSION?", "CONFIRM OR DENY", list("YES", "NO")) != "NO")
		signed = TRUE
		signee = user
		marquevalue += 2
		REMOVE_TRAIT(user, TRAIT_HAS_CONFESSED, TRAIT_GENERIC)
		update_appearance()

/obj/item/paper/inqslip/arrival
	name = "arrival slip"
	desc = "A writ of arrival, printed on Grenzelhoftian parchment: one signed not in ink, but blood. Intended for one person and one person only. Press the slip against one's own weeping wounds in order to obtain a fitting signature. Once done, it is ready to be mailed back to the Oratorium."

/obj/item/paper/inqslip/arrival/ortho
	marquevalue = 4

/obj/item/paper/inqslip/arrival/inq
	marquevalue = 10

/obj/item/paper/inqslip/arrival/abso
	marquevalue = 6

/obj/item/paper/inqslip/proc/attemptsign(mob/user, mob/living/carbon/human/M)
	if(tgui_alert(user, "SIGN THE SLIP?", "CONFIRM OR DENY", list("YES", "NO")) != "NO")
		signed = TRUE
		signee = user
		update_appearance()

/obj/item/paper/inqslip/interact_with_atom(atom/interacting_with, mob/living/user, list/modifiers)
	if(!ishuman(interacting_with))
		return NONE

	var/mob/living/M = interacting_with

	if(sealed)
		return ITEM_INTERACT_BLOCKING

	if(signed)
		to_chat(user, span_warning("It's already been signed."))
		return ITEM_INTERACT_BLOCKING

	if(paired && !paired.full)
		to_chat(user, span_warning("I should separate [paired] from [src] before signing it."))
		return ITEM_INTERACT_BLOCKING

	if(sliptype != 2)
		if(M != user)
			to_chat(user, span_warning("This is meant to be signed by the holder."))
			return ITEM_INTERACT_BLOCKING

	if(!M.get_bleed_rate())
		to_chat(user, span_warning("It must be signed in blood."))
		return ITEM_INTERACT_BLOCKING

	if(sliptype == 1)
		if(signee == M)
			attemptsign(user)
		else
			to_chat(user, span_warning("This slip isn't meant for me."))

	else if(!sliptype)
		attemptsign(user)
	else
		attemptsign(M, user)

	return ITEM_INTERACT_SUCCESS

/obj/item/paper/inqslip/attack_self(mob/user)
	if(!signed)
		to_chat(user, span_warning("It hasn't been signed yet. Why would I seal it?"))
		return
	if(waxed)
		to_chat(user, span_notice("It's been sealed. It's ready to send back to the Oratorium."))
		return
	else if(!sealed)
		sealed = TRUE
		update_appearance()
	else
		sealed = FALSE
		update_appearance()

/obj/item/paper/inqslip/attack_hand_secondary(mob/user, list/modifiers)
	. = ..()
	if(paired)
		if(!user.get_active_held_item())
			user.put_in_active_hand(paired, user.active_hand_index)
			paired = null
			update_appearance()
		return TRUE

/obj/item/paper/inqslip/update_icon_state()
	. = ..()
	throw_range = initial(throw_range)
	if(!sealed)
		if(paired)
			if(!paired.full)
				icon_state = "[base_icon_state]_indexer"
			else
				icon_state = "[base_icon_state]_indexer[signed ? "_signed" : "_blood"]"
		else
			icon_state = "[base_icon_state][signed ? "_signed" : ""]"
	else
		if(!waxed)
			icon_state = "[base_icon_state]_unsealed"
		else
			icon_state = "[base_icon_state]_sealed"
	return

/obj/item/paper/inqslip/arrival/equipped(mob/user, slot, initial)
	. = ..()
	if(!signee)
		signee = user

/obj/item/paper/inqslip/attacked_by(obj/item/I, mob/living/user)
	if(istype(I, /obj/item/clothing/ring/signet))
		if(waxed)
			to_chat(user, span_warning("[src] has already been marked."))
			return
		var/obj/item/clothing/ring/signet/S = I
		if(S.tallowed && sealed)
			waxed = TRUE
			update_appearance()
			S.tallowed = FALSE
			S.update_appearance()
			playsound(src, 'sound/items/inqslip_sealed.ogg', 75, TRUE, 4)
			marquevalue += 2
		else if(S.tallowed && !sealed)
			to_chat(user,  span_warning("I need to fold the [src] first."))
		else
			to_chat(user,  span_warning("The ring hasn't been waxed."))

	if(sliptype != 1)
		if(istype(I, /obj/item/inqarticles/indexer))
			var/obj/item/inqarticles/indexer/Q = I
			if(paired)
				return
			if(!Q.subject)
				if(signed)
					to_chat(user, span_warning("I should fill [Q] before pairing it with [src]."))
					return
				else
					paired = Q
					user.transferItemToLoc(Q, src, TRUE)
					update_appearance()
			else if(Q.subject && Q.full)
				if(sliptype == 2)
					if(Q.subject == signee)
						paired = Q
						user.transferItemToLoc(Q, src, TRUE)
						update_appearance()
					else
						if(signed)
							to_chat(user, span_warning("[Q] doesn't contain the blood of the one who signed [src]."))
						else
							to_chat(user, span_warning("I should get a signature before pairing [Q] with [src]."))
						return
				else
					paired = Q
					user.transferItemToLoc(Q, src, TRUE)
					update_appearance()
			else
				to_chat(user,  span_warning("[Q] isn't completely full."))

/obj/item/merctoken
	name = "mercenary token"
	desc = "A small, palm-fitting bound scroll - a miniature writ of commendation for a mercenary under MGE."
	icon_state = "merctoken"
	icon = 'icons/roguetown/items/misc.dmi'
	w_class = WEIGHT_CLASS_TINY
	dropshrink = 0.5
	firefuel = 30 SECONDS
	sellprice = 2
	throwforce = 0
	slot_flags = ITEM_SLOT_HIP|ITEM_SLOT_MOUTH
	var/signee = null
	var/signeejob = null

/obj/item/merctoken/examine(mob/user)
	. = ..()
	if(!signee)
		. += span_info("Present to a Guild representative for signing.")
	else
		. += span_info("SIGNEE: [signee], [signeejob] of Vanderlin.")

/obj/item/merctoken/attackby(obj/item/P, mob/living/carbon/human/user, list/modifiers)
	if(istype(P, /obj/item/natural/thorn) || istype(P, /obj/item/natural/feather))
		if(!user.can_read(src))
			to_chat(user, span_warning("Even a reader would find these verba incomprehensible."))
			return
		if(signee)
			to_chat(user, span_warning("This token has already been signed."))
			return
		if(!is_tomb_warden_job(user.mind.assigned_role) && !is_merchant_job(user.mind.assigned_role))
			if(is_mercenary_job(user.mind.assigned_role))
				to_chat(user, span_warning("I can not sign my own commendation."))
			else
				to_chat(user, span_warning("This is incomprehensible."))
			return
		else
			signee = user.real_name
			signeejob = user.mind.assigned_role.get_informed_title(user)
			visible_message(span_warning("[user] writes [user.p_their()] name on [src]."))
			playsound(src, /datum/sound_effect/writing_pen, 100, FALSE)
			return

/obj/item/frumentarii
	name = "frumentarii scroll"
	desc = "An enchanted scroll, showing a list of the hand's fingers. Strike a candidate with this to allow them servitude. Use a writing utensil to cross out a finger."
	icon = 'icons/roguetown/items/misc.dmi'
	icon_state = "frumentarii_scroll"
	throwforce = 0
	w_class = WEIGHT_CLASS_TINY
	throw_range = 2
	throw_speed = 1
	slot_flags = null
	resistance_flags = FIRE_PROOF // let's maybe not burn this

	var/max_agents = 5

/obj/item/frumentarii/examine(mob/user)
	. = ..()
	if(!HAS_MIND_TRAIT(user, TRAIT_KNOWCOURTAGENTS))
		ADD_TRAIT(user.mind, TRAIT_KNOWCOURTAGENTS, TRAIT_GENERIC)
		user.playsound_local(user, 'sound/misc/notice (2).ogg', 100, FALSE)
		to_chat(user, span_smallgreen("I now know the names and faces of the Court Agents working in the Kingdom"))
	if(!length(GLOB.court_agents))
		to_chat(user, span_notice("There are no agents on the list currently in the Kingdom"))
	else
		to_chat(user, span_notice("Here are the currently active agents:"))
		for(var/name in GLOB.court_agents)
			to_chat(user, span_notice(name))

/obj/item/frumentarii/interact_with_atom(atom/interacting_with, mob/living/user, list/modifiers)
	if(!isliving(interacting_with))
		return NONE

	if(!HAS_TRAIT(user, TRAIT_NOBLE_BLOOD) && !HAS_TRAIT(user, TRAIT_NOBLE_POWER))
		return

	var/mob/living/M = interacting_with

	if(!M.client)
		return NONE

	if(M.real_name in GLOB.court_agents)
		balloon_alert(user, "already an agent!")
		return ITEM_INTERACT_BLOCKING

	if(M.real_name in GLOB.ex_court_agents)
		balloon_alert(user, "already an agent!")
		return ITEM_INTERACT_BLOCKING

	if(length(GLOB.court_agents) >= max_agents)
		balloon_alert(user, "too many fingers!")
		return ITEM_INTERACT_BLOCKING

	if(ishuman(M))
		var/mob/living/carbon/human/H = M
		if(H.family_datum == SSfamilytree.ruling_family)
			balloon_alert(user, "can't turn royalty!")
			return ITEM_INTERACT_BLOCKING

	var/choice = tgui_alert(M, "Do you wish to become one of the Hand's fingers?", "Binding Contract", DEFAULT_INPUT_CHOICES)
	if(choice != CHOICE_YES)
		return

	GLOB.court_agents += M.real_name
	ADD_TRAIT(M, TRAIT_COURTAGENT, TRAIT_GENERIC)
	ADD_TRAIT(M, TRAIT_KNOW_COURTAGENT_DOORS, TRAIT_GENERIC)

	if(!HAS_TRAIT(M, TRAIT_KNOWCOURTAGENTS))
		ADD_TRAIT(M.mind, TRAIT_KNOWCOURTAGENTS, TRAIT_GENERIC)
		M.playsound_local(M, 'sound/misc/notice (2).ogg', 100, FALSE)
		to_chat(M, span_smallgreen("I now know the names and faces of the Court Agents working in the Kingdom"))

	return ITEM_INTERACT_SUCCESS

/obj/item/frumentarii/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(user.cmode)
		return NONE

	if(!istype(tool, /obj/item/natural/thorn) && !istype(tool, /obj/item/natural/feather))
		return NONE

	var/choice = tgui_alert(user, "What would you like to do?", "Reattach/Sever Finger", list("Reattach", "Sever"))
	if(!choice)
		return ITEM_INTERACT_BLOCKING

	switch(choice)
		if("Reattach")
			if(length(GLOB.ex_court_agents) <= 0)
				balloon_alert(user, "there are no Ex-Fingers to reattach.")
				return ITEM_INTERACT_BLOCKING

			var/reattachChoice = tgui_input_list(user, "Reattach a Finger", "THE LIST", GLOB.ex_court_agents)
			if(!reattachChoice || QDELETED(src) || QDELETED(user))
				return ITEM_INTERACT_BLOCKING

			GLOB.ex_court_agents -= reattachChoice
			GLOB.court_agents += reattachChoice
			playsound(src, /datum/sound_effect/writing_pen, 50, FALSE, -4, ignore_walls = FALSE)
			return ITEM_INTERACT_SUCCESS

		if("Sever")
			if(length(GLOB.court_agents) <= 0)
				balloon_alert(user, "there are no Fingers to sever.")
				return ITEM_INTERACT_BLOCKING

			var/severChoice = tgui_input_list(user, "Sever a Finger", "THE LIST", GLOB.court_agents)
			if(!severChoice || QDELETED(src) || QDELETED (user))
				return ITEM_INTERACT_BLOCKING

			GLOB.court_agents -= severChoice
			GLOB.ex_court_agents += severChoice
			playsound(src, /datum/sound_effect/writing_pen, 50, FALSE, -4, ignore_walls = FALSE)
			return ITEM_INTERACT_SUCCESS

/obj/item/paper/scroll/keep_plans
	name = "keep architectural drawings"
	desc = "Paper etched with the floor plans for the entire keep."

/obj/item/paper/scroll/keep_plans/read(mob/user)
	if(!user.mind)
		return
	to_chat(user, span_purple("<b>These look like secret passages...</b>"))
	ADD_TRAIT(user.mind, TRAIT_KNOW_KEEP_DOORS, "[type]")
	user.playsound_local(user, 'sound/misc/notice (2).ogg', 100, FALSE)

/obj/item/paper/scroll/rous_plans
	name = "rous tunnel drawings"
	desc = "Paper etched with a winding mess of tunnels."

/obj/item/paper/scroll/rous_plans/read(mob/user)
	if(!user.mind)
		return
	to_chat(user, span_purple("<b>These look like secret passages...</b>"))
	ADD_TRAIT(user.mind, TRAIT_KNOW_ROUS_DOORS, "[type]")
	user.playsound_local(user, 'sound/misc/notice (2).ogg', 100, FALSE)

/obj/item/paper/scroll/dream_cave_map
	name = "map to the dream cave"
	desc = "A paper etching map to find the Dream Cave of the Lunar Oracle."

/obj/item/paper/scroll/dream_cave_map/read(mob/user)
	if(!user.mind)
		return
	to_chat(user, span_purple("<b>Wisdom will be found...</b>"))
	ADD_TRAIT(user, TRAIT_DREAM_CAVE, "[type]")
	user.playsound_local(user, 'sound/misc/notice (2).ogg', 100, FALSE)

/obj/item/paper/scroll/sold_manifest
	name = "shipping manifest"
	var/list/count = list()
	var/list/items = list()

/obj/item/paper/scroll/sold_manifest/proc/rebuild_info()
	info = null
	info += "<div style='vertical-align:top'>"
	info += "<h2 style='color:#06080F;font-family:\"Segoe Script\"'>Sold Items</h2>"
	info += "<hr/>"

	if(length(items))
		for(var/real_name in items)
			info += "<li style='color:#06080F;font-size:11px;font-family:\"Segoe Script\"'>[count[real_name]]x[real_name] - [items[real_name]] mammons</li><br/>"

	info += "</div>"


/obj/item/paper/scroll/sell_price_changes
	name = "updated purchasing prices"
	icon_state = "contractsigned"
	var/list/sell_prices
	var/writers_name
	var/merchant_faction

/obj/item/paper/scroll/sell_price_changes/Initialize(mapload, list/prices, faction_name)
	. = ..()

	merchant_faction = faction_name
	if(!merchant_faction)
		merchant_faction = pick("Heartfelt", "Zalad", "Grenzelhoft", "Kingsfield")

	sell_prices = prices
	if(!length(sell_prices))
		sell_prices = generated_test_data()
	writers_name = pick( file2list("strings/rt/names/human/humnorm.txt") )
	rebuild_info()

/obj/item/paper/scroll/sell_price_changes/update_icon_state()
	. = ..()
	if(open)
		icon_state = "contractsigned"
	else
		icon_state = "scroll_closed"

/obj/item/paper/scroll/sell_price_changes/update_name()
	. = ..()
	if(open)
		name = initial(name)
	else
		name = "scroll"

/obj/item/paper/scroll/sell_price_changes/proc/rebuild_info()
	info = null
	info += "<div style='vertical-align:top'>"
	info += "<h2 style='color:#06080F;font-family:\"Segoe Script\"'>Purchasing Prices</h2>"
	info += "<hr/>"

	if(!sell_prices)
		return
	if(sell_prices.len)
		info += "<ul>"
		for(var/atom/type_path as anything in sell_prices)
			var/list/prices = sell_prices[type_path]
			info += "<li style='color:#06080F;font-size:9px;font-family:\"Segoe Script\"'>[initial(type_path.name)] [prices[1]] > [prices[2]] mammons</li><br/>"
		info += "</ul>"

	info += "<br/></font>"

	info += "<font size=\"2\" face=\"[FOUNTAIN_PEN_FONT]\" color=#27293f>[writers_name] Shipwright of [merchant_faction]</font>"
	info += "<br/>"
	info += "<font size=\"2\" face=\"[FOUNTAIN_PEN_FONT]\" color=#27293f>Time: [gameTimestamp("hh:mm:ss", world.time - SSticker.round_start_time)]</font>"
	info += "</div>"

/obj/item/paper/scroll/sell_price_changes/proc/generated_test_data()

	var/list/prices = list()
	for(var/i = 1 to rand(2, 4))
		var/datum/supply_pack/pack = pick(SSmerchant.supply_packs)
		if(islist(pack.contains))
			continue
		var/path = pack.contains
		if(!path)
			continue
		prices |= path
		var/starting_rand  = rand(100, 50)
		prices[path] = list("[starting_rand]", "[round(starting_rand * 0.5, 1)]")
	sell_prices = prices


////// MAIL //////

/obj/item/mail_slip
	name = "mail slip"
	desc = "A slip of paper with a name on it. It can be signed and sent back through the mail dispenser for a small reward."
	icon_state = "slip_mail"
	icon = 'icons/roguetown/items/misc.dmi'
	w_class = WEIGHT_CLASS_TINY
	throwforce = 0
	var/recipient = ""
	var/signed = FALSE

/obj/item/mail_slip/examine(mob/user)
	. = ..()
	if(recipient)
		. += span_info("This mail is addressed to [recipient].")
	else
		. += span_info("This mail has no recipient.")
	if(signed)
		. += span_info("This mail slip has been signed.")
	else
		. += span_info("This mail slip has not been signed.")

/obj/item/mail_slip/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(!istype(tool, /obj/item/natural/thorn) && !istype(tool, /obj/item/natural/feather))
		return NONE
	if(signed)
		to_chat(user, span_warning("This slip is already signed."))
		return NONE
	if(user.real_name != recipient)
		to_chat(user, span_warning("This slip isn't meant for me."))
		return ITEM_INTERACT_BLOCKING

	signed = TRUE
	to_chat(user, span_notice("You sign the slip."))
	playsound(src, /datum/sound_effect/writing_pen, 50, FALSE)
	return ITEM_INTERACT_SUCCESS

/obj/item/mail
	name = "mail"
	desc = "I wonder who it is from?"
	icon_state = "mail_w_slip"
	icon = 'icons/roguetown/items/misc.dmi'
	w_class = WEIGHT_CLASS_SMALL
	throwforce = 0
	var/list/possible_contents = list(/obj/item/coin/copper)
	var/list/real_contents = list()
	var/item_amount = 2
	var/recipient = null
	var/slip_attached = TRUE
	var/signed = FALSE
	resistance_flags = FLAMMABLE
	grid_height = 32
	grid_width = 32
	item_weight = 100 GRAMS

/obj/item/mail/Initialize()
	. = ..()
	for(var/i = 1 to item_amount)
		var/item_type = pick(possible_contents)
		if(!item_type)
			continue
		var/obj/item/item = new item_type(src)
		real_contents += item

/obj/item/mail/examine(mob/user)
	. = ..()
	if(recipient)
		. += span_info("This mail is addressed to [recipient].")
	else
		. += span_info("This mail has no recipient.")

	if(slip_attached)
		if(signed)
			. += span_info("This mail's slip is attached and has been signed.")
		else
			. += span_info("This mail's slip is attached and and unsigned.")
	else
		. += span_info("This mail's slip has been ripped off.")

/obj/item/mail/update_icon_state()
	. = ..()
	if(slip_attached)
		icon_state = "mail_w_slip"
	else
		icon_state = "paper_prep"

/obj/item/mail/attack_self(mob/user)
	if(user.real_name != recipient)
		to_chat(user, "You don't want to open up another person's mail, that's an invasion of their privacy!")
		return

	if(slip_attached)
		slip_attached = FALSE
		update_appearance(UPDATE_ICON_STATE)
		var/obj/item/mail_slip/slip = new /obj/item/mail_slip
		if(signed)
			slip.signed = TRUE
		slip.recipient = recipient
		user.put_in_hands(slip)
		return

	if(do_after(user, 1 SECONDS, target = user) && !QDELETED(src))
		to_chat(user, "You begin to open the envelope.")
		playsound(loc, 'sound/foley/paper_ripped.ogg', 90, TRUE)
		user.dropItemToGround(src)
		for(var/obj/item/I in real_contents)
			if(istype(I, /obj/item/coin))
				var/obj/item/coin/coin = I
				switch(coin.type)
					if(/obj/item/coin/copper)
						coin.set_quantity(rand(5, 8))
					if(/obj/item/coin/silver)
						coin.set_quantity(rand(2, 4))
					if(/obj/item/coin/gold)
						coin.set_quantity(rand(2, 3))
			if(istype(I, /obj/item/paper))
				var/obj/item/paper/paper = I
				paper.info = html_decode(pick(file2list("strings/rt/mail.txt")))
				paper.update_appearance(UPDATE_ICON_STATE)
			user.put_in_hands(I)
		qdel(src)

/obj/item/mail/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(!istype(tool, /obj/item/natural/thorn) && !istype(tool, /obj/item/natural/feather))
		return NONE
	if(signed)
		to_chat(user, span_warning("This mail's slip is already signed."))
		return NONE
	if(!slip_attached)
		to_chat(user, span_warning("This mail's slip is ripped off."))
		return NONE

	if(user.real_name != recipient)
		to_chat(user, span_warning("This mail isn't meant for me."))
		return ITEM_INTERACT_BLOCKING

	signed = TRUE
	to_chat(user, span_notice("You sign the slip on the mail."))
	playsound(src, /datum/sound_effect/writing_pen, 50, FALSE)
	return ITEM_INTERACT_SUCCESS

/obj/item/mail/generic
	possible_contents = list(
		/obj/item/coin/gold,
		/obj/item/coin/silver,
		/obj/item/statue/bronze/figurine,
		/obj/item/child_toy/stick_doll,
		/obj/item/child_toy/soft_toy/bear,
		/obj/item/needle,
		/obj/item/flint,
		/obj/item/repair_kit/cloth,
		/obj/item/repair_kit/metal,
		/obj/item/reagent_containers/food/snacks/hardtack,
		/obj/item/paper,
	)

/obj/item/mail/court
	possible_contents = list(
		/obj/item/coin/silver,
		/obj/item/coin/gold,
		/obj/item/statue/gold/figurine,
		/obj/item/flint,
		/obj/item/needle,
		/obj/item/child_toy/soft_toy/bear,
		/obj/item/child_toy/toy_soldier/soldier,
		/obj/item/child_toy/toy_soldier/magos,
		/obj/item/child_toy/toy_soldier/archer,
		/obj/item/perfume/random,
		/obj/item/soap/bath,
		/obj/item/storage/fancy/cigarettes/tinzig,
		/obj/item/clothing/ring/silver,
		/obj/item/statue/silver/comb,
		/obj/item/paper,
	)

/obj/item/mail/garrison // GB and inq too
	possible_contents = list(
		/obj/item/coin/silver,
		/obj/item/coin/gold,
		/obj/item/statue/silver/figurine,
		/obj/item/flint,
		/obj/item/needle,
		/obj/item/storage/fancy/cigarettes/zig,
		/obj/item/soap,
		/obj/item/natural/cloth/bandage,
		/obj/item/orphan_toy/knight,
		/obj/item/reagent_containers/food/snacks/hardtack,
		/obj/item/repair_kit/metal,
		/obj/item/repair_kit/cloth,
		/obj/item/paper,
	)

/obj/item/mail/church
	possible_contents = list(
		/obj/item/coin/silver,
		/obj/item/coin/gold,
		/obj/item/statue/gold/figurine,
		/obj/item/flint,
		/obj/item/needle,
		/obj/item/perfume/random,
		/obj/item/storage/fancy/cigarettes/tinzig,
		/obj/item/clothing/neck/psycross/divine,
		/obj/item/clothing/neck/psycross/unfinished,
		/obj/item/handheld_bell,
		/obj/item/paper,
	)

/obj/item/mail/serf
	possible_contents = list(
		/obj/item/coin/silver,
		/obj/item/coin/gold,
		/obj/item/child_toy/stick_doll,
		/obj/item/flint,
		/obj/item/needle,
		/obj/item/child_toy/soft_toy/bear,
		/obj/item/weapon/knife/scissors,
		/obj/item/weapon/chisel/iron,
		/obj/item/repair_kit/cloth,
		/obj/item/reagent_containers/food/snacks/hardtack,
		/obj/item/weapon/knife/villager,
		/obj/item/paper,
	)

/obj/item/mail/company
	possible_contents = list(
		/obj/item/coin/silver,
		/obj/item/coin/gold,
		/obj/item/statue/gold/figurine,
		/obj/item/flint,
		/obj/item/needle,
		/obj/item/perfume/random,
		/obj/item/storage/fancy/cigarettes/tinzig,
		/obj/item/clothing/face/cigarette/rollie/nicotine/zigar,
		/obj/item/statue/silver/comb,
		/obj/item/clothing/ring/silver,
		/obj/item/paper,
	)

/obj/item/mail/peasants
	possible_contents = list(
		/obj/item/coin/copper,
		/obj/item/coin/silver,
		/obj/item/child_toy/stick_doll,
		/obj/item/flint,
		/obj/item/needle,
		/obj/item/weapon/knife/scissors,
		/obj/item/weapon/chisel/iron,
		/obj/item/repair_kit/cloth,
		/obj/item/clothing/face/cigarette/rollie/nicotine,
		/obj/item/reagent_containers/food/snacks/hardtack,
		/obj/item/weapon/knife/villager,
		/obj/item/paper,
	)

/obj/item/mail/apprentices
	possible_contents = list(
		/obj/item/coin/silver,
		/obj/item/flint,
		/obj/item/storage/fancy/cigarettes/tinzig,
		/obj/item/clothing/ring/silver,
		/obj/item/orphan_toy/saiga,
		/obj/item/child_toy/stick_doll,
		/obj/item/child_toy/soft_toy/doll,
		/obj/item/weapon/knife/scissors,
		/obj/item/weapon/chisel/iron,
		/obj/item/reagent_containers/food/snacks/hardtack,
		/obj/item/paper,
	)

/obj/item/mail/youngfolk
	possible_contents = list(
		/obj/item/coin/copper,
		/obj/item/coin/silver,
		/obj/item/statue/bronze/figurine,
		/obj/item/flint,
		/obj/item/child_toy/soft_toy/doll,
		/obj/item/child_toy/soft_toy/bear,
		/obj/item/child_toy/stick_doll,
		/obj/item/orphan_toy/wizard,
		/obj/item/reagent_containers/food/snacks/hardtack,
		/obj/item/paper,
	)
