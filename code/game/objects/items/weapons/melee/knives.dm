/* KNIVES - Low damage, bad parry, ok AP
==========================================================*/

/obj/item/weapon/knife
	name = "knife"
	icon = 'icons/roguetown/weapons/32/knives.dmi'
	icon_state = "combatknife"
	force = DAMAGE_KNIFE
	throwforce = DAMAGE_KNIFE
	wdefense = MEDIOCRE_PARRY
	wbalance = HARD_TO_DODGE
	wlength = WLENGTH_SHORT
	possible_item_intents = list(DAGGER_CUT, DAGGER_THRUST, DAGGER_CHOP)
	max_blade_int = 150
	max_integrity = INTEGRITY_KNIFE * INTEGRITY_MOD_IRON

	slot_flags = ITEM_SLOT_HIP|ITEM_SLOT_MOUTH
	gripsprite = FALSE
	thrown_bclass = BCLASS_CUT
	w_class = WEIGHT_CLASS_SMALL
	parrysound = list('sound/combat/parry/bladed/bladedsmall (1).ogg','sound/combat/parry/bladed/bladedsmall (2).ogg','sound/combat/parry/bladed/bladedsmall (3).ogg')
	swingsound = list('sound/combat/wooshes/bladed/wooshmed (1).ogg','sound/combat/wooshes/bladed/wooshmed (2).ogg','sound/combat/wooshes/bladed/wooshmed (3).ogg')
	associated_skill = /datum/attribute/skill/combat/knives
	pickup_sound = 'sound/foley/equip/swordsmall2.ogg'
	equip_sound = 'sound/foley/dropsound/holster_sword.ogg'
	drop_sound = 'sound/foley/dropsound/blade_drop.ogg'
	melting_material = /datum/material/iron
	melt_amount = 50
	sharpness = IS_SHARP
	sellprice = 30

	grid_height = 64
	grid_width = 32
	item_weight = 200 GRAMS
	tool_behaviour = TOOL_KNIFE
	pickpocket_difficulty = SKILL_RANK_APPRENTICE

/obj/item/weapon/knife/Initialize()
	. = ..()
	AddElement(/datum/element/tipped_item, _max_reagents = 10, _dip_amount = 5, _inject_amount = 0.5)

/obj/item/weapon/knife/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.4,"sx" = -8,"sy" = 0,"nx" = 9,"ny" = 0,"wx" = -4,"wy" = 0,"ex" = 2,"ey" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

/obj/item/weapon/knife/interact_with_atom(atom/interacting_with, mob/living/user, list/modifiers)
	if(isitem(interacting_with))
		var/obj/item/sharpening = interacting_with
		if(!sharpening.max_blade_int)
			return NONE
		playsound(src, pick('sound/items/sharpen_long1.ogg','sound/items/sharpen_long2.ogg'), 100)
		user.visible_message("<span class='notice'>[user] sharpens [sharpening]!</span>")
		sharpening.degrade_bintegrity(0.25)
		sharpening.add_bintegrity(sharpening.max_blade_int * 0.1, user)
		if(prob(35))
			var/datum/effect_system/spark_spread/S = new()
			var/turf/front = get_step(user,user.dir)
			S.set_up(1, 1, front)
			S.start()

		user.changeNext_move(CLICK_CD_FAST)

		return ITEM_INTERACT_SUCCESS

//................ Hunting Knife ............... //
/obj/item/weapon/knife/hunting
	name = "hunting knife"
	desc = "Loyal companion to hunters and poachers. From humble bone to truest steel, disembowel your prey with glee."
	icon_state = "huntingknife"
	force = DAMAGE_DAGGER
	melting_material = /datum/material/iron
	max_integrity = INTEGRITY_KNIFE * INTEGRITY_MOD_IRON
	melt_amount = 75
	sellprice = 6
	item_weight = 150 GRAMS

/obj/item/weapon/knife/dagger/navaja
	name = "navaja"
	desc = "A folding knife used by the Mercator's guild. It possesses a long hilt, allowing for a sizable blade with good reach."
	icon_state = "navaja_c"
	item_state = "elfdag"
	force = DAMAGE_KNIFE / 2
	possible_item_intents = list(DAGGER_THRUST,DAGGER_CUT)
	var/extended = 0
	wdefense = TERRIBLE_PARRY
	sellprice = 30 //shiny :o
	item_weight = 100 GRAMS

/obj/item/weapon/knife/dagger/navaja/attack_self(mob/user)
	extended = !extended
	playsound(src, 'sound/blank.ogg', 50, TRUE)
	if(extended)
		force = DAMAGE_KNIFE * 2
		wdefense = MEDIOCRE_PARRY
		w_class = WEIGHT_CLASS_NORMAL
		throwforce = 23
		icon_state = "navaja_o"
		attack_verb = list("slashed", "stabbed", "sliced", "torn", "ripped", "diced", "cut")
		sharpness = IS_SHARP
		playsound (user, 'sound/items/knife_open.ogg', 100, TRUE)
	else
		force = DAMAGE_KNIFE / 2
		w_class = WEIGHT_CLASS_SMALL
		throwforce = DAMAGE_KNIFE / 2
		icon_state = "navaja_c"
		attack_verb = list("stubbed", "poked")
		sharpness = IS_BLUNT
		wdefense = TERRIBLE_PARRY

