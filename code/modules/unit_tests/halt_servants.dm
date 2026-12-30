/datum/unit_test/halt_servants

/datum/unit_test/halt_servants/Run()
	var/mob/living/carbon/human/master = allocate(/mob/living/carbon/human/species/human/northern)
	var/mob/living/carbon/human/grabber = allocate(/mob/living/carbon/human/species/human/northern, get_step(run_loc_floor_bottom_left, EAST))
	var/mob/living/summon = allocate(/mob/living/simple_animal/hostile/retaliate/primordial/fire, get_step(run_loc_floor_bottom_left, NORTH), master)
	var/datum/ai_controller/brain = summon.ai_controller

	TEST_ASSERT(!get_halt(master), "Halt was available without any servants.")
	summon.AddComponent(/datum/component/conjured_minion, master)
	var/datum/action/cooldown/spell/undirected/halt_servants/halt = get_halt(master)
	TEST_ASSERT(halt, "Summoning a servant did not grant Halt.")

	provoke(master, grabber)
	TEST_ASSERT_EQUAL(brain.blackboard[BB_BASIC_MOB_CURRENT_TARGET], grabber, "Servant did not defend its master.")

	summon.pet_passive = FALSE
	brain.clear_blackboard_key(BB_FOLLOW_TARGET)
	brain.set_blackboard_key(BB_COMMANDED_ACTION, "kick")
	press(halt)
	TEST_ASSERT_NULL(brain.blackboard[BB_BASIC_MOB_CURRENT_TARGET], "Halt left the current target.")
	TEST_ASSERT_NULL(brain.blackboard[BB_HIGHEST_THREAT_MOB], "Halt left the highest threat.")
	TEST_ASSERT_NULL(brain.blackboard[BB_COMMANDED_ACTION], "Halt left a pending command.")
	TEST_ASSERT(!length(brain.blackboard[BB_MOB_AGGRO_TABLE]), "Halt left grudges in the aggro table.")
	TEST_ASSERT(summon.pet_passive, "Halted servant would still look for victims.")
	TEST_ASSERT_EQUAL(brain.blackboard[BB_FOLLOW_TARGET], master, "Halted servant does not follow its master.")

	provoke(master, grabber)
	TEST_ASSERT_EQUAL(brain.blackboard[BB_BASIC_MOB_CURRENT_TARGET], grabber, "Halted servant ignored a new provocation.")

	var/mob/living/carbon/human/corpse = allocate(/mob/living/carbon/human/species/human/northern, get_step(run_loc_floor_bottom_left, NORTHEAST))
	corpse.turn_to_minion(master)
	corpse.AddComponent(/datum/component/conjured_minion, master)
	corpse.ai_controller.set_blackboard_key(BB_BASIC_MOB_CURRENT_TARGET, grabber)
	press(halt)
	TEST_ASSERT_NULL(corpse.ai_controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET], "Halt did not stop a raised corpse.")
	TEST_ASSERT_NULL(brain.blackboard[BB_BASIC_MOB_CURRENT_TARGET], "Halt did not stop every servant.")

	qdel(summon)
	TEST_ASSERT(get_halt(master), "Halt was lost while a servant remained.")
	qdel(corpse)
	TEST_ASSERT(!get_halt(master), "Halt remained after the last servant was gone.")

/datum/unit_test/halt_servants/proc/get_halt(mob/living/master)
	return locate(/datum/action/cooldown/spell/undirected/halt_servants) in master.actions

/datum/unit_test/halt_servants/proc/provoke(mob/living/master, mob/living/attacker)
	attacker.cmode = TRUE
	SEND_SIGNAL(master, COMSIG_ATOM_ATTACK_HAND, attacker, list())

/datum/unit_test/halt_servants/proc/press(datum/action/cooldown/spell/undirected/halt_servants/halt)
	halt.next_use_time = 0
	if(!halt.Trigger())
		TEST_FAIL("Halt could not be used.")

/datum/unit_test/halt_servants_coverage

