/obj/item/reagent_containers/glass/cup
	name = "metal cup"
	desc = "An iron cup, its rim gnawed-upon and grimey."
	icon = 'icons/roguetown/items/cooking.dmi'
	icon_state = "cup_iron"
	lefthand_file = 'icons/roguetown/onmob/lefthand.dmi'
	righthand_file = 'icons/roguetown/onmob/righthand.dmi'
	experimental_inhand = FALSE
	fill_icon_thresholds = list(0)
	reagent_flags = TRANSFERABLE | AMOUNT_VISIBLE
	force = 5
	throwforce = 10
	amount_per_transfer_from_this = 6
	possible_transfer_amounts = list(6)
	dropshrink = 0.75
	w_class = WEIGHT_CLASS_NORMAL
	volume = 25
	obj_flags = CAN_BE_HIT
	sellprice = 1
	drinksounds = list('sound/items/drink_cup (1).ogg','sound/items/drink_cup (2).ogg','sound/items/drink_cup (3).ogg','sound/items/drink_cup (4).ogg','sound/items/drink_cup (5).ogg')
	fillsounds = list('sound/items/fillcup.ogg')
	gripped_intents = list(INTENT_POUR)
	item_weight = 150 GRAMS

/obj/item/reagent_containers/glass/cup/Initialize(mapload, vol)
	. = ..()
	AddComponent(/datum/component/storage/concrete/grid/cup)

/obj/item/reagent_containers/glass/cup/wooden
	name = "wooden cup"
	desc = "A wooden cup that has seen its fair share of use and barfights."
	icon_state = "cup_wooden"
	resistance_flags = FLAMMABLE
	grid_height = 32
	drop_sound = 'sound/foley/dropsound/wooden_drop.ogg'
	metalizer_result = /obj/item/reagent_containers/glass/cup
	item_weight = 80 GRAMS

/obj/item/reagent_containers/glass/cup/steel
	name = "goblet"
	desc = "A steel goblet that bears a few dents from previous scuffles."
	icon_state = "cup_steel"
	sellprice = 10
	item_weight = 180 GRAMS

/obj/item/reagent_containers/glass/cup/silver
	name = "silver goblet"
	desc = "A silver goblet, its surface adorned with intricate carvings and runes."
	icon_state = "cup_silver"
	dropshrink = 0.65
	sellprice = 30
	last_used = 0
	item_weight = 160 GRAMS

/obj/item/reagent_containers/glass/cup/silver/Initialize(mapload, vol)
	. = ..()
	enchant(/datum/enchantment/on_hit/silver)

/obj/item/reagent_containers/glass/cup/golden
	name = "golden goblet"
	desc = "A golden gilded goblet which gleams pathetically despite its illustrious metal."
	icon_state = "cup_golden"
	dropshrink = 0.65
	sellprice = 50
	item_weight = 200 GRAMS

/obj/item/reagent_containers/glass/cup/skull
	name = "skull goblet"
	desc = "The hollow eye sockets tell you of forgotten, dark rituals."
	icon_state = "cup_skull"
	dropshrink = 0.8
	item_weight = 120 GRAMS

/obj/item/reagent_containers/glass/cup/teacup
	name = "teacup"
	desc = "A fancy tea cup made out of ceramic. Used to serve tea."
	icon_state = "teacup"
	volume = 25
	dropshrink = 0.7
	fill_icon_state = "teacup"
	sellprice = 10
	item_weight = 100 GRAMS

/obj/item/reagent_containers/glass/cup/teacup/fancy
	name = "fancy teacup"
	desc = "A fancy tea cup made out of ceramic, decorated with an ornate glaze. Used to serve tea."
	icon_state = "teacup_fancy"
	sellprice = 20

/obj/item/reagent_containers/glass/cup/jade
	name = "joapstone cup"
	desc = "A simple cup carved out of joapstone."
	dropshrink = null
	icon_state = "cup_jade"
	fill_icon_state = "fancycup"
	sellprice = 55
	item_weight = 250 GRAMS

/obj/item/reagent_containers/glass/cup/turq
	name = "ceruleabaster cup"
	desc = "A simple cup carved out of ceruleabaster."
	dropshrink = null
	icon_state = "cup_turq"
	fill_icon_state = "fancycup"
	sellprice = 80
	item_weight = 230 GRAMS

/obj/item/reagent_containers/glass/cup/amber
	name = "petriamber cup"
	desc = "A simple cup carved out of petriamber."
	dropshrink = null
	icon_state = "cup_amber"
	fill_icon_state = "fancycup"
	sellprice = 55
	item_weight = 80 GRAMS