/obj/item/weapon/knife/scissors
	name = "iron scissors"
	desc = "Scissors made of iron that may be used to salvage usable materials from clothing."
	icon = 'icons/roguetown/weapons/tools.dmi'
	icon_state = "iscissors"
	possible_item_intents = list(DAGGER_THRUST, DAGGER_CUT, SCISSOR_SNIP)
	max_integrity = INTEGRITY_KNIFE * INTEGRITY_MOD_IRON
	melt_amount = 75
	item_weight = 250 GRAMS

/datum/intent/snip // The salvaging intent! Used only for the scissors for now!
	name = "snip"
	icon_state = "insnip"
	chargetime = 0
	noaa = TRUE
	candodge = FALSE
	canparry = FALSE
	misscost = 0
	no_attack = TRUE
	releasedrain = 0
	blade_class = BCLASS_BLUNT

/obj/item/weapon/knife/scissors/interact_with_atom(atom/interacting_with, mob/living/user, list/modifiers)
	if(user.cmode)
		return NONE

	if(!isitem(interacting_with))
		return NONE

	if(!isturf(interacting_with.loc))
		return NONE

	if(!istype(user.used_intent, /datum/intent/snip))
		return NONE

	var/obj/item/item = interacting_with

	if(!item.sewrepair || !item.salvage_result) // We can only salvage objects which can be sewn!
		return NONE

	var/skill_level = GET_MOB_SKILL_VALUE_OLD(user, /datum/attribute/skill/misc/sewing)

	var/salvage_time = (7 SECONDS - (skill_level * 10))
	if(!do_after(user, salvage_time, item))
		return ITEM_INTERACT_BLOCKING

	if(item.fiber_salvage) //We're getting fiber as base if fiber is present on the item
		new /obj/item/natural/fibers(get_turf(item))

	if(istype(item, /obj/item/storage))
		var/obj/item/storage/bag = item
		bag.emptyStorage()

	var/probability = max(0, 50 - (skill_level * 10))
	if(prob(probability))
		to_chat(user, span_warning("I ruined some of the materials due to my lack of skill..."))
		playsound(item, 'sound/foley/cloth_rip.ogg', 50, TRUE)
		qdel(item)
		user.mind.add_sleep_experience(item.sewrepair, GET_MOB_ATTRIBUTE_VALUE(user, STAT_INTELLIGENCE)) //Getting exp for failing
		return ITEM_INTERACT_SUCCESS

	item.salvage_amount -= item.torn_sleeve_number
	for(var/i in 1 to item.salvage_amount)
		var/obj/item/Sr = new item.salvage_result(get_turf(item))
		Sr.color = item.color

	user.visible_message(span_notice("[user] salvages [item] into usable materials."))
	playsound(item, 'sound/items/flint.ogg', 100, TRUE) //In my mind this sound was more fitting for a scissor
	qdel(item)
	user.mind.add_sleep_experience(item.sewrepair, GET_MOB_ATTRIBUTE_VALUE(user, STAT_INTELLIGENCE))

	return ITEM_INTERACT_SUCCESS

/obj/item/weapon/knife/scissors/steel
	name = "steel scissors"
	desc = "Scissors made of solid steel that may be used to salvage usable materials from clothing. More durable and a tad more deadly than their iron counterpart."
	icon_state = "sscissors"
	force = DAMAGE_DAGGER
	max_integrity = INTEGRITY_KNIFE * INTEGRITY_MOD_STEEL
	melting_material = /datum/material/steel
	item_weight = 280 GRAMS

//................ Cleaver ............... //
/obj/item/weapon/knife/cleaver
	name = "cleaver"
	desc = "A chef's tool turned armament. Cleave off cumbersome flesh with rudimentary ease."
	icon_state = "cleav"
	possible_item_intents = list(DAGGER_CUT, CLEAVER_CHOP)
	force = DAMAGE_KNIFE + 1
	throwforce = DAMAGE_KNIFE + 6
	parrysound = list('sound/combat/parry/bladed/bladedmedium (1).ogg','sound/combat/parry/bladed/bladedmedium (2).ogg','sound/combat/parry/bladed/bladedmedium (3).ogg')
	swingsound = list('sound/combat/wooshes/bladed/wooshmed (1).ogg','sound/combat/wooshes/bladed/wooshmed (2).ogg','sound/combat/wooshes/bladed/wooshmed (3).ogg')
	slot_flags = ITEM_SLOT_HIP
	thrown_bclass = BCLASS_CHOP
	w_class = WEIGHT_CLASS_NORMAL
	melt_amount = 75
	wbalance = DODGE_CHANCE_NORMAL // Except this one, too huge and used to chop
	item_weight = 350 GRAMS

//................ Hack-Knife ............... //
/obj/item/weapon/knife/cleaver/combat
	name = "hack-knife"
	desc = "A short blade that even the weakest of hands can aspire to do harm with."
	icon_state = "combatknife"
	force = DAMAGE_KNIFE + 3
	throwforce = DAMAGE_KNIFE + 5
	possible_item_intents = list(DAGGER_CUT, CLEAVER_CHOP) // Its a steel cleaver, plus it lets you use it with a meathook as both cleaver to chop the animal and a knife to skin it
	melting_material = /datum/material/steel
	wbalance = HARD_TO_DODGE
	sellprice = 15
	item_weight = 250 GRAMS
	max_integrity = INTEGRITY_DAGGER * INTEGRITY_MOD_STEEL

