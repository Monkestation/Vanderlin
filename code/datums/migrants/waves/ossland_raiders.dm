/datum/migrant_role/forestenforcer
	name = "Hersir"
	greet_text = "After weeks of travel by sea and land, you arrive in these lands to fulfill your mission. Sent to bring back the skulls of exotic beasts, preach the Great Hunt, and loot steel unavailable in your homeland, you won't return empty handed."
	migrant_job = /datum/job/migrant/forestenforcer

/datum/attribute_holder/sheet/job/migrant/forestenforcer
	raw_attribute_list = list(
		STAT_STRENGTH = 3, //so they can get 12 str to wield their maul
		STAT_ENDURANCE = 3,
		STAT_CONSTITUTION = 3,
		STAT_SPEED = -2, //lowered to offset the str boost
		/datum/attribute/skill/misc/swimming = 30,
		/datum/attribute/skill/misc/climbing = 40,
		/datum/attribute/skill/misc/athletics = 20,
		/datum/attribute/skill/educated/reading = 10,
		/datum/attribute/skill/misc/riding = 20,
		/datum/attribute/skill/craft/crafting = 20,
		/datum/attribute/skill/labor/lumberjacking = 10,
		/datum/attribute/skill/labor/butchering = 20,
		/datum/attribute/skill/craft/carpentry = 10,
		/datum/attribute/skill/misc/sewing = 20,
		/datum/attribute/skill/craft/tanning = 10,
		/datum/attribute/skill/craft/tanning/patching = 20,
		/datum/attribute/skill/combat/axesmaces = 40,
		/datum/attribute/skill/combat/swords = 30,
		/datum/attribute/skill/combat/knives = 20,
		/datum/attribute/skill/combat/shields = 30,
		/datum/attribute/skill/combat/bows = 10,
		/datum/attribute/skill/combat/wrestling = 30,
		/datum/attribute/skill/combat/unarmed = 30
	)

/datum/job/migrant/forestenforcer
	title = "Hersir"
	tutorial = "You are the leader of a warband from Ossland, that has arrived to these lands to pillage, hunt or gather new followers. Remember the traditions of the Great Hunt and ensure your soldiers do the same."
	outfit = /datum/outfit/forestenforcer

	allowed_ages = list(AGE_MIDDLEAGED, AGE_OLD, AGE_IMMORTAL)
	allowed_races = RACES_PLAYER_ALL
	blacklisted_species = list(SPEC_ID_HALFLING, SPEC_ID_KOBOLD, SPEC_ID_KOBOLD_FORMIKRAG, SPEC_ID_HALF_SNOW_ELF, SPEC_ID_SNOW_ELF)


	exp_types_granted  = list(EXP_TYPE_COMBAT)


	attribute_sheet = /datum/attribute_holder/sheet/job/migrant/forestenforcer

	traits = list(
		TRAIT_HEAVYARMOR,
		TRAIT_MEDIUMARMOR,
		TRAIT_FORAGER
	)

	languages = list(/datum/language/gronnic)

	cmode_music = 'sound/music/cmode/garrison/CombatForestGarrison.ogg'

/datum/job/migrant/forestenforcer/after_spawn(mob/living/carbon/human/spawned, client/player_client)
	. = ..()
	add_verb(spawned, /mob/proc/haltyell)
	spawned.set_patron(/datum/patron/alternate/great_hunt/proven)

	spawned.set_accent(ACCENT_OSSLAND)

/datum/outfit/forestenforcer
	name = "Hersir (Migrant wave)"
	cloak = /obj/item/clothing/cloak/savage
	armor = /obj/item/clothing/armor/plate/iron/gronn
	shirt = /obj/item/clothing/armor/chainmail/hauberk/gronn
	pants = /obj/item/clothing/pants/platelegs/iron/gronn
	shoes = /obj/item/clothing/shoes/boots/armor/gronn
	wrists = /obj/item/clothing/wrists/bracers/leather
	head = /obj/item/clothing/head/helmet/heavy/ironplate/gronn
	gloves = /obj/item/clothing/gloves/plate/iron/gronn
	neck = /obj/item/clothing/neck/bevor
	belt = /obj/item/storage/belt/leather
	beltr = /obj/item/storage/belt/pouch/coins/mid
	backl = /obj/item/storage/backpack/satchel
	r_hand = /obj/item/weapon/mace/goden/maul
	backpack_contents = list(
		/obj/item/weapon/knife/hunting = 1,
		/obj/item/rope/chain = 1,
		/obj/item/flashlight/flare/torch/lantern = 1,
	)

