#define LIST_PRAISE_ZIZO list("Praise Zizo!", "Hail Zizo!", "Glory to the Pale Lady!", "ZIZO! ZIZO! ZIZO!")

/datum/attribute_holder/sheet/job/zizocultist
	raw_attribute_list = list(
		STAT_STRENGTH = 4,
		STAT_ENDURANCE = 3,
		STAT_CONSTITUTION = 3,
		STAT_SPEED = 4,
		STAT_INTELLIGENCE = 5
	)
	clamped_adjustment = list(
		/datum/attribute/skill/combat/knives = list(40, 40),
		/datum/attribute/skill/combat/swords = list(40, 40),
		/datum/attribute/skill/combat/polearms = list(40, 40),
		/datum/attribute/skill/combat/wrestling = list(40, 40),
		/datum/attribute/skill/misc/athletics = list(40, 40),
	)

/datum/attribute_holder/sheet/job/zizocultist/lesser
	raw_attribute_list = list(
		STAT_INTELLIGENCE = -2,
	)
	clamped_adjustment = list(
		/datum/attribute/skill/combat/knives = list(30, 30),
		/datum/attribute/skill/combat/swords = list(30, 30),
		/datum/attribute/skill/combat/polearms = list(30, 30),
	)

/datum/attribute_holder/sheet/job/zizocultist/change
	raw_attribute_list = list(
		STAT_STRENGTH = 2,
	)
	clamped_adjustment = list(
		/datum/attribute/skill/educated/reading = list(30, 30),
	)

/datum/antagonist/zizocultist
	name = "Zizoid Lackey"
	roundend_category = "Zizoid Cultists"
	antagpanel_category = "Zizoid Cult"
	job_rank = ROLE_ZIZOIDCULTIST
	antag_hud_type = ANTAG_HUD_ZIZOID
	antag_hud_name = "zizoid_lackey"
	confess_lines = list(
		"DEATH TO THE TEN!",
		"PRAISE ZIZO!",
		"I AM THE FUTURE!",
		"NO GODS! ONLY MASTERS!",
	)
	var/islesser = TRUE
	var/change_stats = TRUE

	innate_traits = list(
		TRAIT_STEELHEARTED,
		TRAIT_VILLAIN,
		TRAIT_CABAL,
	)

/datum/antagonist/zizocultist/leader
	name = "Zizoid Cultist"
	antag_hud_type = ANTAG_HUD_ZIZOID
	antag_hud_name = "zizoid"
	islesser = FALSE
	innate_traits = list(
		TRAIT_DECEIVING_MEEKNESS,
		TRAIT_STEELHEARTED,
		TRAIT_NOMOOD,
		TRAIT_VILLAIN,
		TRAIT_CRITICAL_RESISTANCE,
		TRAIT_CABAL,
	)

/datum/antagonist/zizocultist/examine_target(mob/user, mob/examined, list/P, list/examine_contents)
	if(HAS_TRAIT(examined, TRAIT_VIRGIN))
		LAZYADDASSOCLIST(examine_contents, EXAMINE_SECT_BODY, span_purple(html_tag("B", "[P[THEYRE]] a virgin!")))
	. = ..()


/datum/antagonist/zizocultist/examine_friendorfoe(datum/antagonist/examined_datum, mob/examiner, mob/examined)
	if(istype(examined_datum, /datum/antagonist/zizocultist/leader))
		return span_boldnotice("OUR LEADER!")
	if(istype(examined_datum, /datum/antagonist/zizocultist))
		return span_boldnotice("A lackey for the future.")
	if(istype(examined_datum, /datum/antagonist/assassin))
		return span_boldnotice("A GRAGGAROID! A CULTIST OF GRAGGAR!")

