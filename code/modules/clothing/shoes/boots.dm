/obj/item/clothing/shoes/boots
	name = "boots"
	desc = "Boots."
	gender = PLURAL
	icon_state = "blackboots"
	item_state = "blackboots"
	armor_type = /datum/armor/boots
	sellprice = 10
	max_integrity = INTEGRITY_OLD_STANDARD
	wetable = FALSE
	abstract_type = /obj/item/clothing/shoes/boots
	sewrepair = /datum/attribute/skill/craft/tanning/patching
	salvage_result = /obj/item/natural/hide/cured
	salvage_amount = 1
	fiber_salvage = FALSE

/obj/item/clothing/shoes/boots/darkboots
	name = "dark boots"
	//dropshrink = 0.75
	color = "#d5c2aa"
	desc = "Boots made out of darker materials. Offers light protection against melee attacks."
	icon_state = "blackboots"
	item_state = "blackboots"
	sewrepair = /datum/attribute/skill/craft/tanning/patching
	max_integrity = INTEGRITY_OLD_STANDARD
	wetable = FALSE

/obj/item/clothing/shoes/boots/armor
	name = "plated boots"
	desc = "Armored boots made from steel offering heavy protection against both melee and ranged attacks."
	body_parts_covered = FEET
	icon_state = "armorboots"
	item_state = "armorboots"
	prevent_crits = list(BCLASS_LASHING, BCLASS_BITE, BCLASS_CUT, BCLASS_CHOP, BCLASS_BLUNT, BCLASS_TWIST)
	color = null
	blocksound = PLATEHIT
	armor_type = /datum/armor/boots/plate
	max_integrity = INTEGRITY_OLD_STRONGEST
	armor_class = AC_HEAVY
	clothing_flags = CANT_SLEEP_IN
	anvilrepair = /datum/attribute/skill/craft/armor_repair
	resistance_flags = FIRE_PROOF
	pickup_sound = "rustle"
	equip_sound = 'sound/foley/equip/equip_armor_plate.ogg'
	drop_sound = 'sound/foley/dropsound/armor_drop.ogg'
	break_sound = 'sound/foley/breaksound.ogg'
	sellprice = 25
	item_weight = 2.1 KILOGRAMS

	material_category = ARMOR_MAT_PLATE
	smeltresult = null
	melting_material = /datum/material/steel
	melt_amount = 100

/obj/item/clothing/shoes/boots/armor/gold
	name = "golden greaves"
	desc = "Resplendant sabatons of pure gold, adorned with angled greaves that proudly bare the holy sigil. Its besilked cuffs have remained surprisingly bereft of debris - not even a sprig of lint remains to be criticized."
	icon_state = "goldgreaves"
	item_state = "goldgreaves"
	body_parts_covered = FEET | LEGS
	armor_class = AC_HEAVY //Ceremonial. Heavy is the head that bares the burden.
	anvilrepair = null
	melting_material = /datum/material/gold
	grid_height = 96
	grid_width = 96
	sellprice = 200

/obj/item/clothing/shoes/boots/armor/gold/king
	name = "royal golden greaves"
	sellprice = 300

/obj/item/clothing/shoes/boots/armor/bronze
	name = "bronze greaves"
	desc = "Padded sabatons of bronze, tightly strapped together and padded with hide from a fearsome beaste. The sandals clack about, yet they do not feel obstructive; if anything, you've never felt more agile while beplated."
	icon_state = "bronzegreaves"
	body_parts_covered = FEET | LEGS
	melting_material = /datum/material/bronze

/obj/item/clothing/shoes/boots/armor/light
	name = "light plate boots"
	icon_state = "soldierboots"
	item_state = "soldierboots"
	desc = "Lightly armored boots made from iron offering protection against both melee and ranged attacks."
	armor_type = /datum/armor/boots/brigandine
	max_integrity = INTEGRITY_OLD_STRONG + 50
	armor_class = AC_MEDIUM
	sellprice = 20
	item_weight = 1.4 KILOGRAMS
	melting_material = /datum/material/iron

