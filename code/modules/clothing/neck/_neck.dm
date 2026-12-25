/obj/item/clothing/neck
	name = "necklace"
	desc = ""

	icon = 'icons/roguetown/clothing/neck.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/neck.dmi'
	bloody_icon_state = "bodyblood"

	equip_sound = /datum/sound_effect/rummaging
	pickup_sound = /datum/sound_effect/rummaging
	break_sound = /datum/sound_effect/cloth_rip
	drop_sound = 'sound/foley/dropsound/gen_drop.ogg'

	body_parts_covered = NECK
	slot_flags = ITEM_SLOT_NECK
	resistance_flags = FIRE_PROOF

	strip_delay = 4 SECONDS
	equip_delay_other = 4 SECONDS

	grid_width = 64
	grid_height = 32
	item_weight = 75 GRAMS

	sewrepair = null
	anvilrepair = /datum/attribute/skill/craft/armor_repair
	smeltresult = /obj/item/ingot/iron
	abstract_type = /obj/item/clothing/neck
	wetable = FALSE


/obj/item/clothing/neck/worn_overlays(mutable_appearance/standing, isinhands = FALSE, icon_file, dummy_block = FALSE)
	SHOULD_CALL_PARENT(FALSE)
	. = list()
