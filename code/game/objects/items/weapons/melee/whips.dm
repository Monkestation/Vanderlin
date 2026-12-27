/* WHIPS
==========================================================*/

/obj/item/weapon/whip
	name = "whip"
	desc = "A leather whip, intertwining rope, leather, and a fanged tip to inflict enormous pain. Favored by slavers and beast-tamers."
	icon_state = "whip"
	icon = 'icons/roguetown/weapons/32/whips_flails.dmi'
	force = DAMAGE_WHIP
	throwforce = DAMAGE_WHIP - 15
	wdefense = BAD_PARRY
	wbalance = VERY_HARD_TO_DODGE
	wlength = WLENGTH_GREAT
	can_parry = FALSE
	wdodgebonus = 30 //To counteract the GREAT_LENGTH penalty.
	possible_item_intents = list(WHIP_CRACK, WHIP_LASH)

	sharpness = IS_BLUNT
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_HIP
	associated_skill = /datum/attribute/skill/combat/whipsflails
	anvilrepair = /datum/attribute/skill/craft/tanning
	resistance_flags = FLAMMABLE // Fully made of leather
	swingsound = /datum/sound_effect/whipwhoosh
	sellprice = 30
	grid_width = 32
	grid_height = 64
	max_integrity = INTEGRITY_WHIP * INTEGRITY_MOD_LEATHER

	weapon_special = /datum/special_intent/whip_coil
	item_weight = 500 GRAMS

/obj/item/weapon/whip/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.5,"sx" = -10,"sy" = -3,"nx" = 11,"ny" = -2,"wx" = -7,"wy" = -3,"ex" = 3,"ey" = -3,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 22,"sturn" = -23,"wturn" = -23,"eturn" = 29,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

//................ Repenta En ............... //
/obj/item/weapon/whip/repenta
	name = "\proper repenta en"
	desc = "An extremely well-maintained whip with a steel grip and a wire-wrapped length. Only a fool would stand within reach of this weapon."
	icon_state = "whip_repenta"
	force = DAMAGE_WHIP + 4
	resistance_flags = FIRE_PROOF
	smeltresult = /obj/item/ingot/steel
	max_integrity = INTEGRITY_WHIP * INTEGRITY_MOD_STEEL * INTEGRITY_SPECIAL_BONUS
	sellprice = 50
	item_weight = 600 GRAMS
	pickpocket_difficulty = SKILL_RANK_EXPERT

//................ Bronze Whip ............... //
/obj/item/weapon/whip/bronze
	name = "bronze whip"
	desc = "A heavy whip, corded from thick leather and adorned with a razor-sharp bronzehead."
	icon_state = "whip_bronze"
	force = DAMAGE_WHIP + 1
	resistance_flags = FIRE_PROOF
	smeltresult = /obj/item/ingot/bronze
	max_integrity = INTEGRITY_WHIP * INTEGRITY_MOD_BRONZE

//................ Butler Whip ............... //
/obj/item/weapon/whip/bronze/butler
	name = "crown's will"
	desc = "A pale corded whip with a bronze handle and tip, intended more as a ceremonial piece than a weapon it can still strike with deadly precision."
	icon_state = "whip_butler"
	max_integrity = INTEGRITY_WHIP * INTEGRITY_MOD_BRONZE * INTEGRITY_SPECIAL_BONUS
	pickpocket_difficulty = SKILL_RANK_EXPERT

//................ Steel Whip ............... //
/obj/item/weapon/whip/steel
	name = "steel whip"
	desc = "A whip with a steel handle, core, and tip."
	icon_state = "whip_steel"
	force = DAMAGE_WHIP + 3
	resistance_flags = FIRE_PROOF
	smeltresult = /obj/item/ingot/steel
	max_integrity = INTEGRITY_WHIP * INTEGRITY_MOD_STEEL

//................ Silver Whip ............... //
/obj/item/weapon/whip/silver
	name = "silver whip"
	desc = "A whip with a silver handle, core, and tip. It has been modified for inflicting burning pain on nitebeasts."
	icon_state = "whip_silver"
	force = DAMAGE_WHIP + 2
	resistance_flags = FIRE_PROOF
	smeltresult = /obj/item/ingot/silver
	max_integrity = INTEGRITY_WHIP * INTEGRITY_MOD_SILVER
	item_weight = 550 GRAMS

/obj/item/weapon/whip/silver/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/silver)

