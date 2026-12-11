/obj/item/weapon/scabbard
	icon = 'icons/roguetown/weapons/32/scabbard.dmi'
	alternate_worn_layer = UNDER_CLOAK_LAYER

	resistance_flags = FLAMMABLE
	parrysound = /datum/sound_effect/parrywood
	attacked_sound = /datum/sound_effect/parrywood
	sharpness = IS_BLUNT
	wdefense = BAD_PARRY
	can_parry = TRUE
	max_integrity = INTEGRITY_STATIC_200
	possible_item_intents = list(SHIELD_BASH)

/obj/item/weapon/scabbard/Initialize()
	. = ..()
	ADD_TRAIT(src, TRAIT_CANT_BE_STOLEN, TRAIT_GENERIC)

/*
	GENERIC SCABBARDS
*/
/obj/item/weapon/scabbard/knife
	name = "knife sheath"
	desc = "A slingable sheath made of leather, meant to host surprises of smaller sizes."
	icon_state = "sheath"
	force = DAMAGE_KNIFE - 7
	throwforce = DAMAGE_KNIFE - 7
	wdefense = MEDIOCRE_PARRY
	wbalance = HARD_TO_DODGE
	wlength = WLENGTH_SHORT
	w_class = WEIGHT_CLASS_SMALL
	slot_flags = ITEM_SLOT_HIP|ITEM_SLOT_BACK|ITEM_SLOT_WRISTS|ITEM_SLOT_NECK
	associated_skill = /datum/attribute/skill/combat/knives
	sewrepair = /datum/attribute/skill/craft/tanning/patching
	salvage_amount = 1
	salvage_result = /obj/item/natural/hide/cured
	dyeable = TRUE
	sellprice = 10
	experimental_onback = FALSE
	experimental_onhip = FALSE

	grid_width = 32
	grid_height = 64
	item_weight = 80 GRAMS

/obj/item/weapon/scabbard/knife/apply_components()
	. = ..()
	AddComponent(/datum/component/storage/concrete/scabbard/knife)

