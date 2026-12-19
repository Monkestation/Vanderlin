/datum/attribute_holder/sheet/job/heretic
	raw_attribute_list = list(
		STAT_STRENGTH = 2,
		STAT_CONSTITUTION = 2,
		STAT_ENDURANCE = 2,
		/datum/attribute/skill/combat/wrestling = 30,
		/datum/attribute/skill/combat/unarmed = 20,
		/datum/attribute/skill/combat/shields = 30,
		/datum/attribute/skill/misc/climbing = 10,
		/datum/attribute/skill/misc/athletics = 30,
		/datum/attribute/skill/educated/reading = 20,
		/datum/attribute/skill/magic/holy = 30,
		/datum/attribute/skill/misc/medicine = 10,
		/datum/attribute/skill/misc/sewing = 20
	)

/datum/job/advclass/wretch/heretic
	title = "Iconoclast"
	tutorial = "You are either a heretic or a fanatic, spurned by the church, cast out from society - frowned upon by the tens for your type of faith."
	allowed_sexes = list(MALE, FEMALE)
	allowed_races = RACES_PLAYER_ALL
	allowed_patrons = ALL_ICONOCLAST_PATRONS
	outfit = /datum/outfit/wretch/heretic
	total_positions = 2
	exp_type = list(EXP_TYPE_COMBAT, EXP_TYPE_CLERIC)
	exp_types_granted = list(EXP_TYPE_COMBAT, EXP_TYPE_CLERIC)

	attribute_sheet = /datum/attribute_holder/sheet/job/heretic

	traits = list(
		TRAIT_STEELHEARTED,
		TRAIT_HEAVYARMOR,
		TRAIT_MEDIUMARMOR,
		TRAIT_FANATICAL,
	)

/datum/job/advclass/wretch/heretic/after_spawn(mob/living/carbon/human/spawned, client/player_client)
	. = ..()

	switch(spawned.patron?.type)
		if(/datum/patron/divine/astrata)
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 40, 40)
			spawned.cmode_music = 'sound/music/cmode/church/CombatAstrata.ogg'
		if(/datum/patron/divine/noc)
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 40, 40)
			ADD_TRAIT(spawned, TRAIT_DUALWIELDER, TRAIT_GENERIC)
			spawned.cmode_music = 'sound/music/cmode/church/CombatNoc.ogg'
		if(/datum/patron/divine/dendor)
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/polearms, 40, 40)
			spawned.cmode_music = 'sound/music/cmode/garrison/CombatForestGarrison.ogg'
		if(/datum/patron/divine/necra)
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 40, 40)
			spawned.cmode_music = 'sound/music/cmode/church/CombatGravekeeper.ogg'
			ADD_TRAIT(spawned, TRAIT_GRAVEROBBER, TRAIT_GENERIC)
		if(/datum/patron/divine/pestra)
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, 40, 40)
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/craft/alchemy, 20, 20)
			ADD_TRAIT(spawned, TRAIT_DUALWIELDER, TRAIT_GENERIC)
			spawned.cmode_music = 'sound/music/cmode/adventurer/CombatMonk.ogg'
		if(/datum/patron/divine/eora)
			ADD_TRAIT(spawned, TRAIT_BEAUTIFUL, TRAIT_GENERIC)
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 40, 40)
			spawned.cmode_music = 'sound/music/cmode/church/CombatEora.ogg'
		if(/datum/patron/divine/ravox)
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 40, 40)
			spawned.cmode_music = 'sound/music/cmode/church/CombatRavox.ogg'
		if(/datum/patron/divine/malum)
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 40, 40)
			spawned.cmode_music = 'sound/music/cmode/adventurer/CombatOutlander2.ogg'
		if(/datum/patron/divine/abyssor)
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/labor/fishing, 10, 10)
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/polearms, 40, 40)
			spawned.cmode_music = 'sound/music/cmode/church/CombatAbyssor.ogg'
		if(/datum/patron/divine/xylix)
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 40, 40)
			spawned.cmode_music = 'sound/music/cmode/church/CombatXylix.ogg'
		if(/datum/patron/inhumen/graggar)
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 40, 40)
			ADD_TRAIT(spawned, TRAIT_STRONGBITE, TRAIT_GENERIC)
			spawned.cmode_music = 'sound/music/cmode/antag/combat_werewolf.ogg'
			ADD_TRAIT(spawned, TRAIT_STRONGBITE, TRAIT_GENERIC)
		if(/datum/patron/inhumen/graggar_zizo)
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/axesmaces, 40, 40)
			spawned.cmode_music = 'sound/music/cmode/antag/combat_werewolf.ogg'
		if(/datum/patron/inhumen/zizo)
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 40, 40)
			spawned.cmode_music = 'sound/music/cmode/antag/combat_cult.ogg'
			spawned.grant_language(/datum/language/undead)
		if(/datum/patron/inhumen/matthios)
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/whipsflails, 40, 40)
			spawned.cmode_music = 'sound/music/cmode/antag/CombatBandit1.ogg'
		if(/datum/patron/inhumen/baotha)
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/craft/alchemy, 20, 20)
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, 25, 25)
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/polearms, 25, 25)
			ADD_TRAIT(spawned, TRAIT_DUALWIELDER, TRAIT_GENERIC)
			spawned.cmode_music = 'sound/music/cmode/antag/CombatBaotha.ogg'
		if(/datum/patron/psydon,  /datum/patron/psydon/extremist)
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 40, 40)
			spawned.cmode_music = 'sound/music/cmode/church/CombatInquisitor.ogg'
			spawned.grant_language(/datum/language/newpsydonic)
		else
			spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/swords, 40, 40)
			spawned.cmode_music = 'sound/music/cmode/church/CombatInquisitor.ogg'

	if(!spawned.has_language(/datum/language/celestial) && (spawned.patron?.type in ALL_TEMPLE_PATRONS))
		spawned.grant_language(/datum/language/celestial)

	var/holder = spawned.patron?.devotion_holder
	if(holder)
		var/datum/devotion/devotion = new holder()
		devotion.make_acolyte()
		devotion.grant_to(spawned)

	if(spawned.dna?.species?.id == SPEC_ID_HUMEN && spawned.gender == MALE)
		spawned.dna.species.soundpack_m = new /datum/voicepack/male/knight()


