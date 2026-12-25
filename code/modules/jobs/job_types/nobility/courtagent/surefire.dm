/datum/attribute_holder/sheet/job/courtagent/surefire
	raw_attribute_list = list(
		STAT_PERCEPTION = 2, //use slurbow from a range!
		STAT_SPEED = -1, // fuck you no running!
		/datum/attribute/skill/misc/swimming = 20,
		/datum/attribute/skill/misc/climbing = 30,
		/datum/attribute/skill/misc/sneaking = 30,
		/datum/attribute/skill/combat/wrestling = 20,
		/datum/attribute/skill/misc/athletics = 30,
		/datum/attribute/skill/combat/unarmed = 20,
		/datum/attribute/skill/combat/crossbows = 35,
		/datum/attribute/skill/combat/axesmaces = 25,
		/datum/attribute/skill/combat/swords = 20,
		/datum/attribute/skill/educated/reading = 10,
	)

/datum/job/advclass/courtagent/grenzsurefire
	title = "Grenzelhoft Surefire"
	tutorial = "You are one of the Hand's loyal Agents. \
	You were once training to be a knight of the Black Empire, but due to some mistakes, you were cast aside. \
	Eventually, you settled for less. You serve as a bodyguard and marksman for the Hand. \
	With your slurbow in hand, you can place bolts where they are needed, quickly and precisely."
	allowed_races = RACES_PLAYER_GRENZ_MERC
	outfit = /datum/outfit/courtagent/surefire

	attribute_sheet = /datum/attribute_holder/sheet/job/courtagent/surefire

	traits = list(TRAIT_MEDIUMARMOR)
	languages = list(/datum/language/newpsydonic)
	category_tags = list(CTAG_COURTAGENT)

	cmode_music = 'sound/music/cmode/combat_grenzelhoft.ogg'

/datum/outfit/courtagent/surefire
	name = "Grenzelhoft Surefire (Court Agent)"
	neck = /obj/item/clothing/neck/chaincoif
	pants = /obj/item/clothing/pants/grenzelpants
	shoes = /obj/item/clothing/shoes/rare/grenzelhoft
	gloves = /obj/item/clothing/gloves/angle/grenzel
	shirt = /obj/item/clothing/shirt/grenzelhoft
	backl = /obj/item/storage/backpack/satchel/black
	backr = /obj/item/gun/ballistic/bow/cross/slur
	belt = /obj/item/storage/belt/leather/black/courtagent
	beltl = /obj/item/weapon/axe/steel
	beltr = /obj/item/ammo_holder/quiver/bolts
	head = /obj/item/clothing/head/helmet/skullcap/grenzelhoft
	armor = /obj/item/clothing/armor/cuirass/grenzelhoft
	backpack_contents = list(
		/obj/item/storage/belt/pouch/coins/poor = 1,
		/obj/item/reagent_containers/glass/bottle/poison = 1,
		/obj/item/reagent_containers/glass/bottle/stampoison = 1,
	)

/datum/outfit/courtagent/surefire/pre_equip(mob/living/carbon/human/H)
	. = ..()
	if(H.gender == FEMALE)
		H.underwear = "Femleotard"
		H.underwear_color = CLOTHING_SOOT_BLACK
		H.update_body()

/datum/job/advclass/courtagent/grenzsurefire/after_spawn(mob/living/carbon/human/H)
	. = ..()
	H.merctype = 2
	H.set_accent(ACCENT_GRENZ)
