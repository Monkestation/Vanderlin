/datum/attribute_holder/sheet/job/courtagent/occult
	raw_attribute_list = list(
		STAT_PERCEPTION = 3,
		STAT_INTELLIGENCE = 3,
		STAT_STRENGTH = -2,
		STAT_CONSTITUTION = -1,
		STAT_ENDURANCE = 1,
		/datum/attribute/skill/combat/unarmed = 20,
		/datum/attribute/skill/combat/wrestling = 20,
		/datum/attribute/skill/combat/knives = 20,
		/datum/attribute/skill/combat/polearms = 20,
		/datum/attribute/skill/magic/blood = 30,
		/datum/attribute/skill/misc/athletics = 20,
		/datum/attribute/skill/misc/swimming = 20,
		/datum/attribute/skill/misc/sneaking = 30,
		/datum/attribute/skill/misc/climbing = 30,
		/datum/attribute/skill/misc/lockpicking = 30,
		/datum/attribute/skill/misc/stealing = 30,
		/datum/attribute/skill/craft/crafting = 20,
		/datum/attribute/skill/educated/reading = 50
	)

/datum/job/advclass/courtagent/occult
	title = "Occult Librarian"
	tutorial = "You are one of the Hand's loyal Agents. \
	Professionally a historian and researcher of the arts of magic and ancient mysteries, you found a forgotten book you were never meant to see. \
	Studying from this dark grimoire you learnt the forbidden arts of Blood Magick. Your colleagues might know, you are all spies after all. \
	You're safe as long as the church don't find out. Open use of this power would surely see you executed."
	outfit = /datum/outfit/courtagent/occult
	category_tags = list(CTAG_COURTAGENT)
	allowed_patrons = list(/datum/patron/archdevil/mephistopheles, /datum/patron/archdevil/abraxas, /datum/patron/archdevil/abaddon, /datum/patron/archdevil/leviathan)

	attribute_sheet = /datum/attribute_holder/sheet/job/courtagent/occult
	traits = list(
		TRAIT_BLOOD_STUDENT
	)
	languages = list(/datum/language/sanguine)
	total_positions = 1 // A forced heretic subclass should be limited.

	spells = list(
		/datum/action/cooldown/spell/status/blood_sight,
		/datum/action/cooldown/spell/blood_steal,
		/datum/action/cooldown/spell/diagnose/blood,
		/datum/action/cooldown/spell/blood_healing,
		/datum/action/cooldown/spell/status/blood_choke/whisper,
		/datum/action/cooldown/spell/blood_poison,
	)
	book_type = /obj/item/recipe_book/arcyne
	antag_job = TRUE
	antag_role = /datum/antagonist/blood_mage/occult

/datum/job/advclass/courtagent/occult/on_roundstart(mob/living/carbon/human/spawned, client/player_client)
	. = ..()
	spawned.hud_used?.set_bloody_bloodpool()

/datum/outfit/courtagent/occult
	name = "Occult Librarian (Court Agent)" // Tries to mimic the Mystic Spy appearance.
	head = /obj/item/clothing/head/roguehood/colored/black
	gloves = /obj/item/clothing/gloves/fingerless
	shirt = /obj/item/clothing/shirt/undershirt/colored/black
	armor = /obj/item/clothing/shirt/robe/colored/black
	wrists = /obj/item/clothing/wrists/bracers/leather
	belt = /obj/item/storage/belt/leather/black/courtagent
	pants = /obj/item/clothing/pants/trou/leather
	shoes = /obj/item/clothing/shoes/boots/darkboots
	backr = /obj/item/storage/backpack/satchel/black
	backl = /obj/item/weapon/polearm/woodstaff
	backpack_contents = list(
		/obj/item/storage/belt/pouch/coins/poor = 1,
		/obj/item/reagent_containers/glass/bottle/bloodpot = 1,
		/obj/item/book/magicaltheory = 1,
		/obj/item/recipe_book/arcyne = 1,
		/obj/item/key/archive = 1,
		/obj/item/scrying/flame = 1,
	)