/obj/item/clothing/shoes/boots/armor/ironmaille
	name = "chainmail boots"
	icon_state = "mailleboots"
	item_state = "mailleboots"
	desc = "Chainmail boots made from iron and cured leather, they offer a good protection for their cheap cost."
	armor_type = /datum/armor/boots/maille/iron
	max_integrity = 200 //meant to be weaker than iron plated boots, better options are out there waiting at the smith
	armor_class = AC_LIGHT
	sellprice = VALUE_IRON_ARMOR
	item_weight = 1 KILOGRAMS
	melting_material = /datum/material/iron // we get one bar per two pieces of the item recovered and smelted
	melt_amount = 50

/obj/item/clothing/shoes/boots/armor/light/rust
	name = "rusted light plate boots"
	desc = "Rusted armored boots made from iron offering protection against both melee and ranged attacks. They smell stained of blood and urine."
	icon_state = "rustboots"
	icon = 'icons/roguetown/clothing/special/rust_armor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/rust_armor.dmi'
	sleeved = 'icons/roguetown/clothing/special/onmob/rust_armor.dmi'
	melting_material = /datum/material/iron
	sellprice = VALUE_IRON_ARMOR/2
	armor_type = /datum/armor/boots/plate/bad
	max_integrity = INTEGRITY_OLD_STANDARD

/obj/item/clothing/shoes/boots/armor/blkknight
	name = "blacksteel boots"
	desc = "Boots forged from blacksteel, light yet strong, perfect for a fearless stride."
	icon_state = "bkboots"
	icon = 'icons/roguetown/clothing/special/blkknight.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/blkknight.dmi'
	sleeved = 'icons/roguetown/clothing/special/onmob/blkknight.dmi'
	anvilrepair = /datum/attribute/skill/craft/blacksmithing
	melting_material = /datum/material/blacksteel
	armor_class = AC_MEDIUM
	armor_type = /datum/armor/boots/plate/good
	item_weight = 2.1 KILOGRAMS
	sellprice = VALUE_SILVER_ITEM * 2
	max_integrity = INTEGRITY_OLD_BLACKSTEEL

/obj/item/clothing/shoes/boots/leather
	name = "leather boots"
	//dropshrink = 0.75
	desc = "Boots made out of sturdy leather. Providing light protection against melee attacks."
	prevent_crits = list(BCLASS_LASHING, BCLASS_BITE, BCLASS_TWIST)
	gender = PLURAL
	icon_state = "leatherboots"
	item_state = "leatherboots"
	armor_type = /datum/armor/boots/leather
	resistance_flags = FLAMMABLE
	sellprice = 10
	salvage_result = /obj/item/natural/hide/cured
	salvage_amount = 1
	item_weight = 1.4 KILOGRAMS
	max_integrity = INTEGRITY_OLD_STANDARD
	wetable = FALSE

//THE ARMOUR VALUES OF ADVANCED AND MASTERWORK BOOTS ARE INTENDED
//KEEP THIS IN MIND

/obj/item/clothing/shoes/boots/hunter
	name = "hunting boots"
	desc = "These boots arent for those sitting on cushioned chairs, or prissy nobles. No, these are for the true explorer, the wilds tamer, the truth seeker. And like any good explorer, this pair of boots comes with a hidden suprise, for those trying to hide a small blade."
	icon_state = "hunterboots"
	item_state = "hunterboots"
	max_integrity = INTEGRITY_OLD_STRONG
	prevent_crits = ALL_EXCEPT_CHOP_AND_STAB
	armor_type = /datum/armor/boots/leather/hunter
	min_cold_protection_temperature = -15
	wetable = FALSE
	sewrepair = /datum/attribute/skill/craft/tanning/patching
	dyeable = TRUE
	salvage_result = /obj/item/natural/hide/cured
	salvage_amount = 2
	item_weight = 2 KILOGRAMS

/obj/item/clothing/shoes/boots/hunter/apply_components()
	. = ..()
	AddComponent(/datum/component/storage/concrete/boots)

