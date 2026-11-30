/datum/job/dignitary
	title = JOB_DIGNITARY
	tutorial = "A guest of the crown, hosted within the keep for your particular skills and connections. \
	See to your duties well, keep the royal family happy, and a comfortable and lucrative life lies ahead of you."
	display_order = JDO_DIGNITARY
	department_flag = NOBLEMEN
	job_flags = (JOB_ANNOUNCE_ARRIVAL | JOB_SHOW_IN_CREDITS | JOB_EQUIP_RANK | JOB_NEW_PLAYER_JOINABLE)
	factions = list(FACTION_TOWN, SUB_FACTION_KEEP)
	total_positions = 2
	spawn_positions = 2
	knows_the_town = TRUE
	known_by_the_town = TRUE
	jobs_i_always_know = KNOW_COURT_LIST
	jobs_always_know_me = KNOW_COURT_AGENT_LIST
	allowed_races = RACES_PLAYER_NONDISCRIMINATED
	outfit = /datum/outfit/dignitary
	advclass_cat_rolls = list(CTAG_DIGNITARY = 20)
	apprentice_name = JOB_SERVANT
	noble_income = 10
	give_bank_account = 100
	cmode_music = 'sound/music/cmode/nobility/combat_noble.ogg'
	allowed_ages = ALL_AGES_LIST
	exp_types_granted = list(EXP_TYPE_NOBLE)
	spells = list(/datum/action/cooldown/spell/undirected/call_bird)
	job_bitflag = BITFLAG_ROYALTY

/datum/attribute_holder/sheet/job/royal_chaplain
	raw_attribute_list = list(
		STAT_STRENGTH = 1,
		STAT_INTELLIGENCE = 2,
		STAT_CONSTITUTION = 2,
		STAT_SPEED = -2,
		/datum/attribute/skill/combat/axesmaces = 30,
		/datum/attribute/skill/combat/shields = 20,
		/datum/attribute/skill/misc/medicine = 20,
		/datum/attribute/skill/misc/riding = 20,
		/datum/attribute/skill/misc/climbing = 10,
		/datum/attribute/skill/misc/swimming = 10,
		/datum/attribute/skill/educated/reading = 40,
		/datum/attribute/skill/misc/athletics = 20,
		/datum/attribute/skill/misc/sewing = 10,
		/datum/attribute/skill/craft/cooking = 20,
		/datum/attribute/skill/combat/unarmed = 20,
		/datum/attribute/skill/combat/wrestling = 20,
		/datum/attribute/skill/magic/holy = 30,
	)

/datum/job/advclass/dignitary/royal_chaplain
	title = "Royal Chaplain"
	tutorial = "You were appointed personally and sent to this land by The Magisterium as a spiritual guide for the royal court. \
	You bring faith for her allies, and steel for her enemies. Ensure this land's nobility remembers the ties which bind us, and do not embarrass your superiors."
	outfit = /datum/outfit/dignitary/royal_chaplain
	category_tags = list(CTAG_DIGNITARY)
	allowed_patrons = ALL_ACOLYTE_PATRONS
	attribute_sheet = /datum/attribute_holder/sheet/job/royal_chaplain
	spells = list(/datum/action/cooldown/spell/undirected/call_bird/priest)

	traits = list(
		TRAIT_MEDIUMARMOR,
		TRAIT_NOBLE_BLOOD,
		TRAIT_NOBLE_POWER
	)

/datum/job/dignitary/royal_chaplain/after_spawn(mob/living/carbon/human/spawned, client/player_client)
	. = ..()

	var/holder = spawned.patron?.devotion_holder
	if(holder)
		var/datum/devotion/devotion = new holder()
		devotion.make_priest()
		devotion.grant_to(spawned)

/datum/outfit/dignitary/royal_chaplain
	name = "Royal Chaplain (Dignitary)"
	shirt = /obj/item/clothing/shirt/tunic
	pants = /obj/item/clothing/pants/tights
	armor = /obj/item/clothing/armor/chainmail/hauberk
	gloves = /obj/item/clothing/gloves/leather
	backl = /obj/item/storage/backpack/satchel
	belt = /obj/item/storage/belt/leather
	beltl = /obj/item/weapon/mace/gada
	shoes = /obj/item/clothing/shoes/boots/darkboots
	backpack_contents = list(
		/obj/item/storage/belt/pouch = 1,
		/obj/item/reagent_containers/glass/bottle/redwine = 1,
		/obj/item/reagent_containers/glass/cup/golden = 1,
		/obj/item/book/bibble = 1,
	)