/datum/migrant_role/osslandraider
	name = "Ossland Raider"
	greet_text = "After weeks of travel by sea and land, you arrive in these lands to fulfill your mission. Sent to bring back the skulls of exotic beasts, preach the Great Hunt, and loot steel unavailable in your homeland, you won't return empty handed."
	migrant_job = /datum/job/migrant/osslandraider

/datum/job/migrant/osslandraider
	title = "Ossland Raider"
	tutorial = "You have chosen to join the raiding party to prove your worth in the Cycle. Follow your hersir's orders. Stay with the pack and don't stray from the Hunt's path."

	allowed_ages = ALL_AGES_LIST
	allowed_races = RACES_PLAYER_ALL
	blacklisted_species = list(SPEC_ID_HALFLING, SPEC_ID_KOBOLD, SPEC_ID_KOBOLD_FORMIKRAG, SPEC_ID_HALF_SNOW_ELF, SPEC_ID_SNOW_ELF)

	can_have_apprentices = FALSE
	cmode_music = 'sound/music/cmode/garrison/CombatForestGarrison2.ogg'

	outfit = /datum/outfit/osslandraider
	advclass_cat_rolls = list(CTAG_OSSLAND = 20)

	exp_types_granted = list(EXP_TYPE_COMBAT)

	verbs = list(
		/mob/proc/haltyell
	)

	languages = list(/datum/language/gronnic)

/datum/job/migrant/osslandraider/after_spawn(mob/living/carbon/human/spawned, client/player_client)
	. = ..()
	add_verb(spawned, /mob/proc/haltyell)
	spawned.set_patron(/datum/patron/alternate/great_hunt/proven)

	spawned.set_accent(ACCENT_OSSLAND)

/datum/outfit/osslandraider
	name = "Ossland Raider Base"
	pants = /obj/item/clothing/pants/trou/leather/splint/gronn
	shoes = /obj/item/clothing/shoes/boots/darkboots
	wrists = /obj/item/clothing/wrists/bracers/leather/brigandine
	gloves = /obj/item/clothing/gloves/chain/gronn
	belt = /obj/item/storage/belt/leather
	backl = /obj/item/storage/backpack/satchel
	backpack_contents = list(
		/obj/item/needle/thorn = 1,
		/obj/item/flashlight/flare/torch/lantern = 1,
	)

/datum/outfit/osslandraider/pre_equip(mob/living/carbon/human/equipped_human, visuals_only)
	. = ..()
	if(SSmapping.config.map_name == "Rosewood" || SSmapping.config.map_name == "White Palace Pass")
		cloak = /obj/item/clothing/cloak/forrestercloak/snow
	else
		cloak = /obj/item/clothing/cloak/forrestercloak

/datum/job/advclass/osslandraider
	exp_types_granted = list(EXP_TYPE_COMBAT)
	banned_patrons = list()
	factions = list(FACTION_FOREIGNERS)