/obj/item/clothing/shoes/boots/hunter/masterwork
	name = "masterwork hunting boots"
	desc = "These 'boots'- A masterfully crafted tool for any aspiring wildsmen- are for those trekking out, hunting a wild beast through miles of thick woods, and then dragging your kill back with a stoic certainty. Strong, durable, unrelenting, just like how psydon intended!"
	icon_state = "hunterboots"
	item_state = "hunterboots"
	max_integrity = INTEGRITY_OLD_STRONG + 100
	prevent_crits = ALL_EXCEPT_STAB
	armor_type = /datum/armor/boots/leather/master

/obj/item/clothing/shoes/boots/hunter/masterwork/Initialize()
	. = ..()
	filters += filter(type="drop_shadow", x=0, y=0, size=0.5, offset=1, color=rgb(218, 165, 32))

/obj/item/clothing/shoes/boots/leather/advanced
	name = "hardened leather boots"
	desc = "Sturdy, durable, flexible. A marvel of the dark ages that exists solely to protect your toes."
	max_integrity = INTEGRITY_OLD_STRONG
	prevent_crits = ALL_EXCEPT_CHOP_AND_STAB
	armor_type = /datum/armor/boots/leather/advanced
	wetable = FALSE

/obj/item/clothing/shoes/boots/leather/advanced/watch
	name = "marching boots"
	color = "#d5c2aa"
	desc = "These boots are reinforced with iron padding, designed not just for protection but for presence, announcing the approach of the soldiers long before they're seen."
	icon_state = "blackboots"
	item_state = "blackboots"
	wetable = FALSE

/obj/item/clothing/shoes/boots/leather/advanced/watch/Initialize()
	. = ..()
	AddComponent(/datum/component/squeak, custom_sounds = list(SFX_WATCH_BOOT_STEP))

/obj/item/clothing/shoes/boots/leather/masterwork
	name = "masterwork leather boots"
	desc = "These boots are a craftsmanship marvel. Made with the finest leather. Strong, nimble, reliable."
	max_integrity = INTEGRITY_OLD_STRONG + 100
	prevent_crits = ALL_EXCEPT_STAB
	armor_type = /datum/armor/boots/leather/master
	wetable = FALSE

/obj/item/clothing/shoes/boots/leather/masterwork/Initialize()
	. = ..()
	filters += filter(type="drop_shadow", x=0, y=0, size=0.5, offset=1, color=rgb(218, 165, 32))

/obj/item/clothing/shoes/boots/furboots
	name = "fur boots"
	desc = "Leather boots lined with fur."
	gender = PLURAL
	icon_state = "furlinedboots"
	item_state = "furlinedboots"
	sewrepair = /datum/attribute/skill/craft/tanning/patching
	dyeable = TRUE
	armor_type = /datum/armor/boots/leather/fur
	salvage_result = /obj/item/natural/fur
	salvage_amount = 1
	item_weight = 0.9 KILOGRAMS
	min_cold_protection_temperature = -20
	wetable = FALSE

/obj/item/clothing/shoes/boots/furboots/advanced
	name = "hardened fur boots"
	desc = "Boots lined with fur, and protected with hardened, expertly tanned leather."
	max_integrity = INTEGRITY_OLD_STRONG
	prevent_crits = ALL_EXCEPT_CHOP_AND_STAB
	armor_type = /datum/armor/boots/leather/advanced

/obj/item/clothing/shoes/boots/furboots/masterwork
	name = "masterwork fur boots"
	desc = "Boots lined with thick fur, and protected with hardened, masterfully tanned leather made by only the best."
	max_integrity = INTEGRITY_OLD_STRONG + 100
	prevent_crits = ALL_EXCEPT_STAB
	armor_type = /datum/armor/boots/leather/master

/obj/item/clothing/shoes/boots/furboots/masterwork/Initialize()
	. = ..()
	filters += filter(type="drop_shadow", x=0, y=0, size=0.5, offset=1, color=rgb(218, 165, 32))

/obj/item/clothing/shoes/boots/furlinedanklets
	name = "fur lined anklets"
	desc = "Leather anklets lined with fur, foot remains bare."
	gender = PLURAL
	icon_state = "furlinedanklets"
	item_state = "furlinedanklets"
	sewrepair = /datum/attribute/skill/craft/tanning/patching
	dyeable = TRUE
	armor_type = /datum/armor/boots/leather/fur
	is_barefoot = TRUE
	salvage_amount = 1
	salvage_result = /obj/item/natural/fur
	min_cold_protection_temperature = -20