/obj/item/reagent_containers/glass/cup/coral
	name = "aoetal cup"
	desc = "A simple cup carved out of aoetal."
	dropshrink = null
	icon_state = "cup_coral"
	fill_icon_state = "fancycup"
	sellprice = 65
	item_weight = 200 GRAMS

/obj/item/reagent_containers/glass/cup/onyxa
	name = "onyxa cup"
	desc = "A simple cup carved out of onyxa."
	dropshrink = null
	icon_state = "cup_onyxa"
	fill_icon_state = "fancycup"
	sellprice = 35
	item_weight = 150 GRAMS

/obj/item/reagent_containers/glass/cup/shell
	name = "shell cup"
	desc = "A simple cup carved out of shell."
	dropshrink = null
	icon_state = "cup_shell"
	fill_icon_state = "fancycup"
	sellprice = 15
	item_weight = 100 GRAMS

/obj/item/reagent_containers/glass/cup/opal
	name = "opaloise cup"
	desc = "A simple cup carved out of opaloise."
	dropshrink = null
	icon_state = "cup_opal"
	fill_icon_state = "fancycup"
	sellprice = 85
	item_weight = 180 GRAMS

/obj/item/reagent_containers/glass/cup/rose
	name = "rosellusk cup"
	desc = "A simple cup carved out of rosellusk."
	dropshrink = null
	icon_state = "cup_rose"
	fill_icon_state = "fancycup"
	sellprice = 20
	item_weight = 120 GRAMS

/obj/item/reagent_containers/glass/cup/jadefancy
	name = "fancy joapstone cup"
	desc = "A fancy cup carved out of joapstone."
	dropshrink = null
	icon_state = "fancycup_jade"
	fill_icon_state = "fancycup"
	sellprice = 65
	item_weight = 250 GRAMS

/obj/item/reagent_containers/glass/cup/turqfancy
	name = "fancy ceruleabaster cup"
	desc = "A fancy cup carved out of ceruleabaster."
	dropshrink = null
	icon_state = "fancycup_turq"
	fill_icon_state = "fancycup"
	sellprice = 90
	item_weight = 230 GRAMS

/obj/item/reagent_containers/glass/cup/opalfancy
	name = "fancy opaloise cup"
	desc = "A fancy cup carved out of opaloise."
	dropshrink = null
	icon_state = "fancycup_opal"
	fill_icon_state = "fancycup"
	sellprice = 95
	item_weight = 180 GRAMS

/obj/item/reagent_containers/glass/cup/coralfancy
	name = "fancy aoetal cup"
	desc = "A fancy cup carved out of aoetal."
	dropshrink = null
	icon_state = "fancycup_coral"
	fill_icon_state = "fancycup"
	sellprice = 75
	item_weight = 200 GRAMS

/obj/item/reagent_containers/glass/cup/amberfancy
	name = "fancy petriamber cup"
	desc = "A fancy cup carved out of petriamber."
	dropshrink = null
	icon_state = "fancycup_amber"
	fill_icon_state = "fancycup"
	sellprice = 65
	item_weight = 80 GRAMS

/obj/item/reagent_containers/glass/cup/shellfancy
	name = "fancy shell cup"
	desc = "A fancy cup carved out of shell."
	dropshrink = null
	icon_state = "fancycup_shell"
	fill_icon_state = "fancycup"
	sellprice = 25
	item_weight = 100 GRAMS

/obj/item/reagent_containers/glass/cup/rosefancy
	name = "fancy rosellusk cup"
	desc = "A fancy cup carved out of rosellusk."
	dropshrink = null
	icon_state = "fancycup_rose"
	fill_icon_state = "fancycup"
	sellprice = 30
	item_weight = 120 GRAMS

/obj/item/reagent_containers/glass/cup/onyxafancy
	name = "fancy onyxa cup"
	desc = "A fancy cup carved out of onyxa."
	dropshrink = null
	icon_state = "fancycup_onyxa"
	fill_icon_state = "fancycup"
	sellprice = 45
	item_weight = 150 GRAMS

/obj/item/reagent_containers/glass/cup/cocaudo_husk
	name = "cocaudo husk"
	desc = "A hollowed out half of a cocaudo. It holds liquid."
	icon_state = "cocaudo_empty"
	dropshrink = 1
	fill_icon_state = "cocaudo_empty"
	grid_height = 32
	drop_sound = 'sound/foley/dropsound/wooden_drop.ogg'
	item_weight = 200 GRAMS