/datum/attribute_holder/sheet/job/osslandraider/infantry
	raw_attribute_list = list(
		STAT_STRENGTH = 2,
		STAT_ENDURANCE = 3,
		STAT_CONSTITUTION = 3,
		STAT_SPEED = -1,
		/datum/attribute/skill/misc/swimming = 30,
		/datum/attribute/skill/misc/climbing = 40,
		/datum/attribute/skill/misc/athletics = 20,
		/datum/attribute/skill/educated/reading = 10,
		/datum/attribute/skill/misc/riding = 20,
		/datum/attribute/skill/craft/crafting = 20,
		/datum/attribute/skill/labor/lumberjacking = 10,
		/datum/attribute/skill/labor/butchering = 20,
		/datum/attribute/skill/craft/carpentry = 10,
		/datum/attribute/skill/misc/sewing = 20,
		/datum/attribute/skill/craft/tanning = 10,
		/datum/attribute/skill/craft/tanning/patching = 20,
		/datum/attribute/skill/combat/axesmaces = 33,
		/datum/attribute/skill/combat/whipsflails = 33,
		/datum/attribute/skill/combat/swords = 30,
		/datum/attribute/skill/combat/knives = 20,
		/datum/attribute/skill/combat/shields = 30,
		/datum/attribute/skill/combat/bows = 10,
		/datum/attribute/skill/combat/wrestling = 30,
		/datum/attribute/skill/combat/unarmed = 30
	)

/datum/job/advclass/osslandraider/infantry
	title = "Thegn Ravager"
	tutorial = "In the many battles, you alone were deployed to the front lines, caving skulls and chopping legs - saving your family-at-arms through your reckless diversions. With your bloodied axe and flail, every swing and crack was another hatch on your tally. Now the forest is calmer, for the moment. Keep up your indomitable spirit and tireless zeal. Let no orc or goblin past."
	outfit = /datum/outfit/osslandraider/infantry
	category_tags = list(CTAG_OSSLAND)
	allowed_ages = ALL_AGES_LIST
	blacklisted_species = list(SPEC_ID_HALFLING, SPEC_ID_KOBOLD, SPEC_ID_KOBOLD_FORMIKRAG, SPEC_ID_HALF_SNOW_ELF, SPEC_ID_SNOW_ELF)

	attribute_sheet = /datum/attribute_holder/sheet/job/osslandraider/infantry

	traits = list(
		TRAIT_MEDIUMARMOR,
		TRAIT_FORAGER,
	)

/datum/outfit/osslandraider/infantry
	name = "Thegn Ravager"
	head = /obj/item/clothing/head/helmet/medium/decorated/skullmet
	neck = /obj/item/clothing/neck/gorget
	shirt = /obj/item/clothing/armor/chainmail/hauberk/gronn
	beltl = /obj/item/weapon/flail/militia
	beltr = /obj/item/weapon/axe/iron
	armor = /obj/item/clothing/armor/leather/advanced/forrester
	backr = /obj/item/weapon/shield/heater
	backpack_contents = list(
		/obj/item/weapon/knife/hunting = 1,
		/obj/item/rope/chain = 1,
		/obj/item/storage/belt/pouch/coins/poor = 1
	)

/datum/attribute_holder/sheet/job/osslandraider/ranger
	raw_attribute_list = list(
		STAT_STRENGTH = -3,
		STAT_ENDURANCE = 1,
		STAT_PERCEPTION = 3,
		STAT_SPEED = 3,
		/datum/attribute/skill/misc/swimming = 30,
		/datum/attribute/skill/misc/climbing = 40,
		/datum/attribute/skill/misc/athletics = 20,
		/datum/attribute/skill/educated/reading = 10,
		/datum/attribute/skill/misc/riding = 20,
		/datum/attribute/skill/craft/crafting = 20,
		/datum/attribute/skill/labor/lumberjacking = 10,
		/datum/attribute/skill/labor/butchering = 20,
		/datum/attribute/skill/craft/carpentry = 10,
		/datum/attribute/skill/misc/sewing = 20,
		/datum/attribute/skill/craft/tanning = 10,
		/datum/attribute/skill/craft/tanning/patching = 20,
		/datum/attribute/skill/combat/bows = 33,
		/datum/attribute/skill/combat/crossbows = 33,
		/datum/attribute/skill/combat/knives = 30,
		/datum/attribute/skill/combat/axesmaces = 10,
		/datum/attribute/skill/combat/wrestling = 10
	)