/obj/item/weapon/scabbard/knife/getonmobprop(tag)
	..()

	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.5, "sx" = -6, "sy" = -1, "nx" = 6, "ny" = -1, "wx" = 0, "wy" = -2, "ex" = 0, "ey" = -2, "northabove" = 0, "southabove" = 1, "eastabove" = 1, "westabove" = 0, "nturn" = 0, "sturn" = 0, "wturn" = 0, "eturn" = 0, "nflip" = 1, "sflip" = 1, "wflip" = 1,"eflip" = 0)
			if("onback")
				return list("shrink" = 0.4, "sx" = -3, "sy" = -1, "nx" = 0, "ny" = 0, "wx" = -4, "wy" = 0, "ex" = 2, "ey" = 1, "northabove" = 0, "southabove" = 1, "eastabove" = 1, "westabove" = 0, "nturn" = 0, "sturn" = 10, "wturn" = 32, "eturn" = -23, "nflip" = 0, "sflip" = 8, "wflip" = 8, "eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.5, "sx" = -2, "sy" = -5, "nx" = 4, "ny" = -5, "wx" = 0, "wy" = -5, "ex" = 2, "ey" = -5, "nturn" = 0, "sturn" = 0, "wturn" = 0, "eturn" = 0, "nflip" = 0, "sflip" = 0, "wflip" = 0, "eflip" = 0, "northabove" = 0, "southabove" = 1, "eastabove" = 1, "westabove" = 1)

/obj/item/weapon/scabbard/knife/noble
	name = "silver decorated knife sheath"
	desc = "A slingable sheath made of leather, enamored with elaborate silver decorations, often seen on the hips of nobles"
	icon_state = "nsheath"
	sellprice = 50
	item_weight = 100 GRAMS

/obj/item/weapon/scabbard/knife/royal
	name = "gold decorated knife sheath"
	desc = "A slingable sheath made of leather, enamored with exquisite golden decorations, often seen on the hips of royalty"
	icon_state = "rsheath"
	sellprice = 100
	item_weight = 120 GRAMS

/obj/item/weapon/scabbard/knife/hidden
	name = "concealed knife sheath"
	desc = "A slim sheath made of leather designed to be strapped to the inside of one's wrist, meant to host surprises of smaller sizes."
	slot_flags = ITEM_SLOT_WRISTS

/obj/item/weapon/scabbard/knife/hidden/Initialize()
	. = ..()
	ADD_TRAIT(src, TRAIT_CONCEALED_ITEM, TRAIT_GENERIC)

/obj/item/weapon/scabbard/knife/hidden/stiletto/Initialize()
	. = ..()
	new /obj/item/weapon/knife/dagger/steel/stiletto(src)
	update_appearance(UPDATE_ICON_STATE)

/obj/item/weapon/scabbard/knife/hidden/steel_dagger/Initialize()
	. = ..()
	new /obj/item/weapon/knife/dagger/steel(src)
	update_appearance(UPDATE_ICON_STATE)

/obj/item/weapon/scabbard/knife/hidden/bs_misericorde/Initialize()
	. = ..()
	new /obj/item/weapon/knife/dagger/blacksteel/misericorde(src)
	update_appearance(UPDATE_ICON_STATE)

/obj/item/weapon/scabbard/sword
	name = "scabbard"
	desc = "A scabbard designed to hold a sword. The natural conclusion for those wishing to carry longblades."
	icon_state = "scabbard"
	force = DAMAGE_SWORD - 15
	force_wielded = DAMAGE_SWORD - 15
	wdefense = GREAT_PARRY
	slot_flags = ITEM_SLOT_HIP|ITEM_SLOT_BACK
	w_class = WEIGHT_CLASS_BULKY
	anvilrepair = /datum/attribute/skill/craft/carpentry
	associated_skill = /datum/attribute/skill/combat/swords
	sellprice = 10
	item_weight = 300 GRAMS

/obj/item/weapon/scabbard/sword/apply_components()
	. = ..()
	AddComponent(/datum/component/storage/concrete/scabbard/sword)

/obj/item/weapon/scabbard/sword/getonmobprop(tag)
	. = ..()

	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6, "sx" = -6, "sy" = -1, "nx" = 6, "ny" = -1, "wx" = 0, "wy" = -2, "ex" = 0, "ey" = -2, "northabove" = 0, "southabove" = 1, "eastabove" = 1, "westabove" = 0, "nturn" = 0, "sturn" = 0, "wturn" = 0, "eturn" = 0, "nflip" = 1, "sflip" = 0, "wflip" = 1, "eflip" = 0)
			if("onback")
				return list("shrink" = 0.5, "sx" = 1, "sy" = 4, "nx" = 1, "ny" = 2, "wx" = 3, "wy" = 3, "ex" = 0, "ey" = 2, "nturn" = 0, "sturn" = 0, "wturn" = 0, "eturn" = 0, "nflip" = 8, "sflip" = 0, "wflip" = 0, "eflip" = 0, "northabove" = 1, "southabove" = 0, "eastabove" = 0, "westabove" = 0)
			if("onbelt")
				return list("shrink" = 0.5, "sx" = -2, "sy" = -5, "nx" = 4, "ny" = -5, "wx" = 0, "wy" = -5, "ex" = 2, "ey" = -5, "nturn" = 0, "sturn" = 0, "wturn" = -90, "eturn" = 0, "nflip" = 0, "sflip" = 0, "wflip" = 0, "eflip" = 0, "northabove" = 0, "southabove" = 1, "eastabove" = 1, "westabove" = 1)

/obj/item/weapon/scabbard/sword/noble
	name = "silver decorated scabbard"
	desc = "A scabbard designed to hold a sword. This one is decorated on a silver platter."
	icon_state = "nscabbard"
	sellprice = 50
	item_weight = 350 GRAMS

/obj/item/weapon/scabbard/sword/royal
	name = "gold decorated scabbard"
	desc = "A scabbard designed to hold a sword. This one is lined with golden fittings, fit for a royal."
	icon_state = "rscabbard"
	sellprice = 100
	item_weight = 400 GRAMS

/obj/item/weapon/scabbard/cane
	name = "fancy cane"
	desc = "A polished, dark wooden cane, decorated with gold and silver. Often carried by nobility, even those without a limp, simply to flaunt their wealth to the peasantry. This one contains a concealed blade!"
	icon_state = "canesheath"
	force = DAMAGE_MACE - 4
	force_wielded = DAMAGE_MACE - 2
	wdefense = MEDIOCRE_PARRY
	sellprice = 45

	slot_flags = ITEM_SLOT_HIP
	w_class = WEIGHT_CLASS_BULKY
	anvilrepair = /datum/attribute/skill/craft/carpentry
	associated_skill = /datum/attribute/skill/combat/swords
	item_weight = 500 GRAMS