//................ Bronze Dagger ............... //s
/obj/item/weapon/knife/dagger/bronze
	name = "bronze dagger"
	desc = "A dagger made out of bronze."
	icon_state = "dagger_bronze"
	melting_material = /datum/material/bronze
	sellprice = 10
	item_weight = 180 GRAMS
	max_integrity = INTEGRITY_DAGGER * INTEGRITY_MOD_BRONZE

//................ Iron Dagger ............... //
/obj/item/weapon/knife/dagger
	name = "iron dagger"
	desc = "Thin, sharp, pointed death."
	icon_state = "idagger"
	force = DAMAGE_DAGGER
	possible_item_intents = list(DAGGER_CUT, DAGGER_THRUST)
	sellprice = 12

	weapon_special = /datum/special_intent/triple_stab
	item_weight = 200 GRAMS
	max_integrity = INTEGRITY_DAGGER * INTEGRITY_MOD_IRON

/obj/item/weapon/knife/dagger/jile
	name = "iron jile"
	desc = "A curved iron dagger from the fallen east."
	icon = 'icons/roguetown/weapons/32/lakkari.dmi'
	icon_state = "jile_iron"
	item_weight = 200 GRAMS

/obj/item/weapon/knife/hunting/kukri/iron
	name = "iron kukri"
	icon_state = "kukri_iron"
	desc = "A hefty knife that originated in the south-eastern reaches of Faience. Its design makes it great for chopping through vegetation and other obstacles."
	melting_material = /datum/material/iron
	item_weight = 250 GRAMS
	max_integrity = INTEGRITY_DAGGER * INTEGRITY_MOD_IRON

/obj/item/weapon/knife/dagger/njora
	name = "iron seme"
	desc = "A broad iron dagger from the fallen east. Popular amongst the elves."
	icon = 'icons/roguetown/weapons/32/lakkari.dmi'
	icon_state = "njora_iron"
	possible_item_intents = list(DAGGER_CUT, DAGGER_CHOP, DAGGER_THRUST)
	sellprice = 12
	item_weight = 220 GRAMS

//................ Steel Dagger ............... //
/obj/item/weapon/knife/dagger/steel
	name = "steel dagger"
	desc = "A dagger made of refined steel."
	icon_state = "sdagger"
	wdefense = AVERAGE_PARRY
	wbalance = VERY_HARD_TO_DODGE
	max_blade_int = 200
	max_integrity = INTEGRITY_DAGGER * INTEGRITY_MOD_STEEL
	melting_material = /datum/material/steel
	item_weight = 220 GRAMS

/obj/item/weapon/knife/dagger/steel/jile
	name = "steel jile"
	desc = "A curved steel dagger from the fallen east."
	icon = 'icons/roguetown/weapons/32/lakkari.dmi'
	icon_state = "jile_steel"
	sellprice = 20
	item_weight = 220 GRAMS

/obj/item/weapon/knife/dagger/steel/njora
	name = "steel seme"
	desc = "A broad steel dagger from the fallen east. Popular amongst elves."
	icon = 'icons/roguetown/weapons/32/lakkari.dmi'
	icon_state = "njora_steel"
	wbalance = HARD_TO_DODGE
	possible_item_intents = list(DAGGER_CUT, DAGGER_CHOP, DAGGER_THRUST)
	sellprice = 20
	item_weight = 240 GRAMS

/obj/item/weapon/knife/dagger/steel/special
	icon_state = "sdaggeralt"
	desc = "A dagger of refined steel, and even more refined appearance."

/obj/item/weapon/knife/dagger/steel/tanto
	name = "steel tanto"
	desc = "A dagger made of refined steel in a design from the far east."
	icon_state = "eastdagger"

/obj/item/weapon/knife/dagger/steel/royal
	name = "decorated dagger"
	icon_state = "gsdagger"
	desc = "A dagger of refined steel with lavish gold decoration. Even in the hands of most nobles, it is considered overly decadent."
	item_weight = 230 GRAMS

/obj/item/weapon/knife/dagger/steel/royal/misericorde
	name = "decorated misericorde"
	desc = "A wickedly lethal spike of refined steel with lavish gold decoration. Even in the hands of most nobles, it is considered overly decadent. The curved handle is said to naturally improve one's aim, while locked in a \
	life-or-death struggle with plate-armored opponents."
	icon_state = "dec_misericorde"
	possible_item_intents = list(STILETTO_THRUST, STILETTO_CUT)

/obj/item/weapon/knife/dagger/steel/stiletto
	name = "stiletto"
	desc = "A needle-thin dagger made of refined steel, the favored weapon of assassins and angry nobles."
	icon_state = "stiletto"
	possible_item_intents = list(STILETTO_THRUST, STILETTO_CUT)
	melt_amount = 45
	item_weight = 150 GRAMS

/obj/item/weapon/knife/hunting/kukri
	name = "steel kukri"
	icon_state = "kukri_steel"
	desc = "A hefty knife that originated in the south-eastern reaches of Faience. Its design makes it great for chopping through vegetation and other obstacles."
	melting_material = /datum/material/steel
	possible_item_intents = list(DAGGER_CUT, DAGGER_CHOP, DAGGER_THRUST)
	force = DAMAGE_DAGGER + 1
	wdefense = AVERAGE_PARRY
	max_integrity = INTEGRITY_DAGGER * INTEGRITY_MOD_STEEL
	item_weight = 270 GRAMS