/datum/job/advclass/osslandraider/ranger
	title = "Thegn Ranger"
	tutorial = "In the many battles, you were always one of the fastest, as well as one of the frailest in the platoon. Your trusty bow has served you well- of course, none you've set your sights on have found the tongue to disagree."
	outfit = /datum/outfit/osslandraider/ranger
	category_tags = list(CTAG_OSSLAND)
	allowed_ages = ALL_AGES_LIST
	blacklisted_species = list(SPEC_ID_HALFLING, SPEC_ID_KOBOLD, SPEC_ID_KOBOLD_FORMIKRAG, SPEC_ID_HALF_SNOW_ELF, SPEC_ID_SNOW_ELF)

	attribute_sheet = /datum/attribute_holder/sheet/job/osslandraider/ranger

	traits = list(
		TRAIT_DODGEEXPERT,
		TRAIT_FORAGER
	)

/datum/outfit/osslandraider/ranger
	name = "Thegn Ranger"
	head = /obj/item/clothing/head/helmet/medium/decorated/skullmet
	neck = /obj/item/clothing/neck/highcollier
	shirt = /obj/item/clothing/armor/gambeson
	gloves = /obj/item/clothing/gloves/angle/gronn
	beltl = /obj/item/weapon/knife/cleaver/combat
	beltr = /obj/item/ammo_holder/quiver/arrows
	armor = /obj/item/clothing/armor/leather/advanced/forrester
	backr = /obj/item/gun/ballistic/bow/long
	backpack_contents = list(
		/obj/item/weapon/knife/hunting = 1,
		/obj/item/rope/chain = 1,
		/obj/item/storage/belt/pouch/coins/poor = 1
	)

/datum/attribute_holder/sheet/job/osslandraider/reaver
	raw_attribute_list = list(
		STAT_STRENGTH = 2,
		STAT_CONSTITUTION = 2,
		STAT_ENDURANCE = 2,
		STAT_SPEED = 1,
		/datum/attribute/skill/misc/swimming = 30,
		/datum/attribute/skill/misc/climbing = 40,
		/datum/attribute/skill/misc/athletics = 30,
		/datum/attribute/skill/educated/reading = 10,
		/datum/attribute/skill/misc/riding = 20,
		/datum/attribute/skill/craft/crafting = 20,
		/datum/attribute/skill/labor/lumberjacking = 10,
		/datum/attribute/skill/labor/butchering = 20,
		/datum/attribute/skill/craft/carpentry = 10,
		/datum/attribute/skill/misc/sewing = 20,
		/datum/attribute/skill/craft/tanning = 10,
		/datum/attribute/skill/craft/tanning/patching = 20,
		/datum/attribute/skill/combat/wrestling = 30,
		/datum/attribute/skill/combat/unarmed = 30,
		/datum/attribute/skill/combat/knives = 20,
		/datum/attribute/skill/combat/axesmaces = 33
	)

/datum/job/advclass/osslandraider/reaver
	title = "Thegn Reaver"
	tutorial = "In your youth you took an oath to never shy from a hit. Axe in hand, thirsting for blood, you simply enjoy the <i>chaos of battle...</i>"
	outfit = /datum/outfit/osslandraider/reaver
	category_tags = list(CTAG_OSSLAND)
	allowed_ages = ALL_AGES_LIST
	blacklisted_species = list(SPEC_ID_HALFLING, SPEC_ID_KOBOLD, SPEC_ID_KOBOLD_FORMIKRAG, SPEC_ID_HALF_SNOW_ELF, SPEC_ID_SNOW_ELF)

	attribute_sheet = /datum/attribute_holder/sheet/job/osslandraider/reaver

	traits = list(
		TRAIT_DUALWIELDER,
		TRAIT_MEDIUMARMOR,
		TRAIT_IGNOREDAMAGESLOWDOWN,
		TRAIT_FORAGER,
	)

