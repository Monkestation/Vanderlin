/datum/controller/subsystem/job
	/// Preserve map-specific job settings when an admin changes mode in the lobby.
	var/list/pre_siege_jobs = list()
	var/list/pre_siege_joinable
	var/list/siege_attackers = list()

/datum/controller/subsystem/job/proc/configure_siege()
	var/static/list/positions = list(
		/datum/job/men_at_arms = 5,
		/datum/job/captain = 1,
		/datum/job/royalknight = 2,
		/datum/job/hand = 1,
		/datum/job/guardsman = 20,
		/datum/job/lieutenant = 1,
		/datum/job/artificer = 2,
		/datum/job/courtphys = 1,
		/datum/job/feldsher = 1,
		/datum/job/advclass/pilgrim/physicker = 2,
		/datum/job/lord = 1,
		/datum/job/prince = 2,
		/datum/job/steward = 1,
		/datum/job/consort = 1,
		/datum/job/siege/warlord = 1,
		/datum/job/siege/scoutmaster = 1,
		/datum/job/siege/enforcer = 2,
		/datum/job/siege/raider = 30,
		/datum/job/siege/sapper = 2,
		/datum/job/siege/healer = 2,
	)
	if(GLOB.master_mode != "siege")
		for(var/datum/job/job as anything in pre_siege_jobs)
			var/list/saved = pre_siege_jobs[job]
			job.enabled = saved["enabled"]
			job.job_flags = saved["flags"]
			job.spawn_positions = saved["spawn"]
			job.total_positions = saved["total"]
			job.scales = saved["scales"]
			job.allowed_sexes = saved["sexes"]
			job.f_title = saved["female_title"]
			job.factions = saved["factions"]
			if(job.type == /datum/job/advclass/pilgrim/physicker)
				GLOB.serf_positions -= job.title
		GLOB.garrison_positions -= siege_attackers
		siege_attackers.Cut()
		if(pre_siege_joinable)
			joinable_occupations = pre_siege_joinable
			pre_siege_joinable = null
		pre_siege_jobs.Cut()
		return

	if(!length(all_occupations) || pre_siege_joinable)
		return
	pre_siege_joinable = joinable_occupations
	joinable_occupations = list()
	for(var/datum/job/job as anything in all_occupations)
		var/count = positions[job.type]
		if(!count && !(job.job_flags & JOB_NEW_PLAYER_JOINABLE))
			continue
		pre_siege_jobs[job] = list(
			"enabled" = job.enabled, "flags" = job.job_flags, "factions" = job.factions,
			"spawn" = job.spawn_positions, "total" = job.total_positions,
			"scales" = job.scales, "sexes" = job.allowed_sexes, "female_title" = job.f_title,
		)
		job.enabled = !!count
		job.scales = FALSE
		job.spawn_positions = count ? count : 0
		job.total_positions = job.spawn_positions
		if(!count)
			job.job_flags &= ~JOB_NEW_PLAYER_JOINABLE
			continue
		job.job_flags |= JOB_NEW_PLAYER_JOINABLE
		joinable_occupations |= job
		if(FACTION_OSSLAND in job.factions)
			siege_attackers |= job.title
			GLOB.garrison_positions |= job.title
		if(job.type == /datum/job/advclass/pilgrim/physicker)
			// Promote the regular pilgrim class to a direct town job for this round.
			job.factions = list(FACTION_TOWN)
			job.job_flags |= JOB_EQUIP_RANK
			GLOB.serf_positions |= job.title
		if(job.type == /datum/job/consort)
			job.allowed_sexes = list(FEMALE)
			job.f_title = "Monarch's Wife"

