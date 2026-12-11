/datum/job/royalknight
	title = JOB_ROYAL_KNIGHT
	tutorial = "You are a knight of the royal family, elevated by your skill and steadfast devotion. \
	Sworn to protect the royal family, you stand as their shield, upholding their rule with steel and sacrifice. \
	Yet service is not without its trials, and your loyalty will be tested in ways both seen and unseen. \
	In the end, duty is a path you must walk carefully."
	department_flag = GARRISON
	job_flags = (JOB_ANNOUNCE_ARRIVAL | JOB_SHOW_IN_CREDITS | JOB_EQUIP_RANK | JOB_NEW_PLAYER_JOINABLE)
	display_order = JDO_ROYALKNIGHT
	factions = list(FACTION_TOWN, SUB_FACTION_GARRISON, SUB_FACTION_KEEP)
	outfit = /datum/outfit/royalknight
	total_positions = 2
	spawn_positions = 2
	selection_color = "#920909"

	allowed_ages = list(AGE_ADULT, AGE_MIDDLEAGED, AGE_IMMORTAL)
	allowed_races = RACES_PLAYER_NONDISCRIMINATED
	blacklisted_species = list(SPEC_ID_HALFLING, SPEC_ID_HALF_SNOW_ELF, SPEC_ID_SNOW_ELF)
	starting_wage = 40

	advclass_cat_rolls = list(CTAG_ROYALKNIGHT = 20)
	give_bank_account = 60
	knows_the_town = TRUE
	known_by_the_town = TRUE
	jobs_i_always_know = KNOW_COURT_LIST
	jobs_always_know_me = KNOW_COURT_AGENT_LIST
	cmode_music = 'sound/music/cmode/nobility/CombatKnight.ogg'
	job_bitflag = BITFLAG_GARRISON

	exp_type = list(EXP_TYPE_GARRISON, EXP_TYPE_COMBAT)
	exp_types_granted = list(EXP_TYPE_GARRISON, EXP_TYPE_COMBAT)
	exp_requirements = list(
		EXP_TYPE_GARRISON = 900,
		EXP_TYPE_COMBAT = 1200
	)

	honorary = "Sir"
	honorary_f = "Dame"
	tennite_triumph_exclusive = TRUE

	traits = list(
		TRAIT_HEAVYARMOR,
		TRAIT_MEDIUMARMOR,
		TRAIT_NOBLE_POWER
	)
	mind_traits = list(TRAIT_KNOWBANDITS)
	verbs = list(
		/mob/proc/haltyell
	)

/datum/job/royalknight/after_spawn(mob/living/carbon/human/spawned, client/player_client)
	. = ..()
	if(spawned.dna?.species?.id == SPEC_ID_HUMEN && spawned.gender == MALE)
		spawned.dna.species.soundpack_m = new /datum/voicepack/male/knight()

/datum/attribute_holder/sheet/job/royalknight/flail
	raw_attribute_list = list(
		/datum/attribute/skill/combat/shields = 10
	)
	clamped_adjustment = list(
		/datum/attribute/skill/combat/whipsflails = list(20, 40)
	)

/datum/attribute_holder/sheet/job/royalknight/sabre
	raw_attribute_list = list(
		/datum/attribute/skill/combat/shields = 10
	)
	clamped_adjustment = list(
		/datum/attribute/skill/combat/swords = list(20, 40)
	)

/datum/attribute_holder/sheet/job/royalknight/polearms
	raw_attribute_list = list()
	clamped_adjustment = list(
		/datum/attribute/skill/combat/polearms = list(20, 40)
	)

/datum/attribute_holder/sheet/job/royalknight/longsword
	raw_attribute_list = list()
	clamped_adjustment = list(
		/datum/attribute/skill/combat/swords = list(20, 40)
	)

/datum/attribute_holder/sheet/job/royalknight/mace
	raw_attribute_list = list(
		/datum/attribute/skill/combat/shields = 10
	)
	clamped_adjustment = list(
		/datum/attribute/skill/combat/axesmaces = list(20, 40)
	)

/datum/job/advclass/royalknight
	inherit_parent_title = TRUE
	should_reset_stats = FALSE
	exp_types_granted = list(EXP_TYPE_GARRISON, EXP_TYPE_COMBAT)
	factions = list(FACTION_TOWN, SUB_FACTION_KEEP)