/datum/outfit/dignitary/royal_chaplain/pre_equip(mob/living/carbon/human/equipped_human, visuals_only)
	. = ..()
	switch(equipped_human.patron?.type)
		if(/datum/patron/divine/astrata)
			head = /obj/item/clothing/head/roguehood/astrata
			neck = /obj/item/clothing/neck/psycross/silver/divine/astrata
			var/static/list/selectablecloak = list(
				"Astratan Robe" = /obj/item/clothing/shirt/robe/astrata,
				"Cadwyn Astratan Cloak" = /obj/item/clothing/cloak/cadwyn/astrata,
			)
			equipped_human.select_equippable(player_client, selectablecloak, message = "Choose your cloak of choice", title = "COURT_CHAPLAIN")
		if(/datum/patron/divine/eora)
			mask = /obj/item/clothing/face/operavisage
			neck = /obj/item/clothing/neck/psycross/silver/divine/eora
			cloak = /obj/item/clothing/shirt/robe/eora
		if(/datum/patron/divine/noc)
			head = /obj/item/clothing/head/roguehood/nochood
			neck = /obj/item/clothing/neck/psycross/silver/divine/noc
			cloak = /obj/item/clothing/shirt/robe/noc
		if(/datum/patron/divine/necra)
			head = /obj/item/clothing/head/padded/deathshroud
			neck = /obj/item/clothing/neck/psycross/silver/divine/necra
			var/static/list/selectablecloak = list(
				"Necran Robe" = /obj/item/clothing/shirt/robe/necra,
				"Cadwyn Necran Cloak" = /obj/item/clothing/cloak/cadwyn/necra,
			)
			equipped_human.select_equippable(player_client, selectablecloak, message = "Choose your cloak of choice", title = "COURT_CHAPLAIN")
		if(/datum/patron/divine/pestra)
			head = /obj/item/clothing/head/padded/pestra
			neck = /obj/item/clothing/neck/psycross/silver/divine/pestra
			cloak = /obj/item/clothing/shirt/robe/pestra
		if(/datum/patron/divine/dendor)
			head = /obj/item/clothing/head/padded/briarthorns
			neck = /obj/item/clothing/neck/psycross/silver/divine/dendor
			cloak = /obj/item/clothing/shirt/robe/dendor
		if(/datum/patron/divine/abyssor)
			head = /obj/item/clothing/head/padded/abyssor
			neck = /obj/item/clothing/neck/psycross/silver/divine/abyssor
			cloak = /obj/item/clothing/shirt/robe/abyssor
		if(/datum/patron/divine/ravox)
			head = /obj/item/clothing/head/helmet/leather/headscarf
			neck = /obj/item/clothing/neck/psycross/silver/divine/ravox
			var/static/list/selectablecloak = list(
				"Ravoxian Tabard" = /obj/item/clothing/cloak/stabard/templar/ravox,
				"Cadwyn Ravoxian Cloak" = /obj/item/clothing/cloak/cadwyn/ravox,
			)
			equipped_human.select_equippable(player_client, selectablecloak, message = "Choose your cloak of choice", title = "COURT_CHAPLAIN")
		if(/datum/patron/divine/xylix)
			head = /obj/item/clothing/head/roguehood/colored/random
			neck = /obj/item/clothing/neck/psycross/silver/divine/xylix
			cloak = /obj/item/clothing/shirt/robe/colored/purple
		if(/datum/patron/divine/malum)
			head = /obj/item/clothing/head/padded/malumhood
			neck = /obj/item/clothing/neck/psycross/silver/divine/malum
			cloak = /obj/item/clothing/shirt/robe/malum
		else
			head = /obj/item/clothing/head/roguehood/colored/random
			neck = /obj/item/clothing/neck/psycross/silver
			cloak = /obj/item/clothing/shirt/robe/colored/plain