/datum/job/siege
	abstract_type = /datum/job/siege
	title = "Siege combatant"
	tutorial = "Follow the Warlord. Capture the Gatehouse, Town Center and Throne Room in order. Bring one heir alive and bound to the camp standard for supplies."
	department_flag = GARRISON
	selection_color = COLOR_ORANGE
	display_order = JDO_MENATARMS
	job_flags = JOB_EQUIP_RANK | JOB_SHOW_IN_CREDITS
	enabled = FALSE
	total_positions = 0
	spawn_positions = 0
	allowed_races = RACES_PLAYER_NO_KOBOLD
	traits = list(TRAIT_MEDIUMARMOR, TRAIT_FORAGER)
	factions = list(FACTION_OSSLAND)

/datum/job/siege/get_roundstart_spawn_point()
	return SSsiege.spawn_tile(FACTION_OSSLAND in factions)

/datum/job/siege/get_latejoin_spawn_point()
	return SSsiege.spawn_tile(FACTION_OSSLAND in factions)

/datum/job/siege/after_spawn(mob/living/carbon/human/spawned, client/player_client, clear_job_stats = TRUE)
	. = ..()
	if(FACTION_OSSLAND in factions)
		spawned.set_accent(ACCENT_OSSLAND)

/datum/job/siege/raider
	title = "Ossland Raider"
	outfit = /datum/outfit/ossland_raider
	advclass_cat_rolls = list(CTAG_OSSLAND_RAIDER = 3)

/datum/outfit/ossland_raider
	name = "Ossland Raider"
	cloak = /obj/item/clothing/cloak/tabard/ossland

/obj/item/clothing/cloak/tabard/ossland
	name = "Ossland raider's tabard"
	desc = "A burnt-orange tabard with charcoal trim, worn by the Warlord's raiding party."
	color = "#CB5922"
	detail_color = "#302922"

// Recruited by a wave only. Keep its position count separate from the 30 lobby slots.
/datum/job/siege/raider/reinforcement
	title = "Ossland Reinforcement"

/datum/job/advclass/ossland_raider
	abstract_type = /datum/job/advclass/ossland_raider
	category_tags = list(CTAG_OSSLAND_RAIDER)
	factions = list(FACTION_OSSLAND)
	banned_patrons = list()

/datum/job/advclass/ossland_raider/check_requirements(mob/living/carbon/human/to_check, triumph_restriction_lift = FALSE)
	if(!SSsiege.active || !ispath(to_check.job_type, /datum/job/siege/raider))
		return FALSE
	return ..()

/datum/job/advclass/ossland_raider/archer
	title = "Ossland Archer"
	tutorial = "Cover the advance with a longbow. Keep your distance and draw your cleaver if the watch closes in."
	outfit = /datum/outfit/forestguard/ranger
	attribute_sheet = /datum/attribute_holder/sheet/job/forestguard/ranger
	traits = list(TRAIT_DODGEEXPERT)

/datum/job/advclass/ossland_raider/mace
	title = "Ossland Macebearer"
	tutorial = "Hold the line with a heater shield and use your steel mace against armored defenders."
	outfit = /datum/outfit/forestguard/ossland_fighter/mace
	attribute_sheet = /datum/attribute_holder/sheet/job/forestguard/infantry

/datum/outfit/forestguard/ossland_fighter/mace
	name = "Ossland Macebearer"
	beltl = /obj/item/weapon/mace/steel
	backr = /obj/item/weapon/shield/heater

/datum/job/advclass/ossland_raider/axe
	title = "Ossland Axeman"
	tutorial = "Lead the breach with a battle axe. Wield it in both hands for a heavier blow."
	outfit = /datum/outfit/forestguard/ossland_fighter/axe
	attribute_sheet = /datum/attribute_holder/sheet/job/forestguard/reaver

/datum/outfit/forestguard/ossland_fighter/axe
	name = "Ossland Axeman"
	beltl = null
	backr = null
	r_hand = /obj/item/weapon/axe/battle

/datum/job/siege/warlord
	title = "Ossland Warlord"
	tutorial = "Command the Ossland raiders. Take the Gatehouse, Town Center and Throne Room. Guard a captive heir at camp for a shipment of arms."
	outfit = /datum/outfit/forestwarden
	attribute_sheet = /datum/attribute_holder/sheet/job/forestwarden
	traits = list(TRAIT_HEAVYARMOR, TRAIT_MEDIUMARMOR, TRAIT_FORAGER)

