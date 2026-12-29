/datum/action/cooldown/spell/raise_undead
	name = "Raise Undead"
	desc = "Raise a new skeleton from the fallen."
	button_icon_state = "raiseskele"
	sound = 'sound/magic/magnet.ogg'

	required_form = FORM_DEATH
	associated_skill = /datum/attribute/skill/magic/arcane/death
	required_technique = TECHNIQUE_SUMMONING
	required_level = 12
	heretical_spell = TRUE

	charge_time = 6 SECONDS
	charge_drain = 1
	charge_slowdown = 0.3
	cooldown_time = 30 SECONDS
	spell_cost = 40

	var/max_summons = 30
	var/list/conjured_mobs = list()
	var/recoil_energy_floor = 200
	var/recoil_severity = CONJURE_RECOIL_LIGHT
	var/recoil_stamina_only = FALSE

/datum/action/cooldown/spell/raise_undead/Destroy()
	for(var/mob/living/M as anything in conjured_mobs.Copy())
		if(!QDELETED(M))
			qdel(M)
	conjured_mobs.Cut()
	return ..()

/datum/action/cooldown/spell/raise_undead/proc/remove_conjure(mob/living/summoned)
	SIGNAL_HANDLER
	conjured_mobs -= summoned

/datum/action/cooldown/spell/raise_undead/proc/register_minion(mob/living/minion, mob/living/user)
	if(length(conjured_mobs) >= max_summons)
		var/mob/living/last = conjured_mobs[1]
		if(!QDELETED(last))
			qdel(last)
		conjured_mobs.Cut(1, 2)

	conjured_mobs += minion
	RegisterSignal(minion, COMSIG_QDELETING, PROC_REF(remove_conjure))
	minion.AddComponent(/datum/component/conjured_minion, user, recoil_energy_floor, recoil_severity, recoil_stamina_only, z_leash = 2)

/datum/action/cooldown/spell/raise_undead/is_valid_target(atom/cast_on)
	. = ..()
	if(!.)
		return FALSE
	return ishuman(cast_on) && !istype(cast_on, /mob/living/carbon/human/species/goblin)

/datum/action/cooldown/spell/raise_undead/before_cast(mob/living/carbon/human/cast_on)
	. = ..()
	if(. & SPELL_CANCEL_CAST)
		return

	if(cast_on.stat != DEAD)
		to_chat(owner, span_warning("I cannot raise the living."))
		return . | SPELL_CANCEL_CAST

	var/obj/item/bodypart/cast_on_head = cast_on.get_bodypart(BODY_ZONE_HEAD)
	if(!cast_on_head)
		to_chat(owner, span_warning("This corpse is headless."))
		return . | SPELL_CANCEL_CAST

/datum/action/cooldown/spell/raise_undead/cast(mob/living/carbon/human/cast_on)
	. = ..()
	owner.say("Hgf'ant'kthar!")

	cast_on.visible_message(span_warning("[cast_on.real_name]'s body is engulfed by dark energy..."), runechat_message = TRUE)

	if(cast_on.ckey && !is_antag_banned(cast_on.ckey, ROLE_NECRO_SKELETON)) //player still inside body
		var/offer = tgui_alert(cast_on, "Do you wish to be reanimated as a minion?", "RAISED BY NECROMANCER", DEFAULT_INPUT_CHOICES, 5 SECONDS)

		if(offer == CHOICE_YES)
			to_chat(cast_on, span_danger("You rise as a minion."))
			cast_on.turn_to_minion(owner, cast_on.ckey)
			cast_on.visible_message(span_warning("[cast_on.real_name]'s eyes light up with an evil glow."), runechat_message = TRUE)
			register_minion(cast_on, owner)
			return
		else
			to_chat(cast_on, span_danger("Another soul will take over."))

	var/list/candidates = pollCandidatesForMob("Do you want to play as a Necromancer's minion?", ROLE_NECRO_SKELETON, null, null, 100, cast_on, POLL_IGNORE_NECROMANCER_SKELETON)
	if(length(candidates))
		var/mob/C = pick(candidates)
		cast_on.turn_to_minion(owner, C.ckey)
		cast_on.visible_message(span_warning("[cast_on.real_name]'s eyes light up with an eerie glow."), runechat_message = TRUE)
	else
		cast_on.turn_to_minion(owner)
		cast_on.visible_message(span_warning("[cast_on.real_name]'s eyes light up with a weak glow."), runechat_message = TRUE)

	register_minion(cast_on, owner)

/mob/living/carbon/human/proc/turn_to_minion(mob/living/carbon/human/master, ckey)
	if(!master)
		return FALSE

	revive(ADMIN_HEAL_ALL)

	if(ckey) //player
		ckey = ckey
	else //npc
		ai_controller = new /datum/ai_controller/human_npc(src)
		AddComponent(/datum/component/ai_aggro_system)
		wander = TRUE

	clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 20, 30, TRUE)
	clamped_adjust_skill_level(/datum/attribute/skill/combat/crossbows, 20, 30, TRUE)
	clamped_adjust_skill_level(/datum/attribute/skill/combat/wrestling, 10, 30, TRUE)
	clamped_adjust_skill_level(/datum/attribute/skill/combat/unarmed, 10, 30, TRUE)
	clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 20, 30, TRUE)

	if(mind)
		mind.current.job = null
		mind.add_antag_datum(/datum/antagonist/skeleton)

	dna.species.soundpack_m = new /datum/voicepack/skeleton()
	dna.species.soundpack_f = new /datum/voicepack/skeleton()

	base_strength = 9
	base_perception = 11
	base_endurance = 9
	base_constitution = 8
	base_intelligence = 8
	base_speed = 11
	base_fortune = 9
	cmode_music = 'sound/music/cmode/antag/combat_cult.ogg'

	set_patron(master.patron)
	copy_known_languages_from(master, TRUE)
	mob_biotypes = MOB_UNDEAD
	faction = list(FACTION_UNDEAD)

	add_traits(list(TRAIT_NOMOOD, \
		TRAIT_NOHUNGER, \
		TRAIT_NOBREATH, \
		TRAIT_NOHYGIENE, \
		TRAIT_NOPAIN, \
		TRAIT_SLEEPIMMUNE, \
		TRAIT_EASYDISMEMBER, \
		TRAIT_TOXIMMUNE, \
		TRAIT_LIMBATTACHMENT, \
		TRAIT_CRITICAL_WEAKNESS, \
		TRAIT_NO_ORGAN_PROCESS, \
		TRAIT_NOBLOOD, \
		TRAIT_NOENERGY, \
		TRAIT_SHOCKIMMUNE, \
		TRAIT_NOAMBUSH, \
		TRAIT_UNDODGING)
		, SPECIES_TRAIT)

	skeletonize(FALSE)
	fully_heal(HEAL_TRAUMAS)

	skele_look()
	grant_undead_eyes()

	for(var/obj/item/organ/organ as anything in internal_organs)
		organ.regenerate_organ()

	if(length(quirks))
		clear_quirks()

	update_body()

	to_chat(src, span_userdanger("My master is [master.real_name]."))

	master.minions += src

	return TRUE



/datum/action/cooldown/spell/raise_undead/lich
	name = "Greater Raise Undead"
	learnable = FALSE

/datum/action/cooldown/spell/raise_undead/lich/register_minion(mob/living/minion, mob/living/user)
	. = ..()
	var/datum/component/conjured_minion/minion_component = minion.GetComponent(/datum/component/conjured_minion)
	if(minion_component)
		if(minion.ckey)
			minion_component.tethered = FALSE
		else
			minion_component.tethered = TRUE
