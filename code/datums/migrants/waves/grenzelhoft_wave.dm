/datum/migrant_role/grenzelhoft_count
	name = "Grenzelhoft Count"
	greet_text = "A Count hailing from the Grenzelhoft Imperiate, here on an official visit to the Peninsula of Vanderlin alongside his beloved convoy and spouse."
	migrant_job = /datum/job/migrant/grenzelhoft_count

/datum/attribute_holder/sheet/job/migrant/grenzelhoft_count
	raw_attribute_list = list(
		STAT_INTELLIGENCE = 1,
		STAT_ENDURANCE = 2,
		/datum/attribute/skill/misc/swimming = 20,
		/datum/attribute/skill/misc/climbing = 20,
		/datum/attribute/skill/misc/riding = 30,
		/datum/attribute/skill/educated/reading = 40,
		/datum/attribute/skill/misc/music = 10,
		/datum/attribute/skill/craft/cooking = 20,
		/datum/attribute/skill/combat/bows = 10,
		/datum/attribute/skill/combat/crossbows = 20,
		/datum/attribute/skill/combat/wrestling = 10,
		/datum/attribute/skill/combat/unarmed = 20,
		/datum/attribute/skill/combat/swords = 30,
		/datum/attribute/skill/combat/knives = 20,
		/datum/attribute/skill/educated/mathematics = 30,
	)

/datum/job/migrant/grenzelhoft_count
	title = "Grenzelhoft Count"
	tutorial = "A Count hailing from the Grenzelhoft Imperiate, here on an official visit to the Peninsula of Vanderlin alongside his beloved convoy and spouse."
	outfit = /datum/outfit/grenzelhoft_count
	allowed_sexes = list(MALE)
	allowed_races = RACES_PLAYER_GRENZ
	is_recognized = TRUE
	honorary = "Count"
	honorary_f = "Countess"

	attribute_sheet = /datum/attribute_holder/sheet/job/migrant/grenzelhoft_count

	spells = list(
		/datum/action/cooldown/spell/undirected/call_bird/grenzel
	)

	traits = list(TRAIT_HEAVYARMOR, TRAIT_MEDIUMARMOR, TRAIT_NOBLE_BLOOD, TRAIT_NOBLE_POWER)
	languages = list(/datum/language/newpsydonic)
	cmode_music = 'sound/music/cmode/combat_grenzelhoft.ogg'

/datum/job/migrant/grenzelhoft_count/after_spawn(mob/living/carbon/human/spawned, client/player_client)
	. = ..()
	if(!spawned.dna?.species)
		return
	var/datum/species/species = spawned.dna.species
	species.native_language = "Old Psydonic"
	species.accent_language = species.get_accent(species.native_language)

/datum/outfit/grenzelhoft_count
	name = "Grenzelhoft Count (Migrant Wave)"
	shoes = /obj/item/clothing/shoes/rare/grenzelhoft
	gloves = /obj/item/clothing/gloves/angle/grenzel
	wrists = /obj/item/clothing/neck/psycross/gold
	head = /obj/item/clothing/head/helmet/skullcap/grenzelhoft
	armor = /obj/item/clothing/armor/brigandine
	belt = /obj/item/storage/belt/leather/plaquesilver
	beltl = /obj/item/weapon/sword/sabre/dec
	beltr = /obj/item/flashlight/flare/torch/lantern
	backr = /obj/item/storage/backpack/satchel
	ring = /obj/item/clothing/ring/gold
	shirt = /obj/item/clothing/shirt/grenzelhoft
	pants = /obj/item/clothing/pants/grenzelpants
	neck = /obj/item/clothing/neck/gorget
	backpack_contents = list(/obj/item/storage/belt/pouch/coins/veryrich)

/datum/migrant_role/grenzelhoft_countess
	name = "Grenzelhoft Countess"
	greet_text = "A Countess hailing from the Grenzelhoft Imperiate, here on an official visit to Vanderlin alongside her beloved convoy and husband."
	migrant_job = /datum/job/migrant/grenzelhoft_countess