/datum/outfit/osslandraider/reaver
	name = "Thegn Reaver"
	head = /obj/item/clothing/head/helmet/medium/decorated/skullmet
	neck = /obj/item/clothing/neck/gorget
	shirt = /obj/item/clothing/armor/chainmail/hauberk/gronn
	beltl = /obj/item/weapon/mace/steel/morningstar
	armor = /obj/item/clothing/armor/leather/advanced/forrester
	backr = /obj/item/weapon/axe/iron
	beltr = /obj/item/weapon/axe/iron
	backpack_contents = list(
		/obj/item/weapon/knife/hunting = 1,
		/obj/item/rope/chain = 1,
		/obj/item/storage/belt/pouch/coins/poor = 1
	)

/datum/attribute_holder/sheet/job/osslandraider/ossland_scout
	raw_attribute_list = list(
		STAT_STRENGTH = 2,
		STAT_ENDURANCE = -1,
		STAT_CONSTITUTION = 1,
		STAT_SPEED = 2,
		/datum/attribute/skill/misc/swimming = 20,
		/datum/attribute/skill/misc/climbing = 30,
		/datum/attribute/skill/misc/athletics = 20,
		/datum/attribute/skill/educated/reading = 10,
		/datum/attribute/skill/misc/riding = 20,
		/datum/attribute/skill/craft/crafting = 20,
		/datum/attribute/skill/labor/lumberjacking = 20,
		/datum/attribute/skill/labor/butchering = 20,
		/datum/attribute/skill/craft/carpentry = 10,
		/datum/attribute/skill/misc/sewing = 20,
		/datum/attribute/skill/craft/tanning = 10,
		/datum/attribute/skill/craft/tanning/patching = 20,
		/datum/attribute/skill/combat/knives = 20,
		/datum/attribute/skill/combat/shields = 30,
		/datum/attribute/skill/combat/bows = 10,
		/datum/attribute/skill/combat/wrestling = 30,
		/datum/attribute/skill/combat/unarmed = 35
	)

/datum/job/advclass/osslandraider/ossland_scout
	title = "Huskarl Scout"
	tutorial = "The younger of your band do not remember the Goblin Wars as deeply as you. Keep up your vigilance. Pass down your knowledge to those less experienced in the Hunt. When the Graggarspawn tide rises again, you'll be the first to know."
	outfit = /datum/outfit/osslandraider/ossland_scout
	category_tags = list(CTAG_OSSLAND)
	allowed_ages = list(AGE_MIDDLEAGED, AGE_OLD, AGE_IMMORTAL)
	blacklisted_species = list(SPEC_ID_HALFLING, SPEC_ID_KOBOLD, SPEC_ID_KOBOLD_FORMIKRAG, SPEC_ID_HALF_SNOW_ELF, SPEC_ID_SNOW_ELF)

	attribute_sheet = /datum/attribute_holder/sheet/job/osslandraider/ossland_scout

	traits = list(
		TRAIT_DUALWIELDER,
		TRAIT_MEDIUMARMOR,
		TRAIT_FORAGER,
		TRAIT_CLOSECOMBAT,
	)
	verbs = list(
		/mob/proc/haltyell
	)

	spells = list(
		/datum/action/innate/clench_fists
	)

/datum/outfit/osslandraider/ossland_scout
	name = "Huskarl Scout"
	head = /obj/item/clothing/head/helmet/bascinet/owl/gronn/ownel
	shirt = /obj/item/clothing/armor/chainmail/hauberk/gronn
	gloves = /obj/item/clothing/gloves/angle/gronnfur
	pants = /obj/item/clothing/pants/trou/leather/gronn
	armor = /obj/item/clothing/armor/leather/gronn
	beltl = /obj/item/weapon/handclaw/gronn
	beltr = /obj/item/weapon/handclaw/gronn
	backpack_contents = list(
		/obj/item/weapon/knife/hunting = 1,
		/obj/item/rope/chain = 1,
		/obj/item/storage/belt/pouch/coins/poor = 1
	)

