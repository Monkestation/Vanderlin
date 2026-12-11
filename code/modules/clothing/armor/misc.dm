//..................................................................................................................................
/*---------------\
|			 	 |
|  Light Armor	 |
|			 	 |
\---------------*/

/*-------------\
| Padded Armor |	- Cloth based
\-------------*/
//................ Corset.................... //
/obj/item/clothing/armor/corset
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	name = "corset"
	desc = "A leather binding to constrict one's figure... and lungs."
	icon_state = "corset"
	armor_type = /datum/armor/padded/bad
	body_parts_covered = COVERAGE_VEST
	blocksound = SOFTHIT
	item_weight = 230 GRAMS

//................ Amazon chainkini ............... //
/obj/item/clothing/armor/amazon_chainkini
	name = "amazonian armor"
	desc = "Fur skirt and maille chest holder, it doesn't cover very much."
	icon_state = "chainkini"
	item_state = "chainkini"
	allowed_sex = list(FEMALE)
	sewrepair = /datum/attribute/skill/craft/tanning/patching
	salvage_amount = 1
	salvage_result = /obj/item/natural/fur
	dyeable = TRUE
	smeltresult = /obj/item/ingot/iron
	sellprice = VALUE_IRON_ARMOR_UNUSUAL
	// It looks better without these
	flags_inv = HIDEUNDIES
	armor_class = AC_LIGHT
	armor_type = /datum/armor/leather/good
	body_parts_covered = COVERAGE_TORSO
	prevent_crits = ALL_EXCEPT_BLUNT
	item_weight = 3.2 KILOGRAMS
	min_cold_protection_temperature = 5 //this is like fur but also its a fucking bikini like???

	material_category = ARMOR_MAT_CHAINMAIL

//................ Brigandine ............... //
/obj/item/clothing/armor/brigandine
	name = "brigandine"
	desc = "A coat with plates concealed inside an exterior fabric. Protects the user from melee impacts and also ranged attacks to an extent."
	icon_state = "brigandine"
	blocksound = SOFTHIT
	equip_delay_self = 4 SECONDS
	unequip_delay_self = 4 SECONDS
	anvilrepair = /datum/attribute/skill/craft/armor_repair
	melt_amount = 75
	melting_material = /datum/material/steel
	sellprice = VALUE_BRIGANDINE
	clothing_flags = CANT_SLEEP_IN

	armor_class = AC_HEAVY
	armor_type = /datum/armor/brigandine
	body_parts_covered = COVERAGE_ALL_BUT_LEGS
	max_integrity = INTEGRITY_OLD_STRONGEST
	prevent_crits = ALL_EXCEPT_BLUNT
	item_weight = 8 KILOGRAMS
	stand_speed_reduction = 1.15

/obj/item/clothing/armor/brigandine/Initialize()
	. = ..()
	AddComponent(/datum/component/item_equipped_movement_rustle, custom_sounds = /datum/sound_effect/plate_coat_step)

/obj/item/clothing/armor/brigandine/haraate
	name = "hansimhae cuirass"
	desc = "A more common form of Blackmeadow armor, consisting of several interlocking plates of blacksteel-coated steel. Much cheaper than a full set of armor, these are commonly seen on militia forces and standing armies alike."
	icon_state = "kazengunmedium"
	boobed = FALSE
	item_state = "kazengunmedium"
	detail_tag = "_detail"
	color = "#FFFFFF"
	detail_color = "#FFFFFF"
	sleeved = 'icons/roguetown/clothing/onmob/helpers/sleeves_armor.dmi'
	detail_tag = "_detail"

/obj/item/clothing/armor/brigandine/haraate/attack_hand_secondary(mob/user, list/modifiers)
	. = ..()
	var/choice = tgui_input_list(user, "Choose a color.", "Uniform colors", GLOB.noble_dyes)
	if(!choice)
		return
	detail_color = GLOB.noble_dyes[choice]
	update_appearance(UPDATE_ICON)

//................ Abyssal Robe ............... //
/obj/item/clothing/armor/brigandine/abyssor // This is only a brigandine subtype for balance reasons, it should be a cuirass variant.
	name = "abyssal robe"
	desc = "A bronze cuirass, its surface etched with swirling wave motifs. Beneath the armor hangs a flowing robe of deep blue cloth, reminiscent of the sea's endless depths. Salt has dulled its shine, but it still carries the dignity of those who serve Abyssor."
	icon_state = "abyssal_robe"
	item_state = "abyssal_robe"
	smeltresult = /obj/item/ingot/bronze
	melting_material = /datum/material/bronze