/datum/unit_test/halt_servants_coverage/Run()
	var/turf/target_turf = get_step(run_loc_floor_bottom_left, NORTHEAST)

	for(var/spell_type in subtypesof(/datum/action/cooldown/spell/conjure_summon) + /datum/action/cooldown/spell/conjure/rous + /datum/action/cooldown/spell/conjure/will_of_woods)
		var/mob/living/carbon/human/master = allocate(/mob/living/carbon/human/species/human/northern)
		master.apply_status_effect(/datum/status_effect/buff/call_to_hunt)
		var/mob/living/victim = allocate(/mob/living/carbon/human/species/human/northern, get_step(target_turf, EAST))
		var/datum/action/cooldown/spell/spell = allocate(spell_type)
		spell.Grant(master)
		var/has_command_words = istype(spell, /datum/action/cooldown/spell/conjure_summon)
		if(has_command_words && !(locate(/datum/action/cooldown/spell/undirected/halt_servants) in master.actions))
			TEST_FAIL("[spell_type] did not grant Halt before summoning.")
		spell.cast(ispath(spell_type, /datum/action/cooldown/spell/conjure_summon/vengeful_spirits) ? victim : target_turf)
		check_halt(master, spell_type, has_command_words)
		spell.Remove(master)
		if(locate(/datum/action/cooldown/spell/undirected/halt_servants) in master.actions)
			TEST_FAIL("Halt remained after losing [spell_type].")
		qdel(victim)

	var/mob/living/carbon/human/gardener_master = allocate(/mob/living/carbon/human/species/human/northern)
	var/datum/action/cooldown/spell/conjure/garden_fae/garden = allocate(/datum/action/cooldown/spell/conjure/garden_fae)
	garden.Grant(gardener_master)
	garden.post_summon(allocate(/mob/living/simple_animal/hostile/retaliate/fae/agriopylon/rosa, target_turf), target_turf)
	check_halt(gardener_master, garden.type)

	for(var/spell_type in typesof(/datum/action/cooldown/spell/raise_undead))
		var/mob/living/carbon/human/necromancer = allocate(/mob/living/carbon/human/species/human/northern)
		var/mob/living/carbon/human/corpse = allocate(/mob/living/carbon/human/species/human/northern, target_turf)
		var/datum/action/cooldown/spell/raise_undead/raise = allocate(spell_type)
		raise.Grant(necromancer)
		corpse.turn_to_minion(necromancer)
		raise.register_minion(corpse, necromancer)
		check_halt(necromancer, spell_type)

	var/mob/living/carbon/human/controller = allocate(/mob/living/carbon/human/species/human/northern)
	var/datum/action/cooldown/spell/control_undead/control = allocate(/datum/action/cooldown/spell/control_undead)
	control.Grant(controller)
	control.cast(allocate(/mob/living/simple_animal/hostile/skeleton, target_turf))
	check_halt(controller, control.type)

/datum/unit_test/halt_servants_coverage/proc/check_halt(mob/living/master, spell_type, stays = FALSE)
	var/datum/action/cooldown/spell/undirected/halt_servants/halt = locate() in master.actions
	if(!halt)
		TEST_FAIL("[spell_type] did not grant Halt.")
		return
	for(var/mob/living/servant as anything in halt.servants)
		servant.ai_controller?.set_blackboard_key(BB_BASIC_MOB_CURRENT_TARGET, master)
	if(!halt.Trigger())
		TEST_FAIL("Halt could not be used after [spell_type].")
	for(var/mob/living/servant as anything in halt.servants)
		if(servant.ai_controller?.blackboard[BB_BASIC_MOB_CURRENT_TARGET])
			TEST_FAIL("Halt did not stop [servant] from [spell_type].")
	for(var/mob/living/servant as anything in halt.servants.Copy())
		qdel(servant)
	if(QDELETED(halt) == stays)
		TEST_FAIL("Halt was [stays ? "lost" : "kept"] after every servant from [spell_type] was gone.")