/datum/attribute_holder/sheet/job/osslandraider/ossland_fighter
	raw_attribute_list = list(
		STAT_STRENGTH = 2,
		STAT_ENDURANCE = 3,
		STAT_CONSTITUTION = 2,
		STAT_SPEED = -1,
		/datum/attribute/skill/misc/swimming = 20,
		/datum/attribute/skill/misc/climbing = 30,
		/datum/attribute/skill/misc/athletics = 20,
		/datum/attribute/skill/educated/reading = 10,
		/datum/attribute/skill/misc/riding = 20,
		/datum/attribute/skill/craft/crafting = 20,
		/datum/attribute/skill/labor/lumberjacking = 20,
		/datum/attribute/skill/labor/butchering = 20,
		/datum/attribute/skill/craft/carpentry = 10,
		/datum/attribute/skill/misc/sewing = 20,
		/datum/attribute/skill/craft/tanning = 10,
		/datum/attribute/skill/craft/tanning/patching = 20,
		/datum/attribute/skill/combat/swords = 33,
		/datum/attribute/skill/combat/knives = 20,
		/datum/attribute/skill/combat/shields = 30,
		/datum/attribute/skill/combat/bows = 10,
		/datum/attribute/skill/combat/wrestling = 30,
		/datum/attribute/skill/combat/unarmed = 20
	)

/datum/job/advclass/osslandraider/ossland_fighter
	title = "Huskarl Fighter"
	tutorial = "The younger of your band do not remember the Goblin Wars as closely as you. Uphold your warband's oath to the crown. Let no orc, goblin, or beast slay those who aren't ready to go to the Skull. Your blade stands between them and being severed from the cycle."
	outfit = /datum/outfit/osslandraider/ossland_fighter
	category_tags = list(CTAG_OSSLAND)
	allowed_ages = list(AGE_MIDDLEAGED, AGE_OLD, AGE_IMMORTAL)
	blacklisted_species = list(SPEC_ID_HALFLING, SPEC_ID_KOBOLD, SPEC_ID_KOBOLD_FORMIKRAG, SPEC_ID_HALF_SNOW_ELF, SPEC_ID_SNOW_ELF)

	attribute_sheet = /datum/attribute_holder/sheet/job/osslandraider/ossland_fighter

	traits = list(
		TRAIT_MEDIUMARMOR,
		TRAIT_FORAGER
	)
	verbs = list(
		/mob/proc/haltyell
	)

/datum/outfit/osslandraider/ossland_fighter
	name = "Huskarl Fighter"
	head = /obj/item/clothing/head/helmet/bascinet/owl/gronn
	shirt = /obj/item/clothing/armor/chainmail/hauberk/gronn
	gloves = /obj/item/clothing/gloves/chain/gronn
	beltl = /obj/item/weapon/sword/short/gronn
	pants = /obj/item/clothing/pants/trou/leather/splint/gronn
	armor = /obj/item/clothing/armor/leather/gronn
	backr = /obj/item/weapon/shield/wood
	backpack_contents = list(
		/obj/item/weapon/knife/hunting = 1,
		/obj/item/rope/chain = 1,
		/obj/item/storage/belt/pouch/coins/poor = 1
	)

/datum/migrant_role/gothi
	name = "Gothi"
	greet_text = "Once a great warrior of Ossland, you partook in many raids before this one. Now, as an old preacher of the Great Hunt, you serve as a spiritual guide and a medic of the warband. You are aware that your time is running out. If you were to fall, you ought to die like a true hunter."
	migrant_job = /datum/job/advclass/pilgrim/wandering_gothi

/datum/job/migrant/gothi
	title = "Gothi"
	tutorial = "Once a great warrior of Ossland, you partook in many raids before this one. Now, as an old preacher of the Great Hunt, you serve as a spiritual guide and a medic of the warband. You are aware that your time is running out. If you were to fall, you ought to die like a true hunter."
	outfit = /datum/outfit/pilgrim/gothi

	allowed_ages = list(AGE_OLD, AGE_IMMORTAL)
	allowed_races = RACES_PLAYER_ALL
	blacklisted_species = list(SPEC_ID_HALFLING, SPEC_ID_KOBOLD, SPEC_ID_KOBOLD_FORMIKRAG, SPEC_ID_HALF_SNOW_ELF, SPEC_ID_SNOW_ELF)