/datum/job/siege/enforcer
	title = "Ossland Enforcer"
	outfit = /datum/outfit/forestenforcer
	attribute_sheet = /datum/attribute_holder/sheet/job/royalknight/knight
	traits = list(TRAIT_HEAVYARMOR, TRAIT_MEDIUMARMOR, TRAIT_FORAGER)

/datum/job/siege/enforcer/assign_attributes(mob/living/spawned, client/player_client)
	..()
	spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/royalknight/mace)

/datum/job/siege/scoutmaster
	title = "Ossland Scoutmaster"
	tutorial = "Scout the defenses. Use Survey Battlefield to count visible foes and send written reports to the Warlord by messenger bird."
	outfit = /datum/outfit/ossland_scoutmaster
	attribute_sheet = /datum/attribute_holder/sheet/job/forestguard/ossland_scout
	traits = list(TRAIT_MEDIUMARMOR, TRAIT_FORAGER, TRAIT_CLOSECOMBAT)
	spells = list(/datum/action/cooldown/spell/undirected/call_bird/ossland)

/obj/item/clothing/face/shepherd/clothmask/scoutmaster
	name = "blackened face wrap"
	color = "#38343B"

/datum/outfit/ossland_scoutmaster
	name = "Ossland Scoutmaster"
	head = /obj/item/clothing/head/roguehood/colored/black
	mask = /obj/item/clothing/face/shepherd/clothmask/scoutmaster
	cloak = /obj/item/clothing/cloak/raincloak/colored/mortus
	shirt = /obj/item/clothing/shirt/undershirt/colored/black
	armor = /obj/item/clothing/armor/leather/vest/colored/black
	pants = /obj/item/clothing/pants/tights/colored/black
	shoes = /obj/item/clothing/shoes/boots/darkboots
	gloves = /obj/item/clothing/gloves/leather/black
	wrists = /obj/item/clothing/wrists/bracers/leather
	belt = /obj/item/storage/belt/leather/black
	beltl = /obj/item/weapon/handclaw/gronn
	beltr = /obj/item/weapon/knife/dagger/steel/stiletto
	backl = /obj/item/storage/backpack/satchel/black
	backpack_contents = list(
		/obj/item/weapon/knife/hunting = 1,
		/obj/item/rope/chain = 1,
		/obj/item/natural/feather = 1,
		/obj/item/paper = 4,
	)

/datum/job/siege/sapper
	title = "Ossland Sapper"
	tutorial = "Breach the gates with your sledgehammer, then help the raiders hold the banners. Look for the brown apron and goggles to find another sapper."
	attribute_sheet = /datum/attribute_holder/sheet/job/forestguard/ossland_fighter
	outfit = /datum/outfit/forestguard/ossland_fighter/sapper

/datum/outfit/forestguard/ossland_fighter/sapper
	name = "Ossland Sapper"
	head = /obj/item/clothing/head/helmet/kettle/iron
	mask = /obj/item/clothing/face/goggles
	armor = /obj/item/clothing/armor/leather/jacket/artijacket
	backr = /obj/item/weapon/hammer/sledgehammer
	beltr = /obj/item/weapon/hammer/steel

/datum/outfit/forestguard/ossland_fighter/sapper/pre_equip(mob/living/carbon/human/equipped_human, visuals_only)
	. = ..()
	cloak = /obj/item/clothing/cloak/apron/brown

/datum/job/siege/sapper/assign_attributes(mob/living/spawned, client/player_client)
	..()
	spawned.attributes?.set_skill_level(/datum/attribute/skill/craft/engineering, 60)
	spawned.attributes?.set_skill_level(/datum/attribute/skill/craft/carpentry, 50)
	spawned.attributes?.set_skill_level(/datum/attribute/skill/craft/crafting, 45)
	spawned.attributes?.set_skill_level(/datum/attribute/skill/combat/axesmaces, 35)