/datum/job/advclass/wretch/heretic/on_roundstart(mob/living/carbon/human/spawned, client/player_client)
	. = ..()

	if(spawned.patron?.type == /datum/patron/inhumen/baotha)
		var/static/list/weapons = list("Twin Daggers", "Swordstaff")
		var/weapon_choice = browser_input_list(spawned, "CHOOSE YOUR WEAPON.", "PRAISE BAOTHA! MY SOUL FOR BAOTHA!", weapons)
		switch(weapon_choice)
			if("Twin Daggers")
				spawned.equip_to_slot_or_del(new /obj/item/weapon/knife/dagger/steel/inhumen/baotha, ITEM_SLOT_BELT_L, TRUE)
				spawned.equip_to_slot_or_del(new /obj/item/weapon/knife/dagger/steel/inhumen/baotha, ITEM_SLOT_BELT_R, TRUE)
				spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/knives, 40, 40)
			if("Swordstaff")
				spawned.equip_to_slot_or_del(new /obj/item/weapon/polearm/spear/steel/baotha, ITEM_SLOT_BACK_R, TRUE)
				spawned.clamped_adjust_skill_level(/datum/attribute/skill/combat/polearms, 40, 40)

/datum/outfit/wretch/heretic
	name = "Iconoclast (Wretch)"
	head = /obj/item/clothing/head/helmet/heavy/necked
	cloak = /obj/item/clothing/cloak/tabard/crusader/tief
	armor = /obj/item/clothing/armor/brigandine
	shirt = /obj/item/clothing/armor/chainmail
	pants = /obj/item/clothing/pants/chainlegs
	shoes = /obj/item/clothing/shoes/boots/armor/light
	backl = /obj/item/storage/backpack/satchel
	backpack_contents = list(
		/obj/item/weapon/knife/hunting = 1,
		/obj/item/storage/belt/pouch/coins/poor = 1,
		/obj/item/rope/chain = 1,
		/obj/item/reagent_containers/glass/bottle/stronghealthpot/labelled = 1,
	)
	belt = /obj/item/storage/belt/leather/black
	ring = /obj/item/clothing/ring/silver
	gloves = /obj/item/clothing/gloves/chain
	l_hand =  /obj/item/weapon/shield/tower/metal

