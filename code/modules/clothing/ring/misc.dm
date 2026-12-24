
/obj/item/clothing/ring/silver
	name = "silver ring"
	icon_state = "ring_s"
	sellprice = 33

/obj/item/clothing/ring/silver/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/silver)

/obj/item/clothing/ring/silver/makers_guild
	name = "makers' ring"
	desc = "The wearer is a proud member of the Makers' guild."
	icon_state = "guild_mason"
	sellprice = 0

/obj/item/clothing/ring/silver/dorpel
	name = "dorpel ring"
	icon_state = "s_ring_diamond"
	sellprice = 140

/obj/item/clothing/ring/silver/blortz
	name = "blortz ring"
	icon_state = "s_ring_quartz"
	sellprice = 110

/obj/item/clothing/ring/silver/saffira
	name = "saffira ring"
	icon_state = "s_ring_sapphire"
	sellprice = 95

/obj/item/clothing/ring/silver/gemerald
	name = "gemerald ring"
	icon_state = "s_ring_emerald"
	sellprice = 80

/obj/item/clothing/ring/silver/toper
	name = "toper ring"
	icon_state = "s_ring_topaz"
	sellprice = 65

/obj/item/clothing/ring/silver/rontz
	name = "rontz ring"
	icon_state = "s_ring_ruby"
	sellprice = 130

/obj/item/clothing/ring/gold
	name = "gold ring"
	icon_state = "ring_g"
	sellprice = 70

/obj/item/clothing/ring/gold/guild_mercator
	name = "Mercator ring"
	desc = "The wearer is a proud member of the Mercator guild."
	icon_state = "guild_mercator"
	sellprice = 0

/obj/item/clothing/ring/gold/dorpel
	name = "dorpel ring"
	icon_state = "g_ring_diamond"
	sellprice = 270

/obj/item/clothing/ring/gold/blortz
	name = "blortz ring"
	icon_state = "g_ring_quartz"
	sellprice = 245

/obj/item/clothing/ring/gold/saffira
	name = "saffira ring"
	icon_state = "g_ring_sapphire"
	sellprice = 200

/obj/item/clothing/ring/gold/gemerald
	name = "gemerald ring"
	icon_state = "g_ring_emerald"
	sellprice = 195

/obj/item/clothing/ring/gold/toper
	name = "toper ring"
	icon_state = "g_ring_topaz"
	sellprice = 180

/obj/item/clothing/ring/gold/rontz
	name = "rontz ring"
	icon_state = "g_ring_ruby"
	sellprice = 255

/obj/item/clothing/ring/jade
	name = "joapstone ring"
	icon_state = "ring_jade"
	sellprice = 60

/obj/item/clothing/ring/coral
	name = "aoetal ring"
	icon_state = "ring_coral"
	sellprice = 70

/obj/item/clothing/ring/onyxa
	name = "onyxa ring"
	icon_state = "ring_onyxa"
	sellprice = 40

/obj/item/clothing/ring/shell
	name = "shell ring"
	icon_state = "ring_shell"
	sellprice = 20

/obj/item/clothing/ring/amber
	name = "petriamber ring"
	icon_state = "ring_amber"
	sellprice = 20

/obj/item/clothing/ring/turq
	name = "ceruleabaster ring"
	icon_state = "ring_turq"
	sellprice = 85

/obj/item/clothing/ring/rose
	name = "rosellusk ring"
	icon_state = "ring_rose"
	sellprice = 25

/obj/item/clothing/ring/opal
	name = "opaloise ring"
	icon_state = "ring_opal"
	sellprice = 90

/obj/item/clothing/ring/active
	var/active = FALSE
	desc = "Unfortunately, like most magic rings, it must be used sparingly. (Right-click me to activate)"
	var/cooldowny
	var/cdtime
	var/activetime
	var/activate_sound
	abstract_type = /obj/item/clothing/ring/active

/obj/item/clothing/ring/active/attack_hand_secondary(mob/user, list/modifiers)
	. = ..()
	if(. == SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN)
		return
	if(loc != user)
		return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN
	if(cooldowny)
		if(world.time < cooldowny + cdtime)
			to_chat(user, "<span class='warning'>Nothing happens.</span>")
			return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN
	user.visible_message("<span class='warning'>[user] twists the [src]!</span>")
	if(activate_sound)
		playsound(user, activate_sound, 50, FALSE, -1)
	cooldowny = world.time
	addtimer(CALLBACK(src, PROC_REF(demagicify)), activetime)
	active = TRUE
	update_appearance(UPDATE_ICON_STATE)
	activate(user)
	return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

