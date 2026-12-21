
/obj/item/clothing/pants/platelegs
	name = "plated chausses"
	desc = "Cuisses made of plated steel, offering additional protection against blunt force."
	gender = PLURAL
	icon_state = "plate_legs"
	item_state = "plate_legs"
	sewrepair = null
	blocksound = PLATEHIT
	equip_delay_self = 30
	unequip_delay_self = 30
	resistance_flags = FIRE_PROOF
	var/do_sound = FALSE
	equip_sound = 'sound/foley/equip/equip_armor_plate.ogg'
	drop_sound = 'sound/foley/dropsound/armor_drop.ogg'
	pickup_sound = /datum/sound_effect/rummaging
	break_sound = 'sound/foley/breaksound.ogg'
	anvilrepair = /datum/attribute/skill/craft/armor_repair
	melting_material = /datum/material/steel
	melt_amount = 100
	smeltresult = null
	r_sleeve_status = SLEEVE_NOMOD
	l_sleeve_status = SLEEVE_NOMOD
	clothing_flags = CANT_SLEEP_IN

	armor_class = AC_HEAVY
	armor_type = /datum/armor/pants/plate
	max_integrity = INTEGRITY_OLD_STRONGEST
	prevent_crits = ALL_EXCEPT_BLUNT
	item_weight = 3.95 KILOGRAMS

	material_category = ARMOR_MAT_PLATE
	pickpocket_difficulty = SKILL_RANK_EXPERT

/obj/item/clothing/pants/platelegs/Initialize()
	. = ..()
	AddComponent(/datum/component/item_equipped_movement_rustle, custom_sounds = /datum/sound_effect/plate_step)

/obj/item/clothing/pants/platelegs/iron
	name = "iron plated chausses"
	desc = "Cuisses made of plated iron, offering additional protection against blunt force."
	icon_state = "iplate_legs"
	item_state = "iplate_legs"
	melting_material = /datum/material/iron

	armor_type = /datum/armor/pants/plate/bad
	max_integrity = INTEGRITY_OLD_STRONG
	item_weight = 3.95 KILOGRAMS

/obj/item/clothing/pants/platelegs/captain
	name = "captain's chausses"
	desc = "Cuisses made of plated steel, offering additional protection against blunt force. These are specially fitted for the captain."
	icon_state = "capplateleg"
	item_state = "capplateleg"
	icon = 'icons/roguetown/clothing/special/captain.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/captain.dmi'

/obj/item/clothing/pants/platelegs/rust
	name = "rusted chausses"
	desc = "Old rusted chausses made of plated iron. They'll still protect your legs quite well."
	icon = 'icons/roguetown/clothing/special/rust_armor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/rust_armor.dmi'
	sleeved = 'icons/roguetown/clothing/special/onmob/rust_armor.dmi'
	icon_state = "rustpants"
	item_state = "rustpants"
	smeltresult = /obj/item/ingot/iron
	sellprice = VALUE_IRON_ARMOR/2
	armor_type = /datum/armor/pants/plate/bad
	max_integrity = INTEGRITY_OLD_STANDARD

/obj/item/clothing/pants/platelegs/blk
	name = "blacksteel legs"
	desc = "Leg armor of blacksteel, resilient and surprisingly light."
	icon_state = "bklegs"
	icon = 'icons/roguetown/clothing/special/blkknight.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/blkknight.dmi'
	sleeved = 'icons/roguetown/clothing/special/onmob/blkknight.dmi'
	anvilrepair = /datum/attribute/skill/craft/blacksmithing
	melting_material = /datum/material/blacksteel
	armor_class = AC_MEDIUM
	armor_type = /datum/armor/pants/plate/good
	item_weight = 3 KILOGRAMS
	sellprice = VALUE_SILVER_ITEM * 2
	max_integrity = INTEGRITY_OLD_BLACKSTEEL

//............... Evil Pants ............... //

/obj/item/clothing/pants/platelegs/inhumen
	name = "BASE INHUMEN LEGS"
	abstract_type = /obj/item/clothing/pants/platelegs/inhumen
	misc_flags = CRAFTING_TEST_EXCLUDE
	icon = 'icons/roguetown/clothing/special/evilarmor.dmi'
	icon_state = "zizocloth"
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/evilarmor.dmi'
	sleeved = 'icons/roguetown/clothing/special/onmob/evilarmor.dmi'
	sellprice = 0 // Incredibly evil armor, this should be burnt, nobody wants this

/obj/item/clothing/pants/platelegs/inhumen/zizo
	name = "avantyne garments"
	desc = "Leg garments worn by true anointed of the Dame of Progress. In Her name."
	icon_state = "zizocloth"
	melting_material = /datum/material/avantyne
	melt_amount = 100
	max_integrity = INTEGRITY_OLD_STRONGEST * INTEGRITY_MOD_AVANTYNE

/obj/item/clothing/pants/platelegs/inhumen/zizo/alt
	name = "avantyne plate skirt"
	desc = "Ribbed avantyne plates with a dark cloth skirt attached. Serve in Her name."
	icon_state = "zizoplatelegs_med"

/obj/item/clothing/pants/platelegs/inhumen/matthios
	name = "gilded leggings"
	desc = "Plate leggings. perfect for sprinting away after a theft of mammon, or life."
	icon_state = "matthioslegs"
	examine_highlight_type = /datum/examine_highlight/heresy_alarming/matthios

/obj/item/clothing/pants/platelegs/inhumen/graggar
	name = "vicious leggings"
	desc = "A sinister pair of plate chausses that have born witness many violent atrocities."
	icon_state = "graggarplatelegs"
	examine_highlight_type = /datum/examine_highlight/heresy_alarming/graggar

/obj/item/clothing/pants/platelegs/inhumen/baotha
	name = "saccharine garments"
	desc = "Leg garments worn by those who see the truth of freedom through addiction."
	icon_state = "baothaskirt"
	examine_highlight_type = /datum/examine_highlight/heresy_alarming/baotha

//.............. Silver Platelegs .................//

/obj/item/clothing/pants/platelegs/silver
	name = "silver platelegs"
	desc = "A finely forged pair of silver plate leggings, offering additional protection against blunt force."
	icon_state = "silverlegs"
	allowed_ages = ALL_AGES_LIST //placeholder until younglings have onmob sprites for this item
	armor_type = /datum/armor/pants/plate/silver
	melting_material = /datum/material/silver
	item_weight = 3.95 KILOGRAMS
	sellprice = VALUE_SILVER_ARMOR

/obj/item/clothing/pants/platelegs/silver/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/silver)

//.............. Gronn Platelegs .................//

/obj/item/clothing/pants/platelegs/iron/gronn
	name = "osslandic iron chausses"
	desc = "Iron chausses with an added layer of leather for comfort and padding. The knees are adorned with a skull-like shape, reminscent of the hunt."
	icon = 'icons/roguetown/clothing/special/gronn.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/gronn.dmi'
	icon_state = "gronnplatepants"
	item_state = "gronnplatepants"