/datum/job/advclass/royalknight/on_roundstart(mob/living/carbon/human/spawned, client/player_client)
	. = ..()
	var/static/list/selectable = list(
		"Halberd" = /obj/item/weapon/polearm/halberd,
		"Longsword" = /obj/item/weapon/sword/long,
		"Polehammer" = /obj/item/weapon/polearm/eaglebeak,
		"Flail & Shield" = /obj/item/weapon/flail/sflail,
		"Warhammer & Shield" = /obj/item/weapon/mace/warhammer/steel,
		"Sabre & Shield" = /obj/item/weapon/sword/sabre/dec,
	)

	var/choice = spawned.select_equippable(player_client, selectable, message = "Choose Your Specialisation", title = "KNIGHT")
	if(!choice)
		return

	var/grant_shield = TRUE

	switch(choice)
		if("Halberd")
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/royalknight/polearms)
			grant_shield = FALSE
		if("Longsword")
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/royalknight/longsword)
			grant_shield = FALSE
		if("Polehammer")
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/royalknight/polearms)
			grant_shield = FALSE
		if("Flail & Shield")
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/royalknight/flail)
		if("Warhammer & Shield")
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/royalknight/mace)
		if("Sabre & Shield")
			spawned.attributes?.add_sheet(/datum/attribute_holder/sheet/job/royalknight/sabre)

	if(grant_shield)
		var/obj/item/weapon/shield/tower/metal/shield = new /obj/item/weapon/shield/tower/metal()
		if(!spawned.equip_to_appropriate_slot(shield))
			qdel(shield)

	var/cloaks = list("Surcoat", "Tabard", "Jupon")
	var/cloaks_choice = tgui_input_list(spawned, "CHOOSE YOUR CLOAK.", "EQUIP YOURSELF.", cloaks)

	switch(cloaks_choice)
		if("Surcoat")
			spawned.equip_to_slot_or_del(new /obj/item/clothing/cloak/stabard/guard, ITEM_SLOT_CLOAK, TRUE)
		if("Tabard")
			spawned.equip_to_slot_or_del(new /obj/item/clothing/cloak/tabard/knight/guard, ITEM_SLOT_CLOAK, TRUE)
		if("Jupon")
			spawned.equip_to_slot_or_del(new /obj/item/clothing/cloak/stabard/jupon/guard, ITEM_SLOT_CLOAK, TRUE)

/datum/outfit/royalknight
	name = "Royal Knight Base"
	neck = /obj/item/clothing/neck/chaincoif
	pants = /obj/item/clothing/pants/platelegs
	shirt = /obj/item/clothing/armor/gambeson/arming
	wrists = /obj/item/storage/keyring/manorguard
	backl = /obj/item/storage/backpack/satchel
	beltl = /obj/item/weapon/knife/dagger/steel/special
	belt = /obj/item/storage/belt/leather/steel
	beltr = /obj/item/weapon/sword/arming
	scabbards = list(/obj/item/weapon/scabbard/sword/noble)

/datum/outfit/royalknight/post_equip(mob/living/carbon/human/H, visuals_only = FALSE)
	. = ..()
	if(H.cloak && !findtext(H.cloak.name, "([H.real_name])"))
		H.cloak.name = "[H.cloak.name] ([H.real_name])"

/datum/attribute_holder/sheet/job/royalknight/knight
	raw_attribute_list = list(
		STAT_STRENGTH = 3,
		STAT_PERCEPTION = 2,
		STAT_ENDURANCE = 2,
		STAT_CONSTITUTION = 2,
		STAT_INTELLIGENCE = 1,
		/datum/attribute/skill/combat/swords = 40,
		/datum/attribute/skill/combat/wrestling = 40,
		/datum/attribute/skill/combat/unarmed = 30,
		/datum/attribute/skill/combat/shields = 30,
		/datum/attribute/skill/combat/polearms = 30,
		/datum/attribute/skill/combat/whipsflails = 30,
		/datum/attribute/skill/combat/axesmaces = 30,
		/datum/attribute/skill/combat/knives = 20,
		/datum/attribute/skill/combat/bows = 30,
		/datum/attribute/skill/combat/crossbows = 40,
		/datum/attribute/skill/misc/athletics = 40,
		/datum/attribute/skill/misc/riding = 30,
		/datum/attribute/skill/misc/swimming = 20,
		/datum/attribute/skill/misc/climbing = 20,
		/datum/attribute/skill/educated/reading = 10,
		/datum/attribute/skill/educated/mathematics = 30
)

/datum/job/advclass/royalknight/knight
	title = JOB_ROYAL_KNIGHT
	tutorial = "The classic Knight in shining armor. Slightly more skilled then their Steam counterpart but has worse armor."
	outfit = /datum/outfit/royalknight/knight
	attribute_sheet = /datum/attribute_holder/sheet/job/royalknight/knight
	category_tags = list(CTAG_ROYALKNIGHT)