/datum/antagonist/zizocultist/on_gain()
	. = ..()
	var/mob/living/carbon/human/H = owner.current
	SSmapping.retainer.cultists |= owner
	H.set_patron(/datum/patron/inhumen/zizo)

	owner.special_role = "Zizoid Lackey"
	H.cmode_music = 'sound/music/cmode/antag/combat_cult.ogg'
	H.playsound_local(get_turf(H), 'sound/music/maniac.ogg', 80, FALSE, pressure_affected = FALSE)
	add_verb(H, /mob/living/carbon/human/proc/communicate)

	if(change_stats)
		H.attributes?.add_sheet(/datum/attribute_holder/sheet/job/zizocultist/change)
	if(islesser)
		add_objective(/datum/objective/zizoserve)
		if(!change_stats)
			return
		H.attributes?.add_sheet(/datum/attribute_holder/sheet/job/zizocultist/lesser)
		H.grant_language(/datum/language/undead)
		return

	add_objective(/datum/objective/zizo)
	owner.special_role = ROLE_ZIZOIDCULTIST
	add_verb(H, /mob/living/carbon/human/proc/release_minion)
	if(!change_stats)
		return
	H.attributes?.add_sheet(/datum/attribute_holder/sheet/job/zizocultist)
	H.grant_language(/datum/language/undead)

/datum/antagonist/zizocultist/greet()
	to_chat(owner, span_danger("I'm a lackey to the LEADER. A new future begins."))
	owner.announce_objectives()

/datum/antagonist/zizocultist/leader/greet()
	to_chat(owner, span_danger("I'm a cultist to the ALMIGHTY. They call it the UNSPEAKABLE. I require LACKEYS to make my RITUALS easier. I SHALL ASCEND."))
	owner.announce_objectives()

/datum/antagonist/zizocultist/can_be_owned(datum/mind/new_owner)
	. = ..()
	if(.)
		if(new_owner.current == SSticker.rulermob)
			return FALSE
		if(new_owner.assigned_role.title in GLOB.church_positions)
			return FALSE
		if(new_owner.assigned_role.title in GLOB.inquisition_positions)
			return FALSE
		if(new_owner.assigned_role.title in GLOB.admin_special_positions)
			return FALSE
		if(new_owner.unconvertable)
			return FALSE

/datum/antagonist/zizocultist/proc/add_cultist(datum/mind/cult_mind)
	cult_mind.add_antag_datum(/datum/antagonist/zizocultist)
	return TRUE

/datum/objective/zizo
	name = "ASCEND"
	explanation_text = "Ensure that I ascend."
	team_explanation_text = "Ensure that I ascend."
	triumph_count = 5

/datum/objective/zizo/check_completion()
	if(SSmapping.retainer.cult_ascended)
		return TRUE

/datum/objective/zizoserve
	name = "Serve your Leader"
	explanation_text = "Serve your leader and ensure that they ascend."
	team_explanation_text = "Serve your leader and ensure that they ascend."
	triumph_count = 3

/datum/objective/zizoserve/check_completion()
	if(SSmapping.retainer.cult_ascended)
		return TRUE

/datum/antagonist/zizocultist/proc/add_objective(datum/objective/O)
	var/datum/objective/V = new O
	objectives += V

/datum/antagonist/zizocultist/proc/remove_objective(datum/objective/O)
	objectives -= O