/datum/attribute_holder/sheet/job/migrant/grenzelhoft_countess
	raw_attribute_list = list(
		STAT_INTELLIGENCE = 1,
		STAT_ENDURANCE = 2,
		/datum/attribute/skill/misc/swimming = 20,
		/datum/attribute/skill/misc/climbing = 20,
		/datum/attribute/skill/misc/riding = 30,
		/datum/attribute/skill/educated/reading = 40,
		/datum/attribute/skill/misc/music = 10,
		/datum/attribute/skill/craft/cooking = 20,
		/datum/attribute/skill/combat/bows = 10,
		/datum/attribute/skill/combat/crossbows = 20,
		/datum/attribute/skill/combat/wrestling = 10,
		/datum/attribute/skill/combat/unarmed = 20,
		/datum/attribute/skill/combat/swords = 30,
		/datum/attribute/skill/combat/knives = 20,
	)

/datum/job/migrant/grenzelhoft_countess
	title = "Grenzelhoft Countess"
	tutorial = "A Countess hailing from the Grenzelhoft Imperiate, here on an official visit to Vanderlin alongside her beloved convoy and husband."
	outfit = /datum/outfit/grenzelhoft_countess
	allowed_sexes = list(FEMALE)
	allowed_races = RACES_PLAYER_GRENZ
	is_recognized = TRUE
	honorary = "Count"
	honorary_f = "Countess"


	attribute_sheet = /datum/attribute_holder/sheet/job/migrant/grenzelhoft_countess

	spells = list(
		/datum/action/cooldown/spell/undirected/call_bird/grenzel
	)

	traits = list(TRAIT_MEDIUMARMOR, TRAIT_NOBLE_BLOOD, TRAIT_NOBLE_POWER)
	languages = list(/datum/language/newpsydonic)
	cmode_music = 'sound/music/cmode/nobility/combat_noble.ogg'

/datum/job/migrant/grenzelhoft_countess/after_spawn(mob/living/carbon/human/spawned, client/player_client)
	. = ..()
	if(!spawned.dna?.species)
		return
	var/datum/species/species = spawned.dna.species
	species.native_language = "Old Psydonic"
	species.accent_language = species.get_accent(species.native_language)

/datum/outfit/grenzelhoft_countess
	name = "Grenzelhoft Countess (Migrant Wave)"
	shoes = /obj/item/clothing/shoes/rare/grenzelhoft
	gloves = /obj/item/clothing/gloves/angle/grenzel
	wrists = /obj/item/clothing/neck/psycross/gold
	head = /obj/item/clothing/head/helmet/skullcap/grenzelhoft
	armor = /obj/item/clothing/armor/gambeson/heavy/dress/alt
	belt = /obj/item/storage/belt/leather/plaquesilver
	beltl = /obj/item/weapon/sword/rapier/dec
	beltr = /obj/item/flashlight/flare/torch/lantern
	backr = /obj/item/storage/backpack/satchel
	ring = /obj/item/clothing/ring/gold
	shirt = /obj/item/clothing/shirt/grenzelhoft
	pants = /obj/item/clothing/pants/grenzelpants
	neck = /obj/item/clothing/neck/gorget
	backpack_contents = list(/obj/item/storage/belt/pouch/coins/veryrich)

/datum/migrant_role/grenzelhoft_knight
	name = "Grenzelhoft Knight"
	greet_text = "Your liege, the count and the countess have both took the duty given by the council to voyage to Vanderlin, ensure their survival and obey their orders."
	migrant_job = /datum/job/migrant/grenzelhoft_knight

