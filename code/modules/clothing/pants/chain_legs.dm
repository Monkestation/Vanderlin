
/obj/item/clothing/pants/chainlegs
	name = "chain chausses"
	desc = "Chain mail chausses made of exquisite steel rings boasting superior protection."
	gender = PLURAL
	icon_state = "chain_legs"
	item_state = "chain_legs"
	sewrepair = null
	resistance_flags = FIRE_PROOF
	blocksound = CHAINHIT
	equip_delay_self = 25
	unequip_delay_self = 25
	var/do_sound = FALSE
	equip_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	drop_sound = 'sound/foley/dropsound/chain_drop.ogg'
	pickup_sound = /datum/sound_effect/rummaging
	break_sound = 'sound/foley/breaksound.ogg'
	anvilrepair = /datum/attribute/skill/craft/armor_repair
	melt_amount = 75
	melting_material = /datum/material/steel
	r_sleeve_status = SLEEVE_NOMOD
	l_sleeve_status = SLEEVE_NOMOD

	armor_class = AC_MEDIUM
	armor_type = /datum/armor/pants/maille
	max_integrity = INTEGRITY_OLD_STRONGEST
	prevent_crits = ALL_EXCEPT_BLUNT
	item_weight = 3.95 KILOGRAMS

	material_category = ARMOR_MAT_CHAINMAIL
	pickpocket_difficulty = SKILL_RANK_EXPERT

/obj/item/clothing/pants/chainlegs/Initialize()
	. = ..()
	AddComponent(/datum/component/item_equipped_movement_rustle)

/obj/item/clothing/pants/chainlegs/iron
	icon_state = "ichain_legs"
	name = "iron chain chausses"
	desc = "Chain mail chausses made of iron rings woven together, offering protection against cuts and stabs."
	armor_type = /datum/armor/pants/maille/iron
	max_integrity = INTEGRITY_OLD_STRONG
	item_weight = 3.95 KILOGRAMS
	smeltresult = /obj/item/ingot/iron
	melting_material = /datum/material/iron

/obj/item/clothing/pants/chainlegs/kilt
	name = "steel chain kilt"
	desc = "Interlinked metal rings that drape down all the way to the ankles."
	icon = 'icons/roguetown/clothing/special/pants_metal.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/pants_metal.dmi'
	sleeved = 'icons/roguetown/clothing/special/onmob/pants_metal.dmi'
	icon_state = "chainkilt"
	item_state = "chainkilt"

/obj/item/clothing/pants/chainlegs/kilt/iron
	name = "iron chain kilt"
	desc = "Interlinked metal rings that drape down all the way to the ankles."
	icon_state = "ichainkilt"
	item_state = "ichainkilt"
	armor_type = /datum/armor/pants/maille/iron
	max_integrity = INTEGRITY_OLD_STRONG
	smeltresult = /obj/item/ingot/iron
	melting_material = /datum/material/iron