/datum/antagonist/zizocultist/roundend_report()
	var/traitorwin = TRUE

	to_chat(world, printplayer(owner))

	var/count = 0
	if(islesser) // don't need to spam up the chat with all spawn
		if(objectives.len)//If the traitor had no objectives, don't need to process this.
			for(var/datum/objective/objective in objectives)
				objective.update_explanation_text()
				if(objective.check_completion())
					to_chat(owner, "<B>Goal #[count]</B>: [objective.explanation_text] <span class='greentext'>TRIUMPH!</span>")
				else
					to_chat(owner, "<B>Goal #[count]</B>: [objective.explanation_text] <span class='redtext'>Failure.</span>")
					traitorwin = FALSE
				count += objective.triumph_count
	else
		if(objectives.len)//If the traitor had no objectives, don't need to process this.
			for(var/datum/objective/objective in objectives)
				objective.update_explanation_text()
				if(objective.check_completion())
					to_chat(world, "<B>Goal #[count]</B>: [objective.explanation_text] <span class='greentext'>TRIUMPH!</span>")
				else
					to_chat(world, "<B>Goal #[count]</B>: [objective.explanation_text] <span class='redtext'>Failure.</span>")
					traitorwin = FALSE
				count += objective.triumph_count

	var/special_role_text = LOWER_TEXT(name)
	if(traitorwin)
		if(count)
			if(owner)
				owner.adjust_triumphs(count)
		to_chat(world, span_greentext(">The [special_role_text] has TRIUMPHED!"))
		if(owner?.current)
			owner.current.playsound_local(get_turf(owner.current), 'sound/misc/triumph.ogg', 100, FALSE, pressure_affected = FALSE)
	else
		to_chat(world, span_redtext("The [special_role_text] has FAILED!"))
		if(owner?.current)
			owner.current.playsound_local(get_turf(owner.current), 'sound/misc/fail.ogg', 100, FALSE, pressure_affected = FALSE)

// VERBS

/mob/living/carbon/human/proc/praise()
	set name = "Praise the Dark Lady!"
	set category = "RoleUnique.Patron"

	if(stat >= UNCONSCIOUS || !can_speak_vocal())
		return
	record_round_statistic(STATS_ZIZO_PRAISED)
	say(pick(LIST_PRAISE_ZIZO), spans = list("god_zizo"), sanitize = FALSE, language = /datum/language/undead)
	playsound(src, 'sound/vo/cult/praise.ogg', 45, 1)
	log_say("[src] has praised zizo! (zizo cultist verb)")

/mob/living/carbon/human/proc/communicate()
	set name = "Communicate with Cult"
	set category = "RoleUnique.Patron"

	if(stat >= UNCONSCIOUS || !can_speak_vocal())
		return

	var/mob/living/carbon/human/H = src
	var/speak = input("What do you speak of?", "ZIZO") as text|null
	if(!speak)
		return
	whisper(message = "O schlet'a ty'schkotot ty'skvoro...", language = /datum/language/undead)
	sleep(5)
	if(stat >= UNCONSCIOUS || !can_speak_vocal())
		return
	whisper("[speak]")

	for(var/datum/mind/V in SSmapping.retainer.cultists)
		to_chat(V, "<span style = \"font-size:110%; font-weight:bold\"><span style = 'color:#8a13bd'>A message from </span><span style = 'color:#[H.voice_color]'>[src.real_name]</span>: [speak]</span>")
		playsound_local(V.current, 'sound/vo/cult/skvor.ogg', 100)

	log_telepathy("[key_name(src)] used cultist telepathy to say: [speak]")

/obj/effect/decal/cleanable/ritual_rune/arcyne/crafting/sigil
	name = "sigils"

	desc = "Strange runics. They hurt your eyes."
	icon_state = "center"
	icon = 'icons/obj/sigils.dmi'
	color = null
	invocation = "O'vena tesa...."
	invoker_desc = "A forbidden rune offering great power, comes at an even greater cost."
	runesize = 1

	SET_BASE_PIXEL(-32, -32)
	clean_type = CLEAN_TYPE_LIGHT_DECAL //the sigils are made out of blood, they should be cleanable with a rag, they are also very easily spammed

/obj/effect/decal/cleanable/ritual_rune/arcyne/crafting/sigil/examine(mob/user)
	. = ..()

	if(isliving(user))
		var/mob/living/living_user = user
		if(istype(living_user.patron, /datum/patron/inhumen/zizo))
			. += span_notice("Use any book to reveal notes of possible rituals.")
			. += SPAN_GOD_ZIZO("Through this the path to dominance shall unveil.")

/obj/effect/decal/cleanable/ritual_rune/arcyne/crafting/sigil/attack_hand(mob/living/user)
	. = ..()