/obj/item/weapon/whip/truesilver
	name = "truesilver whip"
	desc = "A blued leather corded whip with a handle, core and tip forged with truesilver."
	icon_state = "whip_lunar"
	force = DAMAGE_WHIP + 2
	resistance_flags = FIRE_PROOF
	smeltresult = null
	melt_amount = 100
	melting_material = /datum/material/truesilver
	max_integrity = INTEGRITY_WHIP * INTEGRITY_MOD_TRUESILVER
	item_weight = 550 GRAMS

/obj/item/weapon/whip/truesilver/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/truesilver)

//................ Psydon Whip ............... //
/obj/item/weapon/whip/psydon
	name = "psydonian whip"
	desc = "A whip fashioned with the silver iconography of Psydon."
	icon = 'icons/roguetown/weapons/32/psydonite.dmi'
	icon_state = "psywhip_lesser"
	force = DAMAGE_WHIP + 2
	resistance_flags = FIRE_PROOF
	smeltresult = /obj/item/ingot/silverblessed
	max_integrity = INTEGRITY_WHIP * INTEGRITY_MOD_SILVER
	item_weight = 550 GRAMS

/obj/item/weapon/whip/psydon/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/psyblessed, FALSE, 3, FALSE, 50, 1, TRUE)

/obj/item/weapon/whip/psydon/relic
	name = "Daebreak"
	desc = "Holding this blessed silver evokes memories of the grand cathedrals, testaments to humenity’s faith. There, upon the ceiling, was painted a scene-most-beautiful: of Psydon, robed, in battle against the archdevils. Bring daelight to the faithful."
	icon_state = "psywhip"
	item_weight = 550 GRAMS
	max_integrity = INTEGRITY_WHIP * INTEGRITY_MOD_SILVER * INTEGRITY_SPECIAL_BONUS
	examine_highlight_type = /datum/examine_highlight/psydonite_relic

/obj/item/weapon/whip/psydon/relic/Initialize(mapload)
	. = ..()					// Pre-blessed, +5 force, +100 INT, +2 Def, Silver.
	AddComponent(/datum/component/psyblessed, TRUE, 5, FALSE, 100, 2, TRUE)

//................ Blacksteel Whip ............... //
/obj/item/weapon/whip/blacksteel
	name = "blacksteel whip"
	desc = "An elegant whip, corded from besilked leather and tipped with blacksteel. Too refined for torture, too precious for combat; what is one to do with such an enigmatic tool?"
	icon_state = "whip_blacksteel"
	force = DAMAGE_WHIP + 4
	resistance_flags = FIRE_PROOF
	smeltresult = /obj/item/ingot/blacksteel
	max_integrity = INTEGRITY_WHIP * INTEGRITY_MOD_BLACKSTEEL

//................ Bloodsteel Whip ............... //
/obj/item/weapon/whip/bloodsteel
	name = "bloodsteel whip"
	desc = "A whip with a bloodsteel handle, core, and tip."
	icon_state = "whip_corrupt"
	force = DAMAGE_WHIP + 3
	resistance_flags = FIRE_PROOF
	melting_material = /datum/material/bloodsteel
	melt_amount = 100
	max_integrity = INTEGRITY_WHIP * INTEGRITY_MOD_BLOODSTEEL

/obj/item/weapon/whip/bloodsteel/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/bloodcurse)

//................ Caning Stick.................//
/obj/item/weapon/whip/cane
	name = "caning stick"
	desc = "A thin cane meant for striking others as punishment."
	icon = 'icons/roguetown/weapons/32/special.dmi'
	icon_state = "canestick"
	force = DAMAGE_WHIP / 2
	wlength = WLENGTH_NORMAL
	possible_item_intents = list(CANE_LASH)
	max_integrity = 4 // Striking unarmoured parts doesn't take integrity, four hits to anything with an armor value will break it.
	sellprice = 0
	item_weight = 100 GRAMS

/obj/item/weapon/whip/cane/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list(
					"shrink" = 0.5,
					"sx" = -6,
					"sy" = -6,
					"nx" = 6,
					"ny" = -5,
					"wx" = -1,
					"wy" = -5,
					"ex" = -1,
					"ey" = -5,
					"nturn" = -45,
					"sturn" = -45,
					"wturn" = -45,
					"eturn" = -45,
					"nflip" = 0,
					"sflip" = 0,
					"wflip" = 0,
					"eflip" = 0,
					"northabove" = FALSE,
					"southabove" = TRUE,
					"eastabove" = TRUE,
					"westabove" = FALSE
				)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