/datum/job/siege/healer
	title = "Ossland Healer"
	tutorial = "Treat the wounded and protect the Warlord. If the Warlord falls, your side has ten minutes to revive them."
	outfit = /datum/outfit/forestpreacher/healer
	attribute_sheet = /datum/attribute_holder/sheet/job/forestpreacher
	traits = list(TRAIT_FORAGER, TRAIT_STEELHEARTED, TRAIT_DEADNOSE)
	spells = list(/datum/action/cooldown/spell/diagnose)

/datum/job/siege/healer/assign_attributes(mob/living/spawned, client/player_client)
	..()
	spawned.attributes?.set_skill_level(/datum/attribute/skill/misc/medicine, 55)

/datum/outfit/forestpreacher/healer
	name = "Ossland Healer"
	head = /obj/item/clothing/head/roguehood/colored/red
	mask = /obj/item/clothing/face/phys
	cloak = /obj/item/clothing/cloak/apron
	gloves = /obj/item/clothing/gloves/leather/phys
	backl = /obj/item/storage/backpack/satchel/surgbag
	beltl = /obj/item/storage/fancy/ifak
	backpack_contents = list()

/datum/job/siege/scoutmaster/assign_attributes(mob/living/spawned, client/player_client)
	..()
	spawned.attributes?.set_skill_level(/datum/attribute/skill/educated/reading, 45)
	spawned.train_siege_scout()

/datum/job/hand/add_spells(mob/living/equipped_human)
	..()
	if(SSsiege.active)
		equipped_human.add_spell(/datum/action/cooldown/spell/undirected/call_bird/vanderlin, source = src)

/datum/outfit/hand/pre_equip(mob/living/carbon/human/equipped_human, visuals_only)
	. = ..()
	if(SSsiege.active && backpack_contents)
		backpack_contents[/obj/item/natural/feather] = 1
		backpack_contents[/obj/item/paper] = 4

/datum/job/hand/assign_attributes(mob/living/spawned, client/player_client)
	..()
	if(SSsiege.active)
		spawned.train_siege_scout()

/mob/living/proc/train_siege_scout()
	ADD_TRAIT(src, TRAIT_SILENT_FOOTSTEPS, "siege_scout")
	attributes?.set_skill_level(/datum/attribute/skill/misc/sneaking, 60)
	attributes?.set_skill_level(/datum/attribute/skill/misc/climbing, 50)
	add_verb(src, /mob/living/proc/survey_battlefield)

/mob/living/proc/survey_battlefield()
	set name = "Survey Battlefield"
	set category = "IC"
	var/datum/job/role = siege_role()
	if(!SSsiege.active || stat != CONSCIOUS || !client || !(istype(role, /datum/job/hand) || istype(role, /datum/job/siege/scoutmaster)))
		return
	var/enemy = (FACTION_OSSLAND in role.factions) ? FACTION_TOWN : FACTION_OSSLAND
	var/list/sightings = list()
	for(var/mob/living/carbon/human/target in view(client.view, src))
		var/datum/job/target_role = target.siege_role()
		if(target.stat == DEAD || target.invisibility > see_invisible || !target_role || !(enemy in target_role.factions))
			continue
		var/direction = get_dist(src, target) ? dir2text(get_dir(src, target)) : "here"
		sightings[direction]++
	var/list/report = list()
	for(var/direction in sightings)
		report += "[sightings[direction]] [direction]"
	to_chat(src, span_notice(length(report) ? "Enemies in sight: [english_list(report)]." : "No enemies in sight."))

/datum/action/cooldown/spell/undirected/call_bird/ossland
	recipient_job = /datum/job/siege/warlord
	name = "Call Ossland Messenger"
	destinations = list("Ossland Warlord" = "the Ossland Warlord", "Cancel" = "cancel")