/obj/item/clothing/ring/active/proc/activate(mob/user)
	user.update_inv_ring()

/obj/item/clothing/ring/active/proc/demagicify()
	active = FALSE
	update_appearance(UPDATE_ICON_STATE)
	if(ismob(loc))
		var/mob/user = loc
		user.visible_message("<span class='warning'>The ring settles down.</span>")
		user.update_inv_ring()


/obj/item/clothing/ring/active/nomag
	name = "ring of null magic"
	icon_state = "ruby"
	activate_sound = 'sound/magic/antimagic.ogg'
	cdtime = 10 MINUTES
	activetime = 30 SECONDS
	sellprice = 100
	pickpocket_difficulty = SKILL_RANK_EXPERT
	misc_flags = CRAFTING_TEST_EXCLUDE

/obj/item/clothing/ring/active/nomag/update_icon_state()
	. = ..()
	if(active)
		icon_state = "rubyactive"
	else
		icon_state = "ruby"

/obj/item/clothing/ring/active/nomag/activate(mob/user)
	. = ..()
	AddComponent(/datum/component/anti_magic, MAGIC_RESISTANCE|MAGIC_RESISTANCE_MIND, INFINITY, ITEM_SLOT_RING)

/obj/item/clothing/ring/active/nomag/demagicify()
	. = ..()
	qdel(GetComponent(/datum/component/anti_magic))

/obj/item/clothing/ring/active/nomag/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Right click to activate the ring's ward, which provides temporary invulnerability against all direct magical attacks for thirty seconds.")
	. += span_info("Wearers with unholy ailments are also rendered invulnerable to being sundered by silver weaponry, for the ward's duration.")
	. += span_info("Once the ring's ward is exhausted, it'll require ten minutes to recharge enough power for another activation.")

// ................... Ring of Protection ....................... (rare treasure, not for purchase)
/obj/item/clothing/ring/gold/protection
	name = "ring of protection"
	desc = "Old ring, inscribed with arcyne words. Once held magical powers, perhaps it does still?"
	icon_state = "ring_protection"
	misc_flags = CRAFTING_TEST_EXCLUDE
	var/antileechy
	var/antimagika	// will cause bugs if equipped roundstart to wizards
	var/antishocky

/obj/item/clothing/ring/gold/protection/Initialize()
	. = ..()
	switch(rand(1,4))
		if(1)
			antileechy = TRUE
		if(2)
			antileechy = TRUE
		if(3)
			antishocky = TRUE
		if(4)
			return

/obj/item/clothing/ring/gold/protection/equipped(mob/user, slot)
	. = ..()
	if(antileechy)
		if ((slot & ITEM_SLOT_RING) && istype(user))
			RegisterSignal(user, COMSIG_MOB_UNEQUIPPED_ITEM, PROC_REF(item_removed))
			ADD_TRAIT(user, TRAIT_LEECHIMMUNE,"[REF(src)]")
	if(antimagika)
		if ((slot & ITEM_SLOT_RING) && istype(user))
			RegisterSignal(user, COMSIG_MOB_UNEQUIPPED_ITEM, PROC_REF(item_removed))
			ADD_TRAIT(user, TRAIT_ANTIMAGIC,"[REF(src)]")
	if(antishocky)
		if ((slot & ITEM_SLOT_RING) && istype(user))
			RegisterSignal(user, COMSIG_MOB_UNEQUIPPED_ITEM, PROC_REF(item_removed))
			ADD_TRAIT(user, TRAIT_SHOCKIMMUNE,"[REF(src)]")

/obj/item/clothing/ring/gold/protection/proc/item_removed(mob/living/carbon/wearer, obj/item/dropped_item)
	SIGNAL_HANDLER
	if(dropped_item != src)
		return
	UnregisterSignal(wearer, COMSIG_MOB_UNEQUIPPED_ITEM)
	REMOVE_TRAIT(wearer, TRAIT_LEECHIMMUNE,"[REF(src)]")
	REMOVE_TRAIT(wearer, TRAIT_ANTIMAGIC,"[REF(src)]")
	REMOVE_TRAIT(wearer, TRAIT_SHOCKIMMUNE,"[REF(src)]")

/obj/item/clothing/ring/gold/ravox
	name = "ring of ravox"
	desc = "Old ring, inscribed with arcyne words. Just being near it imbues you with otherworldly strength."
	icon_state = "ring_ravox"
	misc_flags = CRAFTING_TEST_EXCLUDE