/obj/effect/decal/cleanable/ritual_rune/arcyne/crafting/sigil/find_matching_recipe()
	var/list/staged_types = list()
	for(var/datum/crafting_slot/S in slots)
		staged_types += S.item.type

	for(var/recipe_type in subtypesof(/datum/ritual))
		var/datum/ritual/R = new recipe_type
		var/list/needed = R.ingredients.Copy()
		if(length(needed) != length(slots))
			continue
		// Try to match each staged item against the needed list.
		var/list/remaining = needed.Copy()
		var/matched = TRUE
		for(var/datum/crafting_slot/S in slots)
			var/found = FALSE
			for(var/req_type in remaining)
				if(istype(S.item, req_type))
					remaining.Remove(req_type)
					found = TRUE
					break
			if(!found)
				matched = FALSE
				break
		if(matched && !length(remaining))
			return new recipe_type()
		qdel(R)
	return null

/obj/effect/decal/cleanable/ritual_rune/arcyne/crafting/sigil/get_slot_layout(count)
	switch(count)
		if(1)
			return list(list(0, 0))
		if(2)
			return list(list(-24, 0), list(24, 0))
		if(3)
			return list(list(0, 26), list(-26, -16), list(44, -16))
		if(4)
			return list(list(-24, 24), list(24, 24), list(-24, -24), list(24, -24))
		if(5)
			return list(list(0, 30), list(15, 10), list(18, -26), list(-18, -26), list(-15, 10))
		if(6)
			return list(list(0, 30), list(26, 15), list(26, -15), list(0, -30), list(-26, -15), list(-26, 15))
	//evenly space around a circle at radius 48px if we are above 6 items
	var/list/offsets = list()
	for(var/i = 0, i < count, i++)
		var/angle = (360 / count) * i - 90
		offsets += list(list(round(48 * cos(angle)), round(48 * sin(angle))))
	return offsets

/obj/effect/decal/cleanable/ritual_rune/arcyne/crafting/sigil/try_invoke(mob/living/user)
	if(!istype(user.patron, /datum/patron/inhumen/zizo))
		user.electrocute_act(10, src)
		to_chat(user, SPAN_GOD_ZIZO("You shouldn't meddle in what you can't comprehend."))
		return
	var/datum/ritual/r = matched_recipe
	if(r.is_cultist_ritual && !user.mind.has_antag_datum(/datum/antagonist/zizocultist))
		to_chat(user, span_notice("No... It doesn't make any sense! I don't have enough INSIGHT."))
		return

	if(r.special_requirement)
		var/needed_thing = locate(r.special_requirement) in get_turf(src)
		if(!needed_thing)
			if(ispath(r.special_requirement, /mob/living/carbon/human))
				to_chat(user, span_notice("The ritual lacks a person on top of the sigil!"))
			if(ispath(needed_thing, /obj/item))
				to_chat(user, span_notice("The ritual lacks an item on top of the sigil!"))
			return

	if(!r.invoke_requirements(user, get_turf(src)))
		return

	if(rune_in_use)
		to_chat(user, span_notice("The rune is already active."))
		return
	rune_in_use = TRUE
	animating = TRUE

	user.whisper(invocation, language = /datum/language/undead, ignore_spam = TRUE, forced = "cult invocation")
	user.playsound_local(user, 'sound/vo/cult/tesa.ogg', 25)
	playsound(src, 'sound/magic/cosmic_expansion.ogg', 60, TRUE)
	SpinAnimation(
		speed = 1.5 SECONDS,
		loops = 1,
		clockwise = FALSE,
		segments = 6, // smoother than default 3
		parallel = TRUE
	)

	INVOKE_ASYNC(src, PROC_REF(run_craft_animation), user)