/datum/attribute_holder/sheet/job/migrant/grenzelhoft_knight
	raw_attribute_list = list(
		STAT_STRENGTH = 2,
		STAT_ENDURANCE = 2,
		STAT_CONSTITUTION = 2,
		STAT_SPEED = -1,
		/datum/attribute/skill/combat/wrestling = 30,
		/datum/attribute/skill/combat/unarmed = 30,
		/datum/attribute/skill/combat/swords = 40,
		/datum/attribute/skill/misc/climbing = 10,
		/datum/attribute/skill/misc/athletics = 30,
		/datum/attribute/skill/educated/reading = 20,
	)

/datum/job/migrant/grenzelhoft_knight
	title = "Grenzelhoft Knight"
	tutorial = "Your liege, the count and the countess have both took the duty given by the council to voyage to Vanderlin, ensure their survival and obey their orders."
	outfit = /datum/outfit/grenzelhoft_knight
	allowed_races = RACES_PLAYER_GRENZ
	is_recognized = TRUE
	exp_types_granted  = list(EXP_TYPE_COMBAT)

	honorary = "Ritter"
	honorary_f = "Ritterin"

	attribute_sheet = /datum/attribute_holder/sheet/job/migrant/grenzelhoft_knight

	traits = list(TRAIT_HEAVYARMOR)
	languages = list(/datum/language/newpsydonic)
	cmode_music = 'sound/music/cmode/combat_grenzelhoft.ogg'

/datum/job/migrant/grenzelhoft_knight/after_spawn(mob/living/carbon/human/spawned, client/player_client)
	. = ..()
	if(!spawned.dna?.species)
		return
	var/datum/species/species = spawned.dna.species
	species.native_language = "Old Psydonic"
	species.accent_language = species.get_accent(species.native_language)

/datum/outfit/grenzelhoft_knight
	name = "Grenzelhoft Knight (Migrant Wave)"
	pants = /obj/item/clothing/pants/tights/colored/black
	backr = /obj/item/weapon/sword/long/greatsword/flamberge
	beltl = /obj/item/storage/belt/pouch/coins/mid
	shoes = /obj/item/clothing/shoes/boots/rare/grenzelplate
	gloves = /obj/item/clothing/gloves/rare/grenzelplate
	belt = /obj/item/storage/belt/leather
	shirt = /obj/item/clothing/armor/gambeson
	armor = /obj/item/clothing/armor/rare/grenzelplate
	backl = /obj/item/storage/backpack/satchel
	head = /obj/item/clothing/head/rare/grenzelplate
	wrists = /obj/item/clothing/wrists/bracers
	neck = /obj/item/clothing/neck/chaincoif

/datum/migrant_role/grenzelhoft_man_at_arms
	name = "Grenzelhoft Man-at-Arms"
	greet_text = "You and your fellows are men at arms from Grenzelhoft, following your count with pride. Obey the count and make sure the nobles you arrived with survive."
	migrant_job = /datum/job/migrant/grenzelhoft_man_at_arms

/datum/attribute_holder/sheet/job/migrant/grenzelhoft_man_at_arms
	attribute_variance = list(
		/datum/attribute/skill/combat/whipsflails = list(10, 20),
		/datum/attribute/skill/combat/axesmaces = list(20, 30),
		/datum/attribute/skill/combat/shields = list(0, 10),
	)
	raw_attribute_list = list(
		STAT_STRENGTH = 2,
		STAT_ENDURANCE = 1,
		STAT_CONSTITUTION = 2,
		/datum/attribute/skill/misc/swimming = 20,
		/datum/attribute/skill/misc/climbing = 30,
		/datum/attribute/skill/misc/sneaking = 30,
		/datum/attribute/skill/combat/wrestling = 20,
		/datum/attribute/skill/misc/athletics = 30,
		/datum/attribute/skill/combat/unarmed = 20,
		/datum/attribute/skill/combat/swords = 30,
		/datum/attribute/skill/educated/reading = 10,
		/datum/attribute/skill/craft/cooking = 10,
	)