/obj/item/weapon/knife/dagger/steel/pestrasickle
	name = "plaguebringer sickle"
	desc = "A wicked edge brings feculent delights."
	icon = 'icons/roguetown/weapons/32/patron.dmi'
	icon_state = "pestrasickle"
	wdefense = GOOD_PARRY //They use a dagger, but it should be fine for them to also parry with it.
	item_weight = 200 GRAMS
	examine_highlight_type = /datum/examine_highlight/divine_weapon/pestra

/obj/item/weapon/knife/dagger/steel/hand
	name = "\proper fervor"
	desc = "A well-forged length of steel. Strike with Fervor into the heart of those who don't even know where you lurk."
	icon_state = "sdaggerhand"
	sellprice = 200
	item_weight = 220 GRAMS
	max_integrity = INTEGRITY_DAGGER * INTEGRITY_MOD_STEEL * INTEGRITY_SPECIAL_BONUS
	pickpocket_difficulty = SKILL_RANK_EXPERT

/obj/item/weapon/knife/dagger/steel/hand/parry
	name = "\proper apathy"
	desc = "A well-forged length of steel made to be able to parry. Defend with Apathy for any strike that approaches you, for you know they will not make contact."
	wdefense = GOOD_PARRY
	icon_state = "spdaggerhand"
	item_weight = 220 GRAMS

//................ Fanged dagger ............... //
/obj/item/weapon/knife/dagger/steel/dirk
	name = "fanged dagger"
	desc = "A dagger modeled after the fang of an anthrax spider."
	icon = 'icons/roguetown/weapons/32/elven.dmi'
	icon_state = "spiderdagger"
	item_weight = 200 GRAMS

//................ Inhumen daggers ............... //
/obj/item/weapon/knife/dagger/steel/inhumen
	wdefense = GOOD_PARRY //They use a dagger, but it should be fine for them to also parry with it.
	item_weight = 200 GRAMS
	max_integrity = INTEGRITY_DAGGER * INTEGRITY_MOD_STEEL * INTEGRITY_SPECIAL_BONUS
	pickpocket_difficulty = SKILL_RANK_EXPERT
	sellprice = 0 // Super evil dagger, nobody wants this

/obj/item/weapon/knife/dagger/steel/inhumen/baotha
	name = "laced dagger"
	desc = "Whispers of bliss seep deeper than the blade."
	icon_state = "baothadagger"
	examine_highlight_type = /datum/examine_highlight/heresy_alarming/baotha

/obj/item/weapon/knife/dagger/steel/inhumen/baotha/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/baothagift)

/obj/item/weapon/knife/dagger/steel/inhumen/graggar
	name = "vicious dagger"
	desc = "A chipped and serrated blade designed with only one purpose - Blood."
	icon_state = "graggardagger"
	examine_highlight_type = /datum/examine_highlight/heresy_alarming/graggar

/obj/item/weapon/knife/dagger/steel/inhumen/matthios
	name = "gilded knife"
	desc = "Wealth with function."
	icon_state = "matthiosknife"
	examine_highlight_type = /datum/examine_highlight/heresy_alarming/matthios

/obj/item/weapon/knife/dagger/steel/inhumen/zizo
	name = "avantyne dagger"
	desc = "A vile dagger made of avantyne."
	icon_state = "zizodagger"
	melting_material = /datum/material/avantyne
	max_integrity = INTEGRITY_DAGGER * INTEGRITY_MOD_AVANTYNE
	examine_highlight_type = /datum/examine_highlight/heresy_alarming/avantyne

//................ Silver Dagger ............... //
/obj/item/weapon/knife/dagger/silver
	name = "silver dagger"
	desc = "A dagger made of fine silver, the bane of the undead."
	icon_state = "sildagger"
	max_blade_int = 160
	max_integrity = INTEGRITY_DAGGER * INTEGRITY_MOD_SILVER
	melting_material = /datum/material/silver
	sellprice = 45
	last_used = 0
	item_weight = 210 GRAMS

/obj/item/weapon/knife/dagger/silver/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/silver)

/obj/item/weapon/knife/dagger/truesilver
	name = "truesilver dagger"
	desc = "A dagger made of truesilver, the thin death of nite creachers."
	icon_state = "lunar_dagger"
	max_blade_int = 160
	sellprice = 80
	melting_material = /datum/material/truesilver
	max_integrity = INTEGRITY_DAGGER * INTEGRITY_MOD_TRUESILVER
	item_weight = 210 GRAMS

/obj/item/weapon/knife/dagger/truesilver/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/truesilver)

/obj/item/weapon/knife/dagger/truesilver/misericorde
	name = "truesilver misericorde"
	desc = "An armor-piercing dagger of truesilver. Even the most well protected nite creacher will fear its sting."
	icon_state = "lunar_misericorde"
	possible_item_intents = list(STILETTO_THRUST, STILETTO_CUT)

//................ Blacksteel Dagger ............... //
/obj/item/weapon/knife/dagger/blacksteel
	name = "blacksteel dagger"
	desc = "A magnificent dagger of blacksteel. The epitome of elegance, without the woes that such weapons traditionally inherit."
	icon_state = "bs_dagger"
	force = DAMAGE_DAGGER + 2
	wdefense = GOOD_PARRY
	wbalance = VERY_HARD_TO_DODGE
	max_blade_int = 240
	max_integrity = INTEGRITY_DAGGER * INTEGRITY_MOD_BLACKSTEEL
	melting_material = /datum/material/blacksteel
	melt_amount = 50
	item_weight = 180 GRAMS