/obj/item/reagent_containers/glass/cup/clay
	name = "clay cup"
	desc = "A cup made from fired clay."
	icon = 'icons/obj/handmade/cup.dmi'
	icon_state = "world"
	dropshrink = 1
	sellprice = 5
	item_weight = 120 GRAMS

/obj/item/reagent_containers/glass/cup/clay/set_material_information()
	. = ..()
	name = "[LOWER_TEXT(initial(main_material.name))] clay cup"

/obj/item/reagent_containers/glass/cup/fancy_clay
	name = "fancy clay cup"
	desc = "A cup made from fired clay."
	icon = 'icons/obj/handmade/cup_fancy.dmi'
	icon_state = "world"
	dropshrink = 1
	item_weight = 130 GRAMS

/obj/item/reagent_containers/glass/cup/fancy_clay/set_material_information()
	. = ..()
	name = "[LOWER_TEXT(initial(main_material.name))] fancy clay cup"

/obj/item/reagent_containers/glass/cup/clay_mug
	name = "clay mug"
	desc = "A mug made from fired clay."
	icon = 'icons/obj/handmade/mug.dmi'
	icon_state = "world"
	dropshrink = 1
	item_weight = 150 GRAMS

/obj/item/reagent_containers/glass/cup/clay_mug/set_material_information()
	. = ..()
	name = "[LOWER_TEXT(initial(main_material.name))] clay mug"

// ----- Glassware -----

/obj/item/reagent_containers/glass/cup/glassware
	name = "glass cup"
	desc = "A fancy glass cup; the few scratches that are upon it tell grand tales of lies and betrayal. It tends to break easily..."
	icon = 'icons/roguetown/items/glass_reagent_container.dmi'
	icon_state = "clear_cup1"
	reagent_flags = OPENCONTAINER
	sellprice = VALUE_COMMON_GOODS * 2
	dropshrink = 1
	max_integrity = 5
	volume = 25
	fill_icon_thresholds = list(0, 10, 50, 100)
	grid_width = 32
	grid_height = 64
	item_weight = 80 GRAMS

/obj/item/reagent_containers/glass/cup/glassware/throw_impact(atom/hit_atom, datum/thrownthing/throwingdatum)
	. = ..()
	var/turf/location = get_turf(src)
	playsound(location, /datum/sound_effect/glassbreak, 100, TRUE)
	new /obj/effect/decal/cleanable/debris/glass (location)
	var/obj/item/natural/glass/shard/bottleshard = new(location)
	bottleshard.pixel_x = bottleshard.base_pixel_x + rand(-6,6)
	bottleshard.pixel_y = bottleshard.base_pixel_y + rand(-6,6)
	// If someone got hit- wound them with the glass shard
	if(ishuman(hit_atom))
		var/mob/living/carbon/victim = hit_atom
		var/mob/thrown_by = thrownby?.resolve()
		var/obj/item/bodypart/affecting = victim.get_bodypart(check_zone(thrown_by.zone_selected))
		if(!affecting)
			affecting = victim.get_bodypart(pickweight(list(BODY_ZONE_HEAD = 1, BODY_ZONE_CHEST = 1, BODY_ZONE_L_ARM = 4, BODY_ZONE_R_ARM = 4, BODY_ZONE_L_LEG = 4, BODY_ZONE_R_LEG = 4)))
		affecting.add_embedded_object(bottleshard)
		if(prob(50))
			affecting.try_crit(pickweight(list(BCLASS_STAB = 1, BCLASS_PICK = 2, BCLASS_CUT = 5)), 85) // Bottles are quite expensive and not very many people can make them- they're also made of glass...
	qdel(src)

/obj/item/reagent_containers/glass/cup/glassware/shotglass
	name = "shot glass"
	desc = "A fancy shot glass; the few scratches that are upon it tell grand tales of lies and betrayal. It tends to break easily..."
	icon_state = "clear_shotglass1"
	sellprice = VALUE_COMMON_GOODS * 1.5
	volume = 5 //You drink 5 units at a time, now its an ACTUAL shot.
	grid_height = 32
	item_weight = 40 GRAMS

/obj/item/reagent_containers/glass/cup/glassware/wineglass
	name = "wine glass"
	desc = "A fancy wine glass; the few scratches that are upon it tell grand tales of lies and betrayal. It tends to break easily..."
	icon_state = "clear_wineglass1"
	item_weight = 60 GRAMS