/obj/item/clothing/armor/brigandine/abyssor/Initialize()
	. = ..()
	AddComponent(/datum/component/item_equipped_movement_rustle, custom_sounds = /datum/sound_effect/plate_coat_step)

/obj/item/clothing/armor/brigandine/captain
	name = "captain's brigandine"
	desc = "A coat with plates specifically tailored and forged for the captain of Vanderlin."
	icon_state = "capplate"
	icon = 'icons/roguetown/clothing/special/captain.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/captain.dmi'
	sleeved = 'icons/roguetown/clothing/special/onmob/captain.dmi'
	detail_tag = "_detail"
	detail_color = CLOTHING_BERRY_BLUE
	blocksound = SOFTHIT
	equip_delay_self = 4 SECONDS
	unequip_delay_self = 4 SECONDS
	anvilrepair = /datum/attribute/skill/craft/armor_repair
	melt_amount = 75
	melting_material = /datum/material/steel
	sellprice = VALUE_BRIGANDINE
	clothing_flags = CANT_SLEEP_IN
	armor_class = AC_HEAVY
	armor_type = /datum/armor/plate/bad
	body_parts_covered = COVERAGE_ALL_BUT_LEGS
	max_integrity = INTEGRITY_OLD_STRONGEST
	prevent_crits = ALL_EXCEPT_BLUNT
	uses_lord_coloring = LORD_PRIMARY
	stand_speed_reduction = 1.15

/obj/item/clothing/armor/brigandine/captain/Initialize()
	. = ..()
	AddComponent(/datum/component/item_equipped_movement_rustle, custom_sounds = /datum/sound_effect/plate_coat_step)

//................ Coat of Plate ............... //
/obj/item/clothing/armor/brigandine/coatplates
	name = "coat of plates"
	desc = "A Zalad leather coat with steel scales woven with miniscule threads of adamantine, \
			ensuring the wearer an optimal defence with forgiving breathability and mobility."
	icon_state = "coat_of_plates"
	blocksound = PLATEHIT
	sellprice = VALUE_SNOWFLAKE_STEEL
	armor_type = /datum/armor/plate/bad
	// add armor plate bad from defines
	stand_speed_reduction = 1.05

	max_integrity = INTEGRITY_OLD_STRONG

/obj/item/clothing/armor/brigandine/light
	name = "lightweight brigandine"
	desc = "A light riveted coat with plates concealed inside an exterior fabric. Susceptible to daggers being shoved into your ribs."
	icon_state = "light_brigandine"
	body_parts_covered = COVERAGE_TORSO
	max_integrity = ARMOR_INT_CHEST_PLATE_BRIGANDINE
	melting_material = /datum/material/iron
	melt_amount = 100
	armor_class = AC_LIGHT //steel version of the studded leather armor now
	w_class = WEIGHT_CLASS_BULKY
	prevent_crits = ALL_EXCEPT_STAB
	item_weight = 3.95 KILOGRAMS

/obj/item/clothing/armor/plate/bronze
	name = "bronze cuirass"
	desc = "A chiseled breastplate of bronze, further padded with hide to comfort its championing bod. The plates have been carefully forged to mimic the statuesque physiques of Psydonia's ancient heroes. Wearing it bolsters you with determination."
	body_parts_covered = CHEST | VITALS | LEGS
	icon_state = "bronzecuirass"
	armor_type = /datum/armor/brigandine
	melt_amount = 150
	melting_material = /datum/material/bronze
	max_integrity = ARMOR_INT_CHEST_MEDIUM_SCALE
	armor_class = AC_MEDIUM
	boobed = FALSE

/obj/item/clothing/armor/plate/bronze/light
	name = "bronze cardiophylax"
	desc = "A thick bronze plate, meticulously sculpted to fit its wearer's physique and guard their heart from all that'd seek to strike it. Unfortunately, it does little to riposte more emotional blows."
	icon_state = "bronzeprotector"
	item_state = "bronzeprotector"
	body_parts_covered = CHEST | VITALS
	max_integrity = ARMOR_INT_CHEST_MEDIUM_SCALE //250 INT, or a little above Iron - and +100 INT over the Copper variant.
	armor_class = AC_LIGHT
	armor_type = /datum/armor/brigandine
	melt_amount = 100