/obj/item/weapon/knife/dagger/blacksteel/misericorde
	name = "blacksteel misericorde"
	desc = "A magnificent armor-piercing dagger of blacksteel. The curved handle is said to naturally improve one's aim, while locked in a \
	life-or-death struggle with plate-armored opponents."
	icon_state = "bs_misericorde"
	force = DAMAGE_DAGGER + 3
	possible_item_intents = list(STILETTO_THRUST, STILETTO_CUT)

//................ Bloodsteel Dagger ............... //
/obj/item/weapon/knife/dagger/bloodsteel
	name = "bloodsteel dagger"
	desc = "A dagger made of refined bloodsteel."
	icon_state = "corruptdagger"
	wdefense = AVERAGE_PARRY
	wbalance = VERY_HARD_TO_DODGE
	max_blade_int = 200
	max_integrity = INTEGRITY_DAGGER * INTEGRITY_MOD_BLOODSTEEL
	melting_material = /datum/material/bloodsteel
	item_weight = 200 GRAMS
	sellprice = 0

/obj/item/weapon/knife/dagger/bloodsteel/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/bloodcurse)

/obj/item/weapon/knife/dagger/bloodsteel/relic
	name = "orphan's dream"
	desc = "A blade of darkened bloodsteel, the hopes and dreams of a forgotten soul..."
	max_integrity = INTEGRITY_DAGGER * INTEGRITY_MOD_BLOODSTEEL * INTEGRITY_SPECIAL_BONUS
	examine_highlight_type = /datum/examine_highlight/heresy_alarming/bloodmagic/relic

//................ Psydonian Dagger ............... //
/obj/item/weapon/knife/dagger/silver/psydon
	name = "psydonian dagger"
	desc = "A silver dagger favored by close-range fighters of the Inquisition."
	icon = 'icons/roguetown/weapons/32/psydonite.dmi'
	icon_state = "psydagger"
	sellprice = 60
	item_weight = 210 GRAMS

//................ Profane Dagger ............... //
/obj/item/weapon/knife/dagger/steel/inhumen/profane
	name = "profane dagger"
	desc = "A profane dagger made of cursed steel. Whispers emanate from the embedded gems."
	possible_item_intents = list(DAGGER_CUT, DAGGER_THRUST, FACE_STEAL)
	max_blade_int = 300
	icon_state = "graggarpdagger"
	melting_material = null
	melt_amount = 0
	embedding = list("embed_chance" = 0) // Embedding the cursed dagger has the potential to cause duping issues. Keep it like this unless you want to do a lot of bug hunting.
	resistance_flags = INDESTRUCTIBLE
	stealthy_audio = TRUE
	item_weight = 200 GRAMS
	max_integrity = INTEGRITY_DAGGER * INTEGRITY_MOD_STEEL * INTEGRITY_SPECIAL_BONUS
	pickpocket_difficulty = SKILL_RANK_MASTER
	examine_highlight_type = /datum/examine_highlight/heresy_alarming/graggar

/obj/item/weapon/knife/dagger/steel/inhumen/profane/examine(mob/user)
	. = ..()
	if(HAS_TRAIT(user, TRAIT_ASSASSIN))
		. += "profane dagger whispers, \"[span_danger("Here we are!")]\""

/obj/item/weapon/knife/dagger/steel/inhumen/profane/get_examine_icon(mob/user)
	if(isobserver(user) || HAS_TRAIT(user, TRAIT_ASSASSIN) || get_dist(user, src) < 1)
		return ..()
	return ma2html(mutable_appearance(icon, "sdagger"), user)

/// TRUE if the dagger is out in the open (on a turf, or in someone's hand), allowing the souls trapped within to be heard.
/// FALSE if it is hidden: inside any container (storage item, chest, wardrobe, etc.) or worn in a non-hand slot (belt, cloak, etc).
/obj/item/weapon/knife/dagger/steel/inhumen/profane/proc/is_exposed()
	var/atom/container = loc
	if(!container || isturf(container))
		return TRUE
	if(ismob(container))
		var/mob/holder = container
		return (src in holder.held_items)
	return FALSE

/// The mob carrying this dagger, however deeply it is nested in containers. Null if it is not carried.
/obj/item/weapon/knife/dagger/steel/inhumen/profane/proc/get_carrier()
	var/atom/current = loc
	while(current && !isturf(current))
		if(ismob(current))
			return current
		current = current.loc
	return null

/obj/item/weapon/knife/dagger/steel/inhumen/profane/pickup(mob/living/M)
	. = ..()
	if(ishuman(M))
		var/mob/living/carbon/human/H = M
		if (!HAS_TRAIT(H, TRAIT_ASSASSIN)) // Non-assassins don't like holding the profane dagger.
			H.add_stress(/datum/stress_event/profane)
			to_chat(M, "<span class='danger'>Your breath chills as you pick up the dagger. You feel a sense of morbid wrongness!</span>")
			var/message = pick(
				"<span class='danger'>Help me...</span>",
				"<span class='danger'>Save me...</span>",
				"<span class='danger'>It's cold...</span>",
				"<span class='danger'>Free us...please...</span>",
				"<span class='danger'>Necra...deliver...us...</span>")