/datum/outfit/royalknight/knight
	name = JOB_ROYAL_KNIGHT
	armor = /obj/item/clothing/armor/plate/full
	gloves = /obj/item/clothing/gloves/plate
	shoes = /obj/item/clothing/shoes/boots/armor

// Helmet Selection (Royal Knight Exclusive)
/datum/job/advclass/royalknight/knight/on_roundstart(mob/living/carbon/human/spawned, client/player_client)
	. = ..()
	var/static/list/selectablehelmets = list(
		"Hounskull" = /obj/item/clothing/head/helmet/visored/hounskull,
		"Royal Knight Helmet" = /obj/item/clothing/head/helmet/visored/royalknight,
		"Knight Helmet" = /obj/item/clothing/head/helmet/visored/knight,
		"Decorated Knight Helmet" = /obj/item/clothing/head/helmet/heavy/decorated/knight,
		"Visored Sallet" = /obj/item/clothing/head/helmet/visored/sallet,
		"Bellow Sallet" = /obj/item/clothing/head/helmet/visored/bellow,
		"Decorated Golden Helmet" = /obj/item/clothing/head/helmet/heavy/decorated/golden,
	)

	spawned.select_equippable(player_client, selectablehelmets, message = "Choose Your Helmet", title = JOB_ROYAL_KNIGHT)

/datum/attribute_holder/sheet/job/royalknight/steam
	raw_attribute_list = list(
		STAT_STRENGTH = 3,
		STAT_PERCEPTION = 2,
		STAT_ENDURANCE = 2,
		STAT_CONSTITUTION = 2,
		STAT_INTELLIGENCE = 1,
		/datum/attribute/skill/combat/swords = 30,
		/datum/attribute/skill/combat/wrestling = 30,
		/datum/attribute/skill/combat/unarmed = 30,
		/datum/attribute/skill/combat/shields = 20,
		/datum/attribute/skill/combat/polearms = 20,
		/datum/attribute/skill/combat/whipsflails = 20,
		/datum/attribute/skill/combat/axesmaces = 20,
		/datum/attribute/skill/combat/knives = 20,
		/datum/attribute/skill/combat/bows = 20,
		/datum/attribute/skill/combat/crossbows = 30,
		/datum/attribute/skill/misc/athletics = 40,
		/datum/attribute/skill/misc/riding = 30,
		/datum/attribute/skill/misc/swimming = 20,
		/datum/attribute/skill/misc/climbing = 20,
		/datum/attribute/skill/educated/reading = 10,
		/datum/attribute/skill/educated/mathematics = 30,
		/datum/attribute/skill/craft/engineering = 30,
	)

/datum/job/advclass/royalknight/steam
	title = "Steam Knight"
	tutorial = "The pinnacle of Vanderlin's steam technology. \
	Start with a set of Steam Armor that requires steam to function. \
	The suit is powerful when powered but will slow you down when not \
	learning how to use it has cost you precious time \
	you could have spent learning to use other weapons."
	outfit = /datum/outfit/royalknight/steam
	attribute_sheet = /datum/attribute_holder/sheet/job/royalknight/steam
	category_tags = list(CTAG_ROYALKNIGHT)

/datum/outfit/royalknight/steam
	name = "Steam Knight"
	armor = /obj/item/clothing/armor/steam
	head = /obj/item/clothing/head/helmet/heavy/steam
	gloves = /obj/item/clothing/gloves/plate/steam
	shoes = /obj/item/clothing/shoes/boots/armor/steam
	backr = /obj/item/clothing/cloak/boiler

/datum/outfit/royalknight/steam/post_equip(mob/living/carbon/human/H, visuals_only = FALSE)
	. = ..()
	if(H.backr && istype(H.backr, /obj/item/clothing/cloak/boiler))
		var/obj/item/clothing/cloak/boiler/B = H.backr
		SEND_SIGNAL(B, COMSIG_ATOM_STEAM_INCREASE, 1000)

/datum/outfit/royalknight/steam/pre_equip(mob/living/carbon/human/H)
	. = ..()
	if(H.gender == FEMALE)
		H.underwear = "Femleotard"
		H.underwear_color = CLOTHING_SOOT_BLACK
		H.update_body()

/datum/outfit/royalknight/knight/pre_equip(mob/living/carbon/human/H, visuals_only)
	. = ..()
	if(H.gender == FEMALE)
		H.underwear = "Femleotard"
		H.underwear_color = CLOTHING_SOOT_BLACK
		H.update_body()