/obj/effect/decal/cleanable/ritual_rune/arcyne/crafting/sigil/run_craft_animation(mob/living/user)
	var/turf/center = get_turf(src)

	//slide all items to center and fade them out.
	for(var/datum/crafting_slot/S in slots)
		animate(S.item,
			pixel_x = 0, pixel_y = 0,
			alpha = 0,
			transform = matrix() * 0.2,
			time = 1.5 SECONDS,
			flags = ANIMATION_END_NOW
		)
	sleep(1.5 SECONDS)

	//delete ingredients.
	for(var/datum/crafting_slot/S in slots)
		qdel(S.item)
	slots.Cut()

	sleep(0.2 SECONDS)
	//spawn output invisible and floating, then fade it in.
	var/datum/ritual/r = matched_recipe
	r.invoke(user, get_turf(src))
	if(r.output)
		var/obj/item/result = new r.output(center)
		result.OnCrafted(dir, user)
		result.alpha = 0
		var/saved_transform = result.transform
		result.transform = matrix() * 0.1
		animate(result,
			alpha = 255,
			transform = saved_transform,
			pixel_y = 8,
			time = 1.2 SECONDS,
			flags = ANIMATION_END_NOW
		)
		sleep(1.2 SECONDS)
		animate(result, pixel_y = 0, time = 0.3 SECONDS, flags = ANIMATION_END_NOW)
		sleep(0.3 SECONDS)

	playsound(src, 'sound/foley/flesh_rem2.ogg', 80)

	animating = FALSE
	rune_in_use = FALSE

	user.mind.add_sleep_experience(/datum/attribute/skill/magic/arcane, (GET_MOB_ATTRIBUTE_VALUE(user, STAT_INTELLIGENCE) * 2) + 10, FALSE)

	matched_recipe = null
	do_invoke_glow()

/turf/open/floor/proc/generateSigils(mob/M)
	var/turf/T = get_turf(M.loc)
	for(var/obj/A in T)
		if(istype(A, /obj/effect/decal/cleanable/ritual_rune/arcyne/crafting/sigil))
			to_chat(M, span_warning("There is already a sigil here."))
			return
		if(A.density && !(A.flags_1 & ON_BORDER_1))
			to_chat(M, span_warning("There is already something here."))
			return
	if(do_after(M, 5 SECONDS))
		M.bloody_hands--
		M.update_inv_gloves()
		new /obj/effect/decal/cleanable/ritual_rune/arcyne/crafting/sigil(src)
		playsound(M, /datum/sound_effect/writing_pen, 100)


/mob/living/carbon/human/proc/draw_sigil()
	set name = "Draw Sigil"
	set category = "RoleUnique.Patron"
	if(incapacitated(IGNORE_GRAB) || stat >= UNCONSCIOUS)
		return

	if(!bloody_hands && !get_bleed_rate())
		to_chat(src, span_danger("My hands aren't bloody enough."))
		return

	var/turf/open/floor/T = get_turf(src)
	if(istype(T))
		T.generateSigils(src)

/mob/living/carbon/human/proc/release_minion()
	set name = "Release Lackey"
	set category = "RoleUnique.Patron"

	if(!istype(src) || stat == DEAD)
		return

	var/list/mob/living/carbon/human/possible = list()
	for(var/datum/mind/V in SSmapping.retainer.cultists)
		if(V.special_role == "Zizoid Lackey")
			possible |= V.current

	var/mob/living/carbon/human/choice = input(src, "Whom do you no longer have use for?", "VANDERLIN") as null|anything in possible
	if(choice)
		var/alert = tgui_alert(src, "Are you sure?", "VANDERLIN", list("Yes", "Cancel"))
		if(alert == "Yes")
			visible_message(span_danger("[src] reaches out, ripping up [choice]'s soul!</span>"))
			to_chat(choice, span_danger("I HAVE FAILED MY LEADER! I HAVE FAILED ZIZO! NOTHING ELSE BUT DEATH REMAINS FOR ME NOW!"))
			sleep(20)
			choice.gib() // Cooler than dusting.
			SSmapping.retainer.cultists -= choice.mind

#undef LIST_PRAISE_ZIZO