//			H.visible_message("profane dagger whispers, \"[message]\"")
			to_chat(M, "profane dagger whispers, \"[message]\"")
		else
			var/message = pick(
				"<span class='danger'>Why...</span>",
				"<span class='danger'>... who sent you?</span>",
				"<span class='danger'>... you will burn for what you've done...</span>",
				"<span class='danger'>I hate you...</span>",
				"<span class='danger'>Someone stop them!</span>",
				"<span class='danger'>Guards! Help!</span>",
				"<span class='danger'>... what's that in your hand?</span>",
				"<span class='danger'>... you love me... don't you?</span>",
				"<span class='danger'>Wait... don't I know you?</span>",
				"<span class='danger'>I thought you were... my friend...</span>",
				"<span class='danger'>How long have I been in here...</span>")
//			H.visible_message("profane dagger whispers, \"[message]\"")
			to_chat(M, "profane dagger whispers, \"[message]\"")

/obj/item/weapon/knife/dagger/steel/inhumen/profane/pre_attack(mob/living/carbon/human/target, mob/living/user, list/modifiers)
	if(!istype(target))
		return FALSE
	if(target.has_quirk(/datum/quirk/vice/hunted) || HAS_TRAIT(target, TRAIT_ZIZOID_HUNTED)) // Check to see if the dagger will do 20 damage or 14
		force = DAMAGE_KNIFE * 2
	else
		force = DAMAGE_DAGGER + 2
	return FALSE

/obj/item/weapon/knife/dagger/steel/inhumen/profane/afterattack(mob/living/carbon/human/target, mob/living/user, proximity_flag, list/modifiers)
	. = ..()
	if(!ishuman(target))
		return
	if(target.stat == DEAD || HAS_TRAIT(target, TRAIT_CRITICAL_CONDITION)) // Trigger soul steal or identity theft if the target is either dead or in crit
		if(istype(user.used_intent, /datum/intent/peculate))
			if(!ishuman(user)) // carbons don't have all features of a human
				to_chat(user, span_danger("You can't do that!"))
				return
			var/obj/item/bodypart/head/target_head = target.get_bodypart(BODY_ZONE_HEAD)
			if(QDELETED(target_head))
				to_chat(user, span_notice("I need their head or else I can't take their face!"))
				return
			if(!(target.dna?.species.id in RACES_PLAYER_ALL))
				to_chat(user, span_warning("I can't steal this face!"))
				return
			var/datum/beam/transfer_beam = user.Beam(target, icon_state = "drain_mana", time = 6 SECONDS)

			playsound(
				user,
				get_sfx("changeling_absorb"), //todo: turn sound keys into defines.
				100,
			)
			to_chat(user, span_danger("I start absorbing [target]'s identity."))
			if(!do_after(user, 3 SECONDS, target = target))
				qdel(transfer_beam)
				return

			playsound( // and anotha one
				user,
				get_sfx("changeling_absorb"),
				100,
			)

			if(!do_after(user, 3 SECONDS, target = target))
				qdel(transfer_beam)
				return

			if(!user.client)
				qdel(transfer_beam)
				return
			qdel(transfer_beam)

			var/mob/living/carbon/human/human_user = user

			human_user.copy_physical_features(target)
			human_user.copy_visible_organs(target)
			to_chat(user, span_purple("I take on a new face.."))
			ADD_TRAIT(target, TRAIT_DISFIGURED, TRAIT_GENERIC)

			return

		if(target.has_quirk(/datum/quirk/vice/hunted) || HAS_TRAIT(target, TRAIT_ZIZOID_HUNTED)) // The profane dagger only thirsts for those who are hunted, by flaw or by zizoid curse.
			if(target.has_quirk(/datum/quirk/vice/hardcore))
				if(HAS_TRAIT(target, TRAIT_HARDCORE_PROFANE))
					return
				record_featured_stat(FEATURED_STATS_CRIMINALS, user)
				record_round_statistic(STATS_ASSASSINATIONS)
				user.adjust_triumphs(1)
				target.visible_message("<span class='danger'>[target]'s soul is pulled from their body and sucked into the profane dagger!</span>", "<span class='danger'>My soul is trapped within the profane dagger. Damnation!</span>")
				playsound(src, 'sound/magic/soulsteal.ogg', 100, extrarange = 5)
				blade_int = max_blade_int // Stealing a soul successfully sharpens the blade.
				repair_damage(max_integrity) // And fixes the dagger. No blacksmith required!
				ADD_TRAIT(target, TRAIT_HARDCORE_PROFANE, "[type]")
			else if(target.client == null) //See if the target's soul has left their body
				to_chat(user, "<span class='danger'>Your target's soul has already escaped its corpse... you try to call it back!</span>")
				get_profane_ghost(target,user) //Proc to capture a soul that has left the body.
			else
				user.adjust_triumphs(1)
				init_profane_soul(target, user) //If they are still in their body, send them to the dagger!

/obj/item/weapon/knife/dagger/steel/inhumen/profane/proc/init_profane_soul(mob/living/carbon/human/victim, mob/user)
	record_featured_stat(FEATURED_STATS_CRIMINALS, user)
	record_round_statistic(STATS_ASSASSINATIONS)

	var/mob/living/simple_animal/shade/soulstone_spirit = new /mob/living/simple_animal/shade(src)
	soulstone_spirit.AddComponent(/datum/component/soulstoned, src)
	soulstone_spirit.name = "soul of [victim.real_name]"
	soulstone_spirit.real_name = "soul of [victim.real_name]"
	soulstone_spirit.PossessByPlayer(victim.key)
	victim.language_holder?.copy(soulstone_spirit)
	if(user)
		soulstone_spirit.language_holder?.copy_known_languages_from(user)
	soulstone_spirit.get_language_holder().omnitongue = TRUE //Grants omnitongue

	soulstone_spirit.cancel_camera()

	victim.visible_message(span_danger("[victim]'s soul is pulled from their body and sucked into the profane dagger!"), span_danger("My soul is trapped within the profane dagger. Damnation!"))
	playsound(src, 'sound/magic/soulsteal.ogg', 100, extrarange = 5)
	blade_int = max_blade_int // Stealing a soul successfully sharpens the blade.
	repair_damage(max_integrity) // And fixes the dagger. No blacksmith required!