/datum/migrant_wave/ossland_raiders
	name = "Ossland Raiders"
	max_spawns = 5
	shared_wave_type = /datum/migrant_wave/ossland_raiders
	downgrade_wave = /datum/migrant_wave/ossland_raiders_down
	weight = 10
	roles = list(
		/datum/migrant_role/forestenforcer = 1,
		/datum/migrant_role/gothi = 1,
		/datum/migrant_role/osslandraider = 4,
	)
	greet_text = "After weeks of travel by sea and land, you arrive in these lands to fulfill your mission. Sent to bring back the skulls of exotic beasts, preach the Great Hunt, and loot steel unavailable in your homeland, you won't return empty handed."

/datum/migrant_wave/ossland_raiders_down
	name = "Ossland Raiders"
	shared_wave_type = /datum/migrant_wave/ossland_raiders
	downgrade_wave = /datum/migrant_wave/ossland_raiders_down_one
	can_roll = FALSE
	roles = list(
		/datum/migrant_role/forestenforcer = 1,
		/datum/migrant_role/gothi = 1,
		/datum/migrant_role/osslandraider = 3,
	)
	greet_text = "After weeks of travel by sea and land, you arrive in these lands to fulfill your mission. Sent to bring back the skulls of exotic beasts, preach the Great Hunt, and loot steel unavailable in your homeland, you won't return empty handed."

/datum/migrant_wave/ossland_raiders_down_one
	name = "Ossland Raiders"
	shared_wave_type = /datum/migrant_wave/ossland_raiders
	downgrade_wave = /datum/migrant_wave/ossland_raiders_down_two
	can_roll = FALSE
	roles = list(
		/datum/migrant_role/forestenforcer = 1,
		/datum/migrant_role/gothi = 1,
		/datum/migrant_role/osslandraider = 2,
	)
	greet_text = "After weeks of travel by sea and land, you arrive in these lands to fulfill your mission. Sent to bring back the skulls of exotic beasts, preach the Great Hunt, and loot steel unavailable in your homeland, you won't return empty handed."

/datum/migrant_wave/ossland_raiders_down_two
	name = "Ossland Raiders"
	shared_wave_type = /datum/migrant_wave/ossland_raiders
	downgrade_wave = /datum/migrant_wave/ossland_raiders_down_three
	can_roll = FALSE
	roles = list(
		/datum/migrant_role/forestenforcer = 1,
		/datum/migrant_role/gothi = 1,
		/datum/migrant_role/osslandraider = 1,
	)
	greet_text = "After weeks of travel by sea and land, you arrive in these lands to fulfill your mission. Sent to bring back the skulls of exotic beasts, preach the Great Hunt, and loot steel unavailable in your homeland, you won't return empty handed."

/datum/migrant_wave/ossland_raiders_down_three
	name = "Ossland Raiders"
	shared_wave_type = /datum/migrant_wave/ossland_raiders
	downgrade_wave = /datum/migrant_wave/ossland_raiders_down_four
	can_roll = FALSE
	roles = list(
		/datum/migrant_role/forestenforcer = 1,
		/datum/migrant_role/gothi = 1,
	)
	greet_text = "After weeks of travel by sea and land, you arrive in these lands to fulfill your mission. Sent to bring back the skulls of exotic beasts, preach the Great Hunt, and loot steel unavailable in your homeland, you won't return empty handed."

/datum/migrant_wave/ossland_raiders_down_four
	name = "Ossland Raiders"
	shared_wave_type = /datum/migrant_wave/ossland_raiders
	can_roll = FALSE
	roles = list(
		/datum/migrant_role/forestenforcer = 1,
	)
	greet_text = "After weeks of travel by sea and land, you arrive in these lands to fulfill your mission. Sent to bring back the skulls of exotic beasts, preach the Great Hunt, and loot steel unavailable in your homeland, you won't return empty handed."
