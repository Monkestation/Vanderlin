/* Backpacks
 * Contains:
 *		Backpack
 *		Backpack Types
 *		Satchel Types
 */

/*
 * Backpack
 */

/obj/item/storage/backpack
	name = "backpack"
	desc = ""
	icon_state = "backpack"
	item_state = "backpack"
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK
	resistance_flags = NONE
	max_integrity = 300
	childcore = TRUE
	equip_sound = 'sound/items/backpack/backpack_equip.ogg'
	pickup_sound = 'sound/items/backpack/backpack_pickup1.ogg'
	drop_sound = 'sound/items/backpack/backpack_drop1.ogg'
	break_sound = /datum/sound_effect/cloth_rip

	sewrepair = /datum/attribute/skill/craft/tanning/patching
	dyeable = TRUE
	fiber_salvage = TRUE
	salvage_amount = 1
	salvage_result = /obj/item/natural/hide/cured

	item_weight = 1.8 KILOGRAMS
	pickpocket_difficulty = SKILL_RANK_EXPERT