/datum/action/cooldown/spell/undirected/call_bird/vanderlin
	recipient_job = /datum/job/lord
	name = "Call Royal Messenger"
	destinations = list("Monarch" = "the Monarch", "Cancel" = "cancel")

/datum/controller/subsystem/job
	/// Selected lobby players and their matching character slots, held until setup.
	var/list/siege_leaders = list()

/datum/controller/subsystem/job/proc/select_siege_leaders()
	siege_leaders.Cut()
	var/datum/job/monarch = GetJobType(/datum/job/lord)
	var/datum/job/warlord = GetJobType(/datum/job/siege/warlord)
	var/list/monarch_pool = list()
	var/list/warlord_pool = list()
	var/list/monarch_slots = list()
	var/list/warlord_slots = list()
	for(var/mob/dead/new_player/player in GLOB.new_player_list)
		if(!player.client || player.ready != PLAYER_READY_TO_PLAY || !is_unassigned_job(player.mind?.assigned_role))
			continue
		var/original_slot = player.client.prefs.default_slot
		player.cache_multi_ready_characters()
		var/count = length(player.multi_ready_characters)
		for(var/index in 1 to max(1, count))
			var/list/preferences = get_player_job_prefs(player, index)
			if(preferences[monarch.title] != JP_HIGH && preferences[warlord.title] != JP_HIGH)
				continue
			if(count)
				player.client.prefs.load_character(player.multi_ready_characters[index]["slot"])
			for(var/datum/job/role in list(monarch, warlord))
				if(preferences[role.title] != JP_HIGH || player.IsJobUnavailable(role.title) != JOB_AVAILABLE)
					continue
				if(!check_job_eligibility(player, role, preview = TRUE))
					continue
				if(role == monarch)
					monarch_pool[player] = get_player_job_weight(player, role)
					monarch_slots[player] = index
				else
					warlord_pool[player] = get_player_job_weight(player, role)
					warlord_slots[player] = index
		if(count && player.client)
			player.client.prefs.load_character(original_slot)

	// A player with two readied characters cannot fill both jobs. Keep a sole
	// Warlord candidate available even if they also applied for Monarch.
	if(length(warlord_pool) == 1)
		monarch_pool -= warlord_pool[1]
	if(!length(monarch_pool) || !length(warlord_pool))
		to_chat(world, span_boldwarning("Siege needs two different eligible players readied with High preference for Monarch and Ossland Warlord."))
		return FALSE
	var/mob/dead/new_player/ruler = pickweight(monarch_pool)
	warlord_pool -= ruler
	var/mob/dead/new_player/commander = pickweight(warlord_pool)
	siege_leaders[monarch] = list(ruler, monarch_slots[ruler])
	siege_leaders[warlord] = list(commander, warlord_slots[commander])
	return TRUE

/datum/controller/subsystem/job/proc/assign_siege_leaders()
	var/list/selections = siege_leaders
	siege_leaders = list()
	if(length(selections) != 2)
		return FALSE
	for(var/datum/job/role as anything in selections)
		var/mob/dead/new_player/player = selections[role][1]
		if(!player?.client || player.ready != PLAYER_READY_TO_PLAY || !is_unassigned_job(player.mind?.assigned_role))
			return FALSE
		if(length(player.multi_ready_characters))
			player.apply_multi_ready_character(selections[role][2])
		if(player.client.prefs.job_preferences[role.title] != JP_HIGH || !check_job_eligibility(player, role))
			return FALSE
	var/list/assigned = list()
	for(var/datum/job/role as anything in selections)
		var/mob/dead/new_player/player = selections[role][1]
		if(!player?.client || !AssignRole(player, role))
			for(var/datum/job/previous as anything in assigned)
				var/mob/dead/new_player/other = assigned[previous]
				other?.mind?.set_assigned_role(GetJobType(/datum/job/unassigned))
				previous.adjust_current_positions(-1)
			return FALSE
		assigned[role] = player
	return TRUE