/datum/job/migrant/grenzelhoft_man_at_arms
	title = "Grenzelhoft Man-at-Arms"
	tutorial = "You and your fellows are men at arms from Grenzelhoft, following your count with pride. Obey the count and make sure the nobles you arrived with survive."
	outfit = /datum/outfit/grenzelhoft_man_at_arms
	allowed_races = RACES_PLAYER_GRENZ
	exp_types_granted  = list(EXP_TYPE_COMBAT)

	attribute_sheet = /datum/attribute_holder/sheet/job/migrant/grenzelhoft_man_at_arms

	traits = list(TRAIT_MEDIUMARMOR)
	languages = list(/datum/language/newpsydonic)
	cmode_music = 'sound/music/cmode/combat_grenzelhoft.ogg'

/datum/job/migrant/grenzelhoft_man_at_arms/after_spawn(mob/living/carbon/human/spawned, client/player_client)
	. = ..()

	if(!spawned.dna?.species)
		return
	var/datum/species/species = spawned.dna.species
	species.native_language = "Old Psydonic"
	species.accent_language = species.get_accent(species.native_language)

/datum/outfit/grenzelhoft_man_at_arms
	name = "Grenzelhoft Man-at-Arms (Migrant Wave)"
	beltr = /obj/item/storage/belt/pouch/coins/poor
	neck = /obj/item/clothing/neck/chaincoif
	pants = /obj/item/clothing/pants/grenzelpants
	shoes = /obj/item/clothing/shoes/rare/grenzelhoft
	gloves = /obj/item/clothing/gloves/angle/grenzel
	belt = /obj/item/storage/belt/leather
	beltl = /obj/item/weapon/mace/cudgel
	shirt = /obj/item/clothing/shirt/grenzelhoft
	head = /obj/item/clothing/head/helmet/skullcap/grenzelhoft
	armor = /obj/item/clothing/armor/cuirass/grenzelhoft
	backl = /obj/item/storage/backpack/satchel
	backr = /obj/item/weapon/sword/long/greatsword/zwei

/datum/outfit/grenzelhoft_man_at_arms/pre_equip(mob/living/carbon/human/equipped_human, visuals_only)
	. = ..()

	if(equipped_human.gender == FEMALE)
		equipped_human.underwear_color = CLOTHING_SOOT_BLACK
		equipped_human.set_underwear("Femleotard")

/datum/migrant_wave/grenzelhoft_visit
	name = "The Grenzelhoft visit"
	max_spawns = 1
	shared_wave_type = list(/datum/migrant_wave/grenzelhoft_visit,/datum/migrant_wave/zalad_wave,/datum/migrant_wave/rockhill_wave,/datum/migrant_wave/heartfelt)
	weight = 25
	downgrade_wave = /datum/migrant_wave/grenzelhoft_visit_down
	roles = list(
		/datum/migrant_role/grenzelhoft_count = 1,
		/datum/migrant_role/grenzelhoft_countess = 1,
		/datum/migrant_role/grenzelhoft_knight = 1,
		/datum/migrant_role/grenzelhoft_man_at_arms = 2)
	greet_text = "The council of the Grenzelhoft Imperiate has sent a diplomatic envoy to engage into diplomacy within the Kingdom of Vanderlin."

/datum/migrant_wave/grenzelhoft_visit_down
	name = "The Grenzelhoft visit"
	max_spawns = 1
	shared_wave_type = list(/datum/migrant_wave/grenzelhoft_visit,/datum/migrant_wave/zalad_wave,/datum/migrant_wave/rockhill_wave,/datum/migrant_wave/heartfelt)
	can_roll = FALSE
	roles = list(
		/datum/migrant_role/grenzelhoft_count = 1,
		/datum/migrant_role/grenzelhoft_countess = 1,
		/datum/migrant_role/grenzelhoft_knight = 1)
	greet_text = "The council of the Grenzelhoft Imperiate has sent a diplomatic envoy to engage into diplomacy within the Kingdom of Vanderlin."