/datum/outfit/wretch/heretic/pre_equip(mob/living/carbon/human/equipped_human, visuals_only)
	. = ..()

	switch(equipped_human.patron?.type)
		if(/datum/patron/divine/astrata)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/astrata
			head = /obj/item/clothing/head/helmet/heavy/necked/astrata
			cloak = /obj/item/clothing/cloak/stabard/templar/astrata
			backr = /obj/item/weapon/sword/long/exe/astrata
		if(/datum/patron/divine/noc)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/noc
			head = /obj/item/clothing/head/helmet/heavy/necked/noc
			cloak = /obj/item/clothing/cloak/stabard/templar/noc
			beltl = /obj/item/weapon/sword/sabre/noc
		if(/datum/patron/divine/dendor)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/dendor
			head = /obj/item/clothing/head/helmet/heavy/necked/dendorhelm
			cloak = /obj/item/clothing/cloak/stabard/templar/dendor
			backr = /obj/item/weapon/polearm/halberd/bardiche/dendor
		if(/datum/patron/divine/necra)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/necra
			head = /obj/item/clothing/head/helmet/heavy/necked/necra
			cloak = /obj/item/clothing/cloak/stabard/templar/necra
			beltl = /obj/item/weapon/flail/sflail/necraflail
		if(/datum/patron/divine/pestra)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/pestra
			head = /obj/item/clothing/head/helmet/heavy/necked/pestrahelm
			cloak = /obj/item/clothing/cloak/stabard/templar/pestra
			backpack_contents += /obj/item/reagent_containers/glass/bottle/strongpoison
			beltr = /obj/item/weapon/knife/dagger/steel/pestrasickle
			beltl = /obj/item/weapon/knife/dagger/steel/pestrasickle
		if(/datum/patron/divine/eora)
			head = /obj/item/clothing/head/helmet/sallet/eoran
			wrists = /obj/item/clothing/neck/psycross/silver/divine/eora
			cloak = /obj/item/clothing/cloak/stabard/templar/eora
			beltr = /obj/item/weapon/sword/rapier/eora
		if(/datum/patron/divine/ravox)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/ravox
			head = /obj/item/clothing/head/helmet/heavy/necked/ravox
			cloak = /obj/item/clothing/cloak/stabard/templar/ravox
			backr = /obj/item/weapon/sword/long/ravox
		if(/datum/patron/divine/malum)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/malum
			head = /obj/item/clothing/head/helmet/heavy/necked/malumhelm
			cloak = /obj/item/clothing/cloak/stabard/templar/malum
			backr = /obj/item/weapon/hammer/sledgehammer/war/malum
		if(/datum/patron/divine/abyssor)
			head = /obj/item/clothing/head/helmet/heavy/necked/abyssor
			armor = /obj/item/clothing/armor/brigandine/abyssor
			wrists = /obj/item/clothing/neck/psycross/silver/divine/abyssor
			cloak = /obj/item/clothing/cloak/stabard/templar/abyssor
			backr = /obj/item/weapon/polearm/spear/abyssor
		if(/datum/patron/divine/xylix)
			wrists = /obj/item/clothing/neck/psycross/silver/divine/xylix
			head = /obj/item/clothing/head/helmet/heavy/necked/xylix
			cloak = /obj/item/clothing/cloak/stabard/templar/xylix
			beltl = /obj/item/weapon/whip/xylix
		if(/datum/patron/inhumen/graggar, /datum/patron/inhumen/graggar_zizo)
			head = /obj/item/clothing/head/helmet/heavy/inhumen/graggar
			armor = /obj/item/clothing/armor/plate/full/inhumen/graggar
			neck = /obj/item/clothing/neck/gorget
			gloves = /obj/item/clothing/gloves/plate/inhumen/graggar
			pants = /obj/item/clothing/pants/platelegs/inhumen/graggar
			shoes = /obj/item/clothing/shoes/boots/armor/inhumen/graggar
			cloak = /obj/item/clothing/cloak/graggar
			backr = /obj/item/weapon/greataxe/steel/doublehead/graggar
		if(/datum/patron/inhumen/zizo)
			head = /obj/item/clothing/head/helmet/visored/zizo
			armor = /obj/item/clothing/armor/plate/full/inhumen/zizo
			neck = /obj/item/clothing/neck/gorget
			gloves = /obj/item/clothing/gloves/plate/inhumen/zizo
			pants = /obj/item/clothing/pants/platelegs/inhumen/zizo
			shoes = /obj/item/clothing/shoes/boots/armor/inhumen/zizo
			var/zizo_sword = pick(/obj/item/weapon/sword/long/zizo_longsword, /obj/item/weapon/sword/long/greatsword/zizo_kriegsmesser, /obj/item/weapon/sword/long/greatsword/claymore/zizo_greatsword)
			backr = zizo_sword
		if(/datum/patron/inhumen/matthios)
			head = /obj/item/clothing/head/helmet/heavy/inhumen/matthios
			armor = /obj/item/clothing/armor/plate/full/inhumen/matthios
			neck = /obj/item/clothing/neck/gorget
			gloves = /obj/item/clothing/gloves/plate/inhumen/matthios
			pants = /obj/item/clothing/pants/platelegs/inhumen/matthios
			shoes = /obj/item/clothing/shoes/boots/armor/inhumen/matthios
			backr = /obj/item/weapon/flail/peasantwarflail/matthios
		if(/datum/patron/inhumen/baotha)
			head = /obj/item/clothing/head/helmet/heavy/inhumen/baotha
			mask = /obj/item/clothing/face/spectacles/sglasses
			neck = /obj/item/clothing/neck/gorget
			armor = /obj/item/clothing/armor/plate/full/inhumen/baotha
			gloves = /obj/item/clothing/gloves/plate/inhumen/baotha
			pants = /obj/item/clothing/pants/platelegs/inhumen/baotha
			shoes = /obj/item/clothing/shoes/boots/armor/inhumen/baotha
		if(/datum/patron/psydon,  /datum/patron/psydon/extremist)
			wrists = /obj/item/clothing/neck/psycross/gold
			armor = /obj/item/clothing/armor/cuirass/fluted
			cloak = /obj/item/clothing/cloak/psydontabard
			gloves = /obj/item/clothing/gloves/chain/psydon
			shoes = /obj/item/clothing/shoes/psydonboots
			head = /obj/item/clothing/head/helmet/heavy/psydonhelm
			beltr = /obj/item/weapon/sword/long/psydon
			beltl = /obj/item/weapon/scabbard/sword
		else
			head = /obj/item/clothing/head/helmet/heavy/bucket
			wrists = /obj/item/clothing/neck/psycross/silver/divine
			cloak = /obj/item/clothing/cloak/templar/undivided
			beltr = /obj/item/weapon/sword/long/silver/decorated