/obj/item/weapon/scabbard/cane/courtphysician
	name = "fancy cane"
	desc = "A decorated cane bearing the visage of a vulture."
	icon_state = "doccanesheath"

/obj/item/weapon/scabbard/cane/hand
	name = "fancy cane"
	desc = "A decorated silver cane bearing a rontz at the top."
	icon_state = "staffsheath"

/obj/item/weapon/scabbard/cane/apply_components()
	. = ..()
	AddComponent(/datum/component/storage/concrete/scabbard/sword)
	AddElement(/datum/element/walking_stick)

/obj/item/weapon/scabbard/cane/getonmobprop(tag)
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
			if("wielded")
				return list(
					"shrink" = 0.5,
					"sx" = 0,
					"sy" = 0,
					"nx" = 0,
					"ny" = 0,
					"wx" = -3,
					"wy" = 0,
					"ex" = 3,
					"ey" = 0,
					"nturn" = -90,
					"sturn" = 0,
					"wturn" = -90,
					"eturn" = 0,
					"nflip" = 0,
					"sflip" = 0,
					"wflip" = 0,
					"eflip" = 0,
					"northabove" = FALSE,
					"southabove" = TRUE,
					"eastabove" = TRUE,
					"westabove" = TRUE
				)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)



/obj/item/weapon/scabbard/blackmeadow
	name = "simple eastern scabbard"
	desc = "A piece of steel lined with wood. Great for batting away blows."
	icon_state = "kazscab"
	item_state = "kazscab"
	force = DAMAGE_SWORD - 15
	force_wielded = DAMAGE_SWORD - 15
	wdefense = SHIELD_PARRY
	slot_flags = ITEM_SLOT_HIP|ITEM_SLOT_BACK
	w_class = WEIGHT_CLASS_BULKY
	anvilrepair = /datum/attribute/skill/craft/carpentry
	associated_skill = /datum/attribute/skill/combat/shields
	max_integrity = INTEGRITY_STATIC_300
	sellprice = 10
	item_weight = 400 GRAMS

/obj/item/weapon/scabbard/blackmeadow/apply_components()
	. = ..()
	AddComponent(/datum/component/storage/concrete/scabbard/blackmeadow)

/obj/item/weapon/scabbard/blackmeadow/steel
	name = "hwang scabbard"
	desc = "A cloud-patterned scabbard with a cloth sash. Used for blocking."
	icon_state = "kazscab_steel"
	item_state = "kazscab_steel"
	max_integrity = INTEGRITY_STATIC_400
	item_weight = 450 GRAMS

/obj/item/weapon/scabbard/blackmeadow/gold
	name = "gold-stained scabbard"
	desc = "An ornate, wooden scabbard with a sash. Great for parrying."
	icon_state = "kazscab_gold"
	item_state = "kazscab_gold"
	item_weight = 500 GRAMS

/obj/item/weapon/scabbard/blackmeadow_dagger
	name = "simple eastern knife sheathe"
	desc = "A simple sheathe of eastern style, designed to hold a tanto knife."
	icon_state = "kazscabdagger"
	item_state = "kazscabdagger"
	force = DAMAGE_KNIFE - 7
	throwforce = DAMAGE_KNIFE - 7
	wdefense = MEDIOCRE_PARRY
	wbalance = HARD_TO_DODGE
	wlength = WLENGTH_SHORT
	w_class = WEIGHT_CLASS_SMALL
	slot_flags = ITEM_SLOT_HIP|ITEM_SLOT_BACK|ITEM_SLOT_WRISTS|ITEM_SLOT_NECK
	associated_skill = /datum/attribute/skill/combat/knives
	sewrepair = /datum/attribute/skill/craft/tanning/patching
	salvage_amount = 1
	salvage_result = /obj/item/natural/hide/cured
	dyeable = TRUE
	sellprice = 10
	experimental_onback = FALSE
	experimental_onhip = FALSE

	grid_width = 32
	grid_height = 64
	item_weight = 80 GRAMS

/obj/item/weapon/scabbard/blackmeadow_dagger/apply_components()
	. = ..()
	AddComponent(/datum/component/storage/concrete/scabbard/blackmeadow_dagger)
