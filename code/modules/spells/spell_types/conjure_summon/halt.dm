/datum/action/cooldown/spell/undirected/halt_servants
	name = "Halt"
	desc = "Order all of your summoned servants to break off their attack. They will still defend you if you are attacked again."
	button_icon = 'icons/hud/radial_pets.dmi'
	button_icon_state = "halt"
	sound = null

	spell_type = NONE
	antimagic_flags = NONE
	associated_skill = null
	spell_requirements = SPELL_CASTABLE_WHILE_MOUNTED
	learnable = FALSE
	has_visual_effects = FALSE

	invocation = "Desiste!"
	invocation_type = INVOCATION_SHOUT

	charge_required = FALSE
	cooldown_time = 3 SECONDS

	spell_impact_intensity = SPELL_IMPACT_NONE

	var/list/servants = list()
	var/always_available = FALSE

/datum/action/cooldown/spell/undirected/halt_servants/Destroy()
	for(var/mob/living/servant as anything in servants)
		UnregisterSignal(servant, COMSIG_QDELETING)
	servants.Cut()
	return ..()

/datum/action/cooldown/spell/undirected/halt_servants/proc/add_servant(mob/living/servant)
	if(servant in servants)
		return
	servants += servant
	RegisterSignal(servant, COMSIG_QDELETING, PROC_REF(remove_servant))

/datum/action/cooldown/spell/undirected/halt_servants/proc/remove_servant(mob/living/servant)
	SIGNAL_HANDLER
	if(!(servant in servants))
		return
	servants -= servant
	UnregisterSignal(servant, COMSIG_QDELETING)
	remove_if_unneeded()

/datum/action/cooldown/spell/undirected/halt_servants/proc/remove_if_unneeded()
	if(!always_available && !length(servants))
		qdel(src)

/datum/action/cooldown/spell/undirected/halt_servants/before_cast(atom/cast_on)
	. = ..()
	if(. & SPELL_CANCEL_CAST)
		return
	if(!length(servants))
		to_chat(owner, span_warning("I have no conjured servants to halt."))
		return . | SPELL_CANCEL_CAST

/datum/action/cooldown/spell/undirected/halt_servants/cast(atom/cast_on)
	. = ..()
	for(var/mob/living/servant as anything in servants)
		if(servant.stat == DEAD)
			continue
		servant.halt_attack(owner)
		servant.balloon_alert_to_viewers("halt!")

/mob/living/proc/get_halt_command()
	var/datum/action/cooldown/spell/undirected/halt_servants/halt = locate() in actions
	if(!halt)
		halt = new()
		halt.Grant(src)
	return halt

/mob/living/proc/add_haltable_servant(mob/living/servant)
	if(QDELETED(src) || QDELETED(servant))
		return
	var/datum/action/cooldown/spell/undirected/halt_servants/halt = get_halt_command()
	halt.add_servant(servant)

/mob/living/proc/remove_haltable_servant(mob/living/servant)
	var/datum/action/cooldown/spell/undirected/halt_servants/halt = locate() in actions
	halt?.remove_servant(servant)

/mob/living/proc/halt_attack(mob/living/master)
	if(client)
		to_chat(src, span_userdanger("[master] commands me to halt!"))
		return
	if(!ai_controller)
		return

	ai_controller.CancelActions()

	if(islist(ai_controller.blackboard[BB_MOB_AGGRO_TABLE]))
		ai_controller.blackboard[BB_MOB_AGGRO_TABLE] = list()
	var/static/list/attack_keys = list(
		BB_HIGHEST_THREAT_MOB,
		BB_BASIC_MOB_PRIORITY_TARGETS,
		BB_BASIC_MOB_CURRENT_TARGET,
		BB_BASIC_MOB_CURRENT_TARGET_HIDING_LOCATION,
		BB_COMMANDED_ACTION,
		BB_COMMANDED_TARGET,
	)
	for(var/key in attack_keys)
		ai_controller.clear_blackboard_key(key)
	if(istype(ai_controller.blackboard[BB_ACTIVE_PET_COMMAND], /datum/pet_command/attack))
		ai_controller.clear_blackboard_key(BB_ACTIVE_PET_COMMAND)
		ai_controller.clear_blackboard_key(BB_CURRENT_PET_TARGET)

	pet_passive = TRUE
	if(HAS_TRAIT(src, TRAIT_CONJURED_SUMMON))
		ai_controller.set_blackboard_key(BB_FOLLOW_TARGET, master)