/obj/item/clothing/shoes/boots/clothlinedanklets
	name = "cloth lined anklets"
	desc = "Cloth anklets lined with fibers, foot remains bare."
	gender = PLURAL
	icon_state = "clothlinedanklets"
	item_state = "furlinedanklets"
	is_barefoot = TRUE
	sewrepair = /datum/attribute/skill/misc/sewing/mending
	dyeable = TRUE
	armor_type = /datum/armor/boots/anklet/cloth //Thinks its fair for a piece of cloth and fiber.
	salvage_result = /obj/item/natural/cloth
	salvage_amount = 1
	item_weight = 125 GRAMS

/obj/item/clothing/shoes/boots/footbandages
	name = "bandage footwraps"
	desc = "Thickly-woven bandages that've been wrapped around the feet. Doesn't do much for hurting others, but its better than going bare."
	icon_state = "footwraps"
	item_state = "footwraps"
	is_barefoot = TRUE
	prevent_crits = list(BCLASS_CUT, BCLASS_STAB, BCLASS_BLUNT)
	sewrepair = /datum/attribute/skill/misc/sewing/mending
	dyeable = TRUE
	resistance_flags = FIRE_PROOF
	blade_dulling = DULLING_BASHCHOP
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	armor_type = /datum/armor/boots/leather
	body_parts_covered = FEET | LEGS
	salvage_result = /obj/item/natural/cloth
	salvage_amount = 1
	item_weight = 225 GRAMS

/obj/item/clothing/shoes/boots/armor/silver
	name = "silver boots"
	desc = "Finely forged boots made out of silver."
	icon_state = "silverboots"
	armor_type = /datum/armor/boots/plate/silver
	melting_material = /datum/material/silver
	item_weight = 3.4 KILOGRAMS
	sellprice = VALUE_SILVER_ITEM

/obj/item/clothing/shoes/boots/armor/silver/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/silver)

//............... Evil Boots ............... //
/obj/item/clothing/shoes/boots/armor/inhumen
	name = "BASE INHUMEN BOOTS"
	abstract_type = /obj/item/clothing/shoes/boots/armor/inhumen
	misc_flags = CRAFTING_TEST_EXCLUDE
	icon = 'icons/roguetown/clothing/special/evilarmor.dmi'
	icon_state = "zizoboots"
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/evilarmor.dmi'
	sleeved = 'icons/roguetown/clothing/special/onmob/evilarmor.dmi'
	sellprice = 0 // Incredibly evil armor, this should be burnt, nobody wants this

/obj/item/clothing/shoes/boots/armor/inhumen/Initialize()
	. = ..()
	AddComponent(/datum/component/squeak, custom_sounds = list(SFX_EVIL_BOOT_STEP))

/obj/item/clothing/shoes/boots/armor/inhumen/zizo
	name = "avantyne boots"
	desc = "Plate boots. Called forth from the edge of what should be known. In Her name."
	icon_state = "zizoboots"
	item_state = "zizoboots"
	melting_material = /datum/material/avantyne
	melt_amount = 100
	max_integrity = INTEGRITY_OLD_STRONGEST * INTEGRITY_MOD_AVANTYNE

/obj/item/clothing/shoes/boots/armor/inhumen/matthios
	name = "gilded boots"
	desc = "Plate boots. A door kicked in, treasures to behold inside."
	icon_state = "matthiosboots"
	item_state = "matthiosboots"
	examine_highlight_type = /datum/examine_highlight/heresy_alarming/matthios

// variant with no armor, just drip.
/obj/item/clothing/shoes/boots/armor/inhumen/matthios/lord
	name = "lordly boots"
	desc = "Boots terribly befitting of that of a tyrannical lord. Has a fake metal veneer to strike fear into the hearts of peasants."
	armor_type = /datum/armor/none

/obj/item/clothing/shoes/boots/armor/inhumen/graggar
	name = "vicious boots"
	desc = "A menacing pair of plate boots, caked in blood and brain matter. Known for crushing skulls."
	icon_state = "graggarplateboots"
	item_state = "graggarplateboots"
	examine_highlight_type = /datum/examine_highlight/heresy_alarming/graggar