/obj/item/clothing/ring/gold/ravox/equipped(mob/living/user, slot)
	. = ..()
	if(user.mind)
		if((slot & ITEM_SLOT_RING) && istype(user))
			RegisterSignal(user, COMSIG_MOB_UNEQUIPPED_ITEM, PROC_REF(item_removed))
			user.apply_status_effect(/datum/status_effect/buff/ravox)

/obj/item/clothing/ring/gold/ravox/proc/item_removed(mob/living/carbon/wearer, obj/item/dropped_item)
	SIGNAL_HANDLER
	if(dropped_item != src)
		return
	UnregisterSignal(wearer, COMSIG_MOB_UNEQUIPPED_ITEM)
	wearer.remove_status_effect(/datum/status_effect/buff/ravox)

/obj/item/clothing/ring/silver/calm
	name = "soothing ring"
	desc = "A lightweight ring that feels entirely weightless, and easing to your mind as you place it upon a finger."
	icon_state = "s_newring_quartz"
	misc_flags = CRAFTING_TEST_EXCLUDE

/obj/item/clothing/ring/silver/calm/equipped(mob/living/user, slot)
	. = ..()
	if(user.mind)
		if ((slot & ITEM_SLOT_RING) && istype(user))
			RegisterSignal(user, COMSIG_MOB_UNEQUIPPED_ITEM, PROC_REF(item_removed))
			user.apply_status_effect(/datum/status_effect/buff/calm)

/obj/item/clothing/ring/silver/calm/proc/item_removed(mob/living/carbon/wearer, obj/item/dropped_item)
	SIGNAL_HANDLER
	if(dropped_item != src)
		return
	UnregisterSignal(wearer, COMSIG_MOB_UNEQUIPPED_ITEM)
	wearer.remove_status_effect(/datum/status_effect/buff/calm)

/obj/item/clothing/ring/silver/noc
	name = "ring of noc"
	desc = "Old ring, inscribed with arcyne words. Just being near it imbues you with otherworldly knowledge."
	icon_state = "ring_sapphire"
	misc_flags = CRAFTING_TEST_EXCLUDE

/obj/item/clothing/ring/silver/noc/equipped(mob/living/user, slot)
	. = ..()
	if(user.mind)
		if (slot & ITEM_SLOT_RING && istype(user))
			RegisterSignal(user, COMSIG_MOB_UNEQUIPPED_ITEM, PROC_REF(item_removed))
			user.apply_status_effect(/datum/status_effect/buff/noc)

/obj/item/clothing/ring/silver/noc/proc/item_removed(mob/living/carbon/wearer, obj/item/dropped_item)
	SIGNAL_HANDLER
	if(dropped_item != src)
		return
	UnregisterSignal(wearer, COMSIG_MOB_UNEQUIPPED_ITEM)
	wearer.remove_status_effect(/datum/status_effect/buff/noc)

/obj/item/clothing/ring/signet
	name = "Signet Ring"
	name = "signet ring"
	icon_state = "signet"
	icon_state = "signet"
	desc = "A large golden ring engraved with the Symbol of Psydon."
	desc = "A large golden signet ring engraved with the Symbol of Psydon."
	sellprice = 135
	sellprice = 135
	var/tallowed = FALSE
	var/tallow_color = "red"

/obj/item/clothing/ring/signet/silver
	name = "silver signet ring"
	examine_name = "silver ring"
	icon_state = "signet_silver"
	desc = "A ring of blessed silver, bearing the Archbishop's symbol. By dipping it in melted redtallow, it can seal writs of religious importance."
	sellprice = 90

/obj/item/clothing/ring/signet/silver/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/silver)

/obj/item/clothing/ring/signet/attack_hand_secondary(mob/user, list/modifiers)
	. = ..()
	if(tallowed)
		if(tgui_alert(user, "SCRAPE THE TALLOW OFF?", "SIGNET RING", list("Yes", "No")) != "NO")
			tallowed = FALSE
			update_appearance(UPDATE_ICON_STATE)

/obj/item/clothing/ring/signet/update_icon_state()
	. = ..()
	if(tallowed)
		icon_state = "[initial(icon_state)]_[tallow_color]_stamp"
	else
		icon_state = initial(icon_state)

/obj/item/clothing/ring/signet/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Certain letters can be folded and stamped with the ring, which proves minor financial benefits.")
	. += span_info("Pressed upon a quest scroll by a Steward, Clerk, or Grand Duke, the ring stamps it LEVY EXEMPT - waiving the Crown's Contract Levy on its reward.")


// ................... The Feldsher's ring .......................

