
/obj/item/clothing/gloves/chain
	name = "chain gauntlets"
	desc = "Gauntlets made out of interwoven steel chains. Average melee protection, though better used to stop arrows from being lethal."
	icon_state = "cgloves"
	resistance_flags = null
	blocksound = CHAINHIT
	blade_dulling = DULLING_BASHCHOP
	equip_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	pickup_sound = /datum/sound_effect/rummaging
	break_sound = 'sound/foley/breaksound.ogg'
	drop_sound = 'sound/foley/dropsound/chain_drop.ogg'
	anvilrepair = /datum/attribute/skill/craft/armor_repair
	smeltresult = null
	flags_inv = HIDEHANDS
	armor_class = AC_MEDIUM
	armor_type = /datum/armor/gloves/maille
	prevent_crits = ALL_EXCEPT_BLUNT
	max_integrity = INTEGRITY_OLD_STRONGEST
	sewrepair = null
	item_weight = 1.35 KILOGRAMS
	smeltresult = null
	melting_material = /datum/material/steel
	melt_amount = 50

	material_category = ARMOR_MAT_CHAINMAIL
	pickpocket_difficulty = SKILL_RANK_EXPERT

/obj/item/clothing/gloves/chain/psydon
	name = "grenzelhoftian chain gauntlets"
	examine_name = "chain gauntlets"
	icon_state = "psydongloveschain"
	item_state = "psydongloveschains"
	melting_material = /datum/material/silver
	melt_amount = 75

/obj/item/clothing/gloves/chain/iron
	name = "iron chain gauntlets"
	icon_state = "icgloves"
	desc = "Gauntlets made out of interwoven iron chains. Decent melee protection, but are better suited to stop arrows than blades."
	armor_type = /datum/armor/gloves/maille/iron
	max_integrity = INTEGRITY_OLD_STRONG
	item_weight = 1.35 KILOGRAMS
	smeltresult = null
	melting_material = /datum/material/iron
	melt_amount = 50

/obj/item/clothing/gloves/chain/iron/shadowgauntlets
	name = "darkplate gauntlets"
	desc = "Gauntlets with gilded fingers fashioned into talons. The tips are all too dull to be of harm."
	icon_state = "shadowgauntlets"
	allowed_race = RACES_PLAYER_ELF_ALL
	item_weight = 1.55 KILOGRAMS

/obj/item/clothing/gloves/chain/gronn
	name = "osslandic chain gloves"
	desc = "A pair of leather gloves with chain to protects the wrists and back of the hand."
	icon_state = "gronnchaingloves"
	icon = 'icons/roguetown/clothing/special/gronn.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/gronn.dmi'
	sleeved = 'icons/roguetown/clothing/special/onmob/gronn.dmi'