/obj/item/clothing/shoes/boots/armor/inhumen/baotha
	name = "saccharine boots"
	desc = "A tantalizing pair of plate boots, you almost feel like you can't take them off..."
	icon_state = "baothaboots"
	item_state = "baothaboots"
	smeltresult = /obj/item/ingot/component/baotha
	examine_highlight_type = /datum/examine_highlight/heresy_alarming/baotha


//.............. Gronn Boots .................//

/obj/item/clothing/shoes/boots/armor/gronn
	name = "osslandic iron boots"
	desc = "Thick iron boots, tied with a leather cord; protective and sturdy. \
			Osslandic legend tells of a great warrior who fought for aeons until a hero speared him through the foot. \
			The Northmen have since followed through by protecting their feet heavily."
	icon_state = "gronnplateboots"
	item_state = "gronnplateboots"
	icon = 'icons/roguetown/clothing/special/gronn.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/gronn.dmi'
	sleeved = 'icons/roguetown/clothing/special/onmob/gronn.dmi'


/obj/item/clothing/shoes/boots/leather/blackmeadow
	name = "armored sandals"
	desc = "Leather sandals, with steel ankle-protectors and socks of sturdy cloth."
	icon_state = "kazengunboots"
	item_state = "kazengunboots"
	detail_tag = "_detail"
	detail_color = CLOTHING_WHITE

/obj/item/clothing/shoes/boots/leather/blackmeadow/attack_hand_secondary(mob/user, list/modifiers)
	. = ..()
	var/choice = tgui_input_list(user, "Choose a color.", "Uniform colors", GLOB.noble_dyes)
	if(!choice)
		return
	detail_color = GLOB.noble_dyes[choice]
	update_appearance(UPDATE_ICON)

/obj/item/clothing/shoes/boots/fencer
	name = "fencing boots"
	desc = "Lightweight leather boots designed for fencing, they'll help keep your balance perfect in combat."
	icon_state = "freiboots"
	item_state = "freiboots"


/obj/item/clothing/shoes/boots/rosa
	name = "ivory shoes"
	desc = "Finely crafted shoes from Wintermare, typically worn by their nobility."
	icon_state = "rosashoes1"
	icon = 'icons/roguetown/clothing/special/rosewood.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/rosewood.dmi'
	sleeved = 'icons/roguetown/clothing/special/onmob/rosewood.dmi'

/obj/item/clothing/shoes/boots/rosa/two
	name = "scarlet shoes"
	icon_state = "rosashoes2"

/obj/item/clothing/shoes/boots/rosa/three
	name = "velvet shoes"
	icon_state = "rosashoes3"

/obj/item/clothing/shoes/boots/rosa/four
	name = "obsidian shoes"
	icon_state = "rosashoes4"

/obj/item/clothing/shoes/boots/rosa/five
	name = "sable shoes"
	icon_state = "rosashoes5"

/obj/item/clothing/shoes/boots/rosa/six
	name = "maroon shoes"
	icon_state = "rosashoes6"

/obj/item/clothing/shoes/boots/rosa/seven
	name = "regal shoes"
	icon_state = "rosashoes7"

/obj/item/clothing/shoes/boots/rosa/eight
	name = "courtly shoes"
	icon_state = "rosashoes8"

/obj/item/clothing/shoes/boots/rosa/nine
	name = "royal shoes"
	icon_state = "rosashoes9"

/obj/item/clothing/shoes/boots/rosa/ten
	name = "stately shoes"
	icon_state = "rosashoes10"

/obj/item/clothing/shoes/boots/winter
    name = "winter boots"
    desc = "A warm, fur covered pair of boots to keep out the cold and keep all your toes."
    gender = PLURAL
    dyeable = TRUE
    icon_state = "winter_boots"
    item_state = "winter_boots"
    detail_tag = "_detail"
    detail_color = "#FFFFFF"
    armor_type = /datum/armor/weak
    salvage_result = /obj/item/natural/fur
    salvage_amount = 1
    wetable = TRUE