/obj/item/clothing/ring/feldsher_ring
	name = "feldsher's ring"
	icon_state = "ring_feldsher"
	desc = "A hallowed copper ring, ritualistically forged by Pestran clergymen upon the graduation of a feldsher. \
	\n This ring is proof of Pestra's blessing, in turn allowing the feldsher to extract and manipulate Lux so long as they follow Her teachings"
	pickpocket_difficulty = SKILL_RANK_EXPERT

// ................... The Apothecary's ring .......................

/obj/item/clothing/ring/apothecary_ring
	name = "apothecary's ring"
	icon_state = "ring_apothecary"
	desc = "" // the description is handled upon examine.
	pickpocket_difficulty = SKILL_RANK_EXPERT

/obj/item/clothing/ring/apothecary_ring/examine(mob/user)
	. = ..()
	if(is_apothecary_job(user.mind.assigned_role))
		. += span_info("A hefty bloody ring made out of thaumic iron, proof of my successful graduation. \
		It doesn't get any easier to wear with time, but at least it proves I'm a confirmed alchemist \
		and can legally manipulate lux, so long as I follow Pestra's teachings.")
	else
		. += "An uncomfortably heavy ring of thaumic iron. Specifically made for apothecaries upon graduation. \n \
		This gives them the right to both extract and manipulate lux, so long as they follow Pestra's teachings."

// ................... The Court Agent's ring .......................

/obj/item/clothing/ring/courtagent_ring
	name = "Finger's Crown"
	icon_state = "ring_s_agent"
	desc = "A silver signet ring, engraved with the sigil of the Hand and enchanted with magicks that make it impossible to steal when worn on the finger. \
	\nThis ring is proof that its barer is under the personal employment of the Hand. A Crown for one's Finger."
	examine_name = /obj/item/clothing/ring/silver::name
	base_icon_state = "ring_s"
	abstract_type = /obj/item/clothing/ring/courtagent_ring
	examine_highlight_type = /datum/examine_highlight/royal_court/court_agent
	var/metal_adjective = "silver"
	var/mob/living/carbon/user_mob
	COOLDOWN_DECLARE(transmit_cooldown)
	var/transmit_cooldown_duration = 30 SECONDS
	var/hand_ring = FALSE

/obj/item/clothing/ring/courtagent_ring/silver/Initialize()
	. = ..()
	enchant(/datum/enchantment/on_hit/silver)

/obj/item/clothing/ring/courtagent_ring/silver/hand
	hand_ring = TRUE

/obj/item/clothing/ring/courtagent_ring/Initialize()
	. = ..()
	enchant(/datum/enchantment/anti_theft)
	desc = "A [metal_adjective] signet ring, engraved with the sigil of the Hand."
	if(!hand_ring)
		desc += " \nThis ring is proof that its barer is under the personal employment of the Hand. A Crown for one's Finger."
	else
		name = "Hand's Signet Ring"

/obj/item/clothing/ring/courtagent_ring/get_examine_icon(mob/user)
	if(isobserver(user) || HAS_TRAIT(user, TRAIT_COURTAGENT) || get_dist(user, src) < 1)
		return ..()
	return ma2html(mutable_appearance(icon, base_icon_state), user)

/obj/item/clothing/ring/courtagent_ring/get_mechanics_examine(mob/user)
	. = ..()
	if(HAS_MIND_TRAIT(user, TRAIT_KNOWCOURTAGENTS))
		. += span_info("You can send messages to other agents by middle-clicking the ring while it is worn. The cooldown is [transmit_cooldown_duration / 10]s, and is halved when using direct communication.")

/obj/item/clothing/ring/courtagent_ring/equipped(mob/living/carbon/user, slot)
	. = ..()
	if(!ishuman(user) || !HAS_MIND_TRAIT(user, TRAIT_KNOWCOURTAGENTS))
		return
	if(slot & ITEM_SLOT_RING)
		user_mob = user
		GLOB.agent_rings += src
	else
		user_mob = null
		GLOB.agent_rings -= src

/obj/item/clothing/ring/courtagent_ring/dropped(mob/user)
	. = ..()
	user_mob = null
	GLOB.agent_rings -= src

/obj/item/clothing/ring/courtagent_ring/Destroy()
	. = ..()
	user_mob = null
	GLOB.agent_rings -= src