/obj/item/weapon/knife/dagger/steel/inhumen/profane/proc/get_profane_ghost(mob/living/carbon/human/target, mob/user)
	var/mob/dead/observer/chosen_ghost
	var/mob/living/carbon/spirit/underworld_spirit = target.get_spirit() //Check if a soul has already gone to the underworld
	if(underworld_spirit) // If they are in the underworld, pull them back to the real world and make them a normal ghost. Necra can't save you now!
		var/mob/dead/observer/ghost = underworld_spirit.ghostize()
		chosen_ghost = ghost.get_ghost(TRUE,TRUE)
	else //Otherwise, try to get a ghost from the real world
		chosen_ghost = target.get_ghost(TRUE,TRUE)
	if(!chosen_ghost || !chosen_ghost.client) // If there is no valid ghost or if that ghost has no active player
		return FALSE
	user.adjust_triumphs(1)
	init_profane_soul(target, user) // If we got the soul, store them in the dagger.
	qdel(chosen_ghost) // Get rid of that ghost!
	return TRUE

/obj/item/weapon/knife/dagger/steel/inhumen/profane/proc/release_profane_souls() // For ways to release the souls trapped within a profane dagger, such as a Necrite burial rite. Returns the number of freed souls.
	var/freed_souls = 0
	for(var/mob/living/simple_animal/shade/shade in contents) // for every trapped soul in the dagger, whether they have left the game or not
		to_chat(shade, "<b>I have been freed from my vile prison, I await Necra's cold grasp. Salvation!</b>")
		freed_souls += 1
		shade.returntolobby()
		qdel(shade)
		visible_message(span_warning("The [shade.name] flows out from the profane dagger, finally free of its grasp."))
	visible_message(span_warning("The profane dagger shatters into putrid smoke!"))
	qdel(src) // Delete the dagger. Forevermore.
	return freed_souls

//................ Stone Knife ............... //
/obj/item/weapon/knife/stone
	name = "stone knife"
	desc = "A tool favored by the wood-elves. Easy to make, useful for skinning the flesh of beast and man alike."
	icon_state = "stone_knife"
	wdefense = TERRIBLE_PARRY
	possible_item_intents = list(DAGGER_CUT, DAGGER_CHOP)
	resistance_flags = FLAMMABLE // Weapon made mostly of wood
	max_integrity = INTEGRITY_DAGGER * INTEGRITY_MOD_IMPROV
	max_blade_int = 50
	smeltresult = /obj/item/fertilizer/ash
	melting_material = null
	melt_amount = 0
	sellprice = 5
	item_weight = 150 GRAMS

/obj/item/weapon/knife/stone/kukri
	name = "joapstone kukri"
	desc = "A kukri made out of joapstone. It's more of a ceremonial piece than it is an implement of war, since it's somewhat fragile. Be gentle with it."
	icon = 'icons/roguetown/gems/gem_jade.dmi'
	icon_state = "kukri_jade"
	wdefense = AVERAGE_PARRY
	max_blade_int = 35
	resistance_flags = FIRE_PROOF | ACID_PROOF
	sellprice = 75
	item_weight = 220 GRAMS

/obj/item/weapon/knife/stone/opal
	name = "opaloise knife"
	desc = "A beautiful knife carved out of opaloise, not intended for combat. Its presence is vital in some Crimson Elven ceremonies."
	icon = 'icons/roguetown/gems/gem_opal.dmi'
	icon_state = "knife_opal"
	wdefense = AVERAGE_PARRY
	max_integrity = INTEGRITY_DAGGER * INTEGRITY_MOD_IMPROV * INTEGRITY_SPECIAL_MALUS
	max_blade_int = 35
	resistance_flags = FIRE_PROOF | ACID_PROOF
	sellprice = 105
	item_weight = 180 GRAMS

//................ Villager Knife ............... //
/obj/item/weapon/knife/villager
	name = "villager knife"
	desc = "The loyal companion of simple peasants, able to cut hard bread and carve wood. A versatile kitchen utensil and tool."
	icon_state = "villagernife"
	melt_amount = 25
	item_weight = 120 GRAMS

/obj/item/weapon/knife/copper
	name = "copper knife"
	desc = "A knife of an older design. The copper serves decently enough."
	icon_state = "cdagger"
	possible_item_intents = list(DAGGER_CUT, DAGGER_THRUST)
	max_blade_int = 100
	melting_material = /datum/material/copper
	sellprice = 10
	item_weight = 180 GRAMS
	max_integrity = INTEGRITY_KNIFE * INTEGRITY_MOD_COPPER