//................ Lashkiss Whip ............... //
/obj/item/weapon/whip/spiderwhip
	name = "lashkiss whip"
	desc = "A dark whip with segmented, ashen spines for a base. Claimed to be hewn from dendrified prisoners of terror."
	icon = 'icons/roguetown/weapons/32/elven.dmi'
	icon_state = "spiderwhip"
	force = DAMAGE_WHIP + 3
	item_weight = 500 GRAMS
	max_integrity = INTEGRITY_WHIP * INTEGRITY_MOD_BLACKSTEEL
	pickpocket_difficulty = SKILL_RANK_EXPERT

//................ Chain Whip ............... //
/obj/item/weapon/whip/chain
	name = "chain whip"
	desc = "An iron chain, fixed to a leather grip. It is incredibly heavy and unwieldy. You'll likely hurt yourself more than anyone else with this."
	icon_state = "whip_chain"
	force = DAMAGE_WHIP + 3
	possible_item_intents = list(WHIP_MTLCRACK, WHIP_MTLLASH)

	w_class = WEIGHT_CLASS_BULKY
	resistance_flags = FIRE_PROOF
	anvilrepair = /datum/attribute/skill/craft/weapon_repair
	smeltresult = /obj/item/ingot/iron
	item_weight = 1.5 KILOGRAMS

//................ Xylix Whip ............... //
/obj/item/weapon/whip/xylix
	name = "cackle lash"
	desc = "The chimes of this whip are said to sound as the trickster's laughter itself."
	icon = 'icons/roguetown/weapons/32/patron.dmi'
	icon_state = "xylixwhip"
	force = DAMAGE_WHIP + 4
	anvilrepair = /datum/attribute/skill/craft/weapon_repair
	item_weight = 500 GRAMS
	pickpocket_difficulty = SKILL_RANK_EXPERT
	examine_highlight_type = /datum/examine_highlight/divine_weapon/xylix

/obj/item/weapon/whip/nagaika //Import only
	name = "nagaika whip"
	desc = "A short but heavy leather whip, sporting a blunt, reinforced tip and a longer handle."
	icon_state = "nagaika"
	force = DAMAGE_WHIP + 5		//Same as a cudgel/sword for intent purposes. Basically a 2 range cudgel while one-handing.
	possible_item_intents = list(WHIP_MTLCRACK, WHIP_LASH, SWORD_STRIKE)
	item_weight = 700 GRAMS

//................ Urumi ............... //

/obj/item/weapon/whip/urumi
	name = "steel urumi"
	desc = "A long, flexible, whip-like sword originally developed by the Savannah Elves. While an effective weapon, it requires more maintenance compared to other swords."
	icon_state = "urumi_steel"
	force = DAMAGE_WHIP + 3
	wbalance = HARD_TO_DODGE
	wdefense = BAD_PARRY // Parrying with a whip sword is inherently badass, plus its a small benefit for it since its supposed to have less durability.
	can_parry = TRUE
	possible_item_intents = list(WHIP_MTLCRACK, WHIP_LASH, WHIP_CUT)
	max_blade_int = 200
	max_integrity = INTEGRITY_URUMI * INTEGRITY_MOD_STEEL

	anvilrepair = /datum/attribute/skill/craft/weapon_repair
	resistance_flags = FIRE_PROOF
	sharpness = IS_SHARP
	blade_dulling = DULLING_BASH
	melting_material = /datum/material/steel
	melt_amount = 100
	item_weight = 800 GRAMS

/obj/item/weapon/whip/urumi/iron
	name = "iron urumi"
	icon_state = "urumi_iron"
	force = DAMAGE_WHIP
	max_blade_int = 150
	max_integrity = INTEGRITY_URUMI * INTEGRITY_MOD_IRON
	melting_material = /datum/material/iron
	item_weight = 850 GRAMS

/obj/item/weapon/whip/urumi/bronze
	name = "bronze urumi"
	icon_state = "urumi_bronze"
	force = DAMAGE_WHIP
	max_blade_int = 100
	max_integrity = INTEGRITY_URUMI * INTEGRITY_MOD_BRONZE
	melting_material = /datum/material/bronze
	item_weight = 800 GRAMS

/obj/item/weapon/whip/urumi/silver
	name = "silver urumi"
	icon_state = "urumi_silver"
	force = DAMAGE_WHIP + 1
	max_blade_int = 160
	max_integrity = INTEGRITY_URUMI * INTEGRITY_MOD_SILVER
	melting_material = /datum/material/silver
	item_weight = 750 GRAMS

/obj/item/weapon/whip/urumi/silver/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/silver)