/obj/item/clothing/ring/courtagent_ring/MiddleClick(mob/living/carbon/user, list/modifiers)
	if(.)
		return
	if(!isliving(user) || !HAS_MIND_TRAIT(user, TRAIT_KNOWCOURTAGENTS))
		return

	if(HAS_ANY_OF_TRAITS(user, list(
		TRAIT_KNOCKEDOUT,
		TRAIT_IMMOBILIZED,
		TRAIT_FLOORED,
		TRAIT_HANDS_BLOCKED,
		TRAIT_RESTRAINED,
		TRAIT_INCAPACITATED,
		TRAIT_MUTE,
	)) || user.stat)
		to_chat(user, span_warning("You cannot use your ring in this state!"))
		return

	if(src != user.get_item_by_slot(ITEM_SLOT_RING))
		to_chat(user, span_warning("You cannot use the message function when not wearing the ring!"))
		return
	/// Backup warning just in case it doesn't link, only happens if it is given in an outfit directly (sometimes).
	if(!(src in GLOB.agent_rings))
		to_chat(user, span_warning("[src] is not linked to other rings, take it off and try again!"))
		return
	if(!COOLDOWN_FINISHED(src, transmit_cooldown))
		to_chat(user, span_warning("It is too soon to send another message! You need to wait [COOLDOWN_TIMELEFT(src, transmit_cooldown)/10]s!"))
		return
	if(!user.can_speak_vocal(null, TRUE))
		to_chat(user, span_warning("You cannot communicate with your ring whilst unable to speak!"))
		return

	user.changeNext_move(CLICK_CD_MELEE)
	if(!length(GLOB.agent_rings))
		return
	var/list/possible_targets = list()
	for(var/obj/item/clothing/ring/courtagent_ring/ring as anything in GLOB.agent_rings)
		if(ring.user_mob == user)
			continue
		possible_targets += ring.user_mob.real_name

	if(!possible_targets.len)
		to_chat(user, span_warning("There is no one to send a message to."))
		return
	possible_targets += "EVERYONE"

	var/chosen_target = tgui_input_list(user, "Who do you wish to contact?", "Contact Target", possible_targets, timeout = 20 SECONDS)
	if(!chosen_target)
		return
	var/message = tgui_input_text(user, "What do you want to say?", "Message to [chosen_target]", encode = FALSE, timeout = 60 SECONDS)
	if(!message)
		return

	user.whisper(message)

	log_game("COURT AGENT: [key_name(user)] sent a court-agent ring message. '[message]'")
	if(chosen_target == "EVERYONE")
		COOLDOWN_START(src, transmit_cooldown, transmit_cooldown_duration)
		for(var/obj/item/clothing/ring/courtagent_ring/ring as anything in GLOB.agent_rings)
			if(ring.user_mob == user)
				continue
			ring.receive_message(message, user, TRUE, hand_ring)
		return

	COOLDOWN_START(src, transmit_cooldown, transmit_cooldown_duration / 2)
	for(var/obj/item/clothing/ring/courtagent_ring/ring as anything in GLOB.agent_rings)
		if(ring.user_mob.real_name != chosen_target)
			continue
		ring.receive_message(message, user, FALSE, hand_ring)
		return

/obj/item/clothing/ring/courtagent_ring/proc/receive_message(message, mob/living/carbon/user, broadcast = TRUE, is_hand = FALSE)
	if(!user_mob)
		return
	to_chat(user_mob, span_notice("[broadcast ? "Global" : "Direct"] [is_hand ? "Hand's Instruction" : "Agent Message"] received from [user.real_name]: '[span_blue(message)]'"))
	user_mob.playsound_local(user_mob, 'sound/misc/mail.ogg', 100, FALSE, -1)
	log_game("COURT AGENT: [key_name(user_mob)] received a court-agent ring message from [key_name(user)].")

/obj/item/clothing/ring/courtagent_ring/gold
	icon_state = "ring_g_agent"
	examine_name = /obj/item/clothing/ring/gold::name
	base_icon_state = "ring_g"
	metal_adjective = "golden"

/obj/item/clothing/ring/courtagent_ring/gold/hand
	hand_ring = TRUE

/obj/item/clothing/ring/courtagent_ring/blacksteel
	icon_state = "ring_bs_agent"
	examine_name = /obj/item/clothing/ring/blacksteel::name
	base_icon_state = "ring_bs"
	metal_adjective = "blacksteel"

/obj/item/clothing/ring/courtagent_ring/blacksteel/hand
	hand_ring = TRUE

/obj/item/clothing/ring/courtagent_ring/bronze
	icon_state = "ring_b_agent"
	examine_name = /obj/item/clothing/ring/bronze::name
	base_icon_state = "ring_b"
	metal_adjective = "bronze"

/obj/item/clothing/ring/courtagent_ring/bronze/hand
	hand_ring = TRUE