/obj/item/weapon/knife/throwingknife
	name = "iron tossblade"
	desc = "A tossblade forged from iron."
	icon_state = "throw_knifei"
	force = DAMAGE_DAGGER
	throwforce = DAMAGE_DAGGER + 13
	wdefense = MEDIOCRE_PARRY
	throw_speed = 4
	max_integrity = INTEGRITY_TOSSBLADE * INTEGRITY_MOD_IRON
	icon_state = "throw_knifei"
	embedding = list("embedded_pain_multiplier" = 4, "embed_chance" = 30, "embedded_fall_chance" = 20)
	melt_amount = 50
	sellprice = 3
	flags_ai_inventory = AI_ITEM_THROWING
	item_weight = 80 GRAMS

/obj/item/weapon/knife/throwingknife/eastern
	name = "eastern iron tossblade"
	icon_state = "easttossblade"
	throwforce = DAMAGE_DAGGER + 15
	wdefense = TERRIBLE_PARRY

/obj/item/weapon/knife/throwingknife/bronze
	name = "bronze tossblade"
	desc = "A tossblade forged from bronze. Not as reliable compared to other tossblades, but much cheaper to make."
	item_state = "bone_dagger"
	throwforce = DAMAGE_DAGGER + 10
	max_integrity = INTEGRITY_TOSSBLADE * INTEGRITY_MOD_BRONZE
	icon_state = "throwing_bronze"
	embedding = list("embedded_pain_multiplier" = 3, "embed_chance" = 25, "embedded_fall_chance" = 15)
	melting_material = /datum/material/bronze
	sellprice = 2
	item_weight = 75 GRAMS

/obj/item/weapon/knife/throwingknife/steel
	name = "steel tossblade"
	desc = "A tossblade forged from steel."
	icon_state = "throw_knifes"
	item_state = "bone_dagger"
	throwforce = DAMAGE_DAGGER + 15
	max_integrity = INTEGRITY_TOSSBLADE * INTEGRITY_MOD_STEEL
	embedding = list("embedded_pain_multiplier" = 4, "embed_chance" = 50, "embedded_fall_chance" = 15)
	melting_material = /datum/material/steel
	sellprice = 4
	item_weight = 85 GRAMS

/obj/item/weapon/knife/throwingknife/steel/eastern
	name = "eastern steel tossblade"
	icon_state = "seasttossblade"
	throwforce = DAMAGE_DAGGER + 17
	wdefense = TERRIBLE_PARRY

/obj/item/weapon/knife/throwingknife/blacksteel
	name = "blacksteel tossblade"
	desc = "A tossblade forged from blacksteel."
	icon_state = "throw_knifebs"
	item_state = "bone_dagger"
	throwforce = DAMAGE_DAGGER + 17
	max_integrity = INTEGRITY_TOSSBLADE * INTEGRITY_MOD_BLACKSTEEL
	embedding = list("embedded_pain_multiplier" = 4, "embed_chance" = 50, "embedded_fall_chance" = 15)
	melting_material = /datum/material/blacksteel
	sellprice = 10
	item_weight = 85 GRAMS

/obj/item/weapon/knife/throwingknife/silver
	name = "silver tossblade"
	desc = "A tossblade forged from silver. An unconventional method of delivering silver to a heretic but no less effective."
	icon_state = "throw_knifesil"
	item_state = "bone_dagger"
	max_integrity = INTEGRITY_TOSSBLADE * INTEGRITY_MOD_SILVER
	embedding = list("embedded_pain_multiplier" = 4, "embed_chance" = 50, "embedded_fall_chance" = 0)
	sellprice = 65
	melting_material = /datum/material/silver
	item_weight = 80 GRAMS

/obj/item/weapon/knife/throwingknife/silver/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/silver)

/obj/item/weapon/knife/throwingknife/truesilver
	name = "truesilver tossblade"
	desc = "A tossblade forged from truesilver. An unconventional method of delivering silver to a heretic but no less effective."
	icon_state = "throw_knife_truesil"
	max_integrity = INTEGRITY_TOSSBLADE * INTEGRITY_MOD_TRUESILVER
	melting_material = /datum/material/truesilver
	sellprice = 80
	item_weight = 80 GRAMS

/obj/item/weapon/knife/throwingknife/truesilver/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/truesilver)

/obj/item/weapon/knife/throwingknife/silver/psydon
	name = "psydonian tossblade"
	desc = "An unconventional method of delivering silver to a heretic; but one PSYDON smiles at, all the same. Doubles as an 'actual' knife in a pinch."
	icon_state = "throw_knifep"
	wdefense = GOOD_PARRY

/obj/item/weapon/knife/throwingknife/rous //Rousman exclusive item, can stay a bit better
	name = "rous kunai"
	desc = "A typical knife used by rous assassins. Quite effective when thrown."
	icon_state = "rouskunai"
	wdefense = GOOD_PARRY
	throw_speed = 4
	max_integrity = INTEGRITY_TOSSBLADE * INTEGRITY_MOD_IRON
	embedding = list("embedded_pain_multiplier" = 4, "embed_chance" = 30, "embedded_fall_chance" = 15)
	sellprice = 5
	item_weight = 80 GRAMS

/obj/item/weapon/knife/throwingknife/throwcard
	name = "\proper calling card"
	desc = "A thin sheet of pig-iron stamped into a calling card, too thin and useless to be smelted. You've been had. From Heartfelt with love."
	icon_state = "throwcard"
	throw_speed = 5
	max_integrity = INTEGRITY_TOSSBLADE * INTEGRITY_MOD_IRON // It's not about how effective it is, it's about sending a message.
	embedding = list("embedded_pain_multiplier" = 2, "embed_chance" = 50, "embedded_fall_chance" = 5)
	sellprice = 2
	item_weight = 30 GRAMS
