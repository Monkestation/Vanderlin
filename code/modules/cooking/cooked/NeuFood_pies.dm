/* * * * * * * * * * * **
 *						*
 *		 NeuFood		*
 *		 (Pies)		 	*
 *						*
 * * * * * * * * * * * **/



/*	........   Pie making   ................ */
/obj/item/reagent_containers/food/snacks/foodbase/piebottom
	name = "pie bottom"
	desc = "The foundation of the fantastical."
	icon_state = "piebottom"
	w_class = WEIGHT_CLASS_NORMAL
	eat_effect = /datum/status_effect/debuff/uncookedfood
	dropshrink = 0.9
	nutrition = (BUTTERDOUGHSLICE_NUTRITION) * COOK_MOD
	foodtype = GRAIN | RAW
	item_weight = 300 GRAMS

/obj/item/reagent_containers/food/snacks/raw_pie
	name = "uncooked pie"
	desc = "The foundation of the fantastical."
	tastes = list("raw dough" = 1)
	icon_state = "pieuncooked"

	var/overlay_state = ""
	var/pie_roof = FALSE
	eat_effect = /datum/status_effect/debuff/uncookedfood
	nutrition = PIEDOUGH_NUTRITION
	item_weight = 400 GRAMS

/obj/item/reagent_containers/food/snacks/raw_pie/Initialize()
	. = ..()
	update_appearance(UPDATE_OVERLAYS)

/obj/item/reagent_containers/food/snacks/raw_pie/update_overlays()
	. = ..()
	var/mutable_appearance/MA = mutable_appearance(icon, "[overlay_state]3")
	MA.color = filling_color
	. +=  MA

	. += mutable_appearance(icon, "pieuncooked")
	if(pie_roof)
		. += mutable_appearance(icon, pie_roof)

/obj/item/reagent_containers/food/snacks/raw_pie/fish
	name = "uncooked fish pie"
	icon_state = "fishpie_raw"
	tastes = list("raw dough and gritty raw fish" = 1)
	filling_color = "#bb5a93"
	overlay_state = "fill_fish"
	nutrition = MEATPIE_NUTRITION

/obj/item/reagent_containers/food/snacks/raw_pie/pot_pie
	name = "uncooked pot pie"
	tastes = list("raw dough and what you hope is a raw egg" = 1)
	filling_color = "#9d8c3b"
	overlay_state = "fill_pot"
	nutrition = POTPIE_NUTRITION

/obj/item/reagent_containers/food/snacks/raw_pie/apple
	name = "uncooked apple pie"
	filling_color = "#eca48c"
	overlay_state = "fill_apple"
	tastes = list("raw dough and sliced apple" = 1)
	nutrition = FRUITPIE_NUTRITION

/obj/item/reagent_containers/food/snacks/raw_pie/pear
	name = "uncooked pear pie"
	tastes = list("raw dough and sliced pear" = 1)
	filling_color = "#edd28c"
	overlay_state = "fill_pear"
	nutrition = FRUITPIE_NUTRITION

/obj/item/reagent_containers/food/snacks/raw_pie/berry
	name = "uncooked berry pie"
	tastes = list("raw dough and mashed berries" = 1)
	filling_color = "#394da5"
	overlay_state = "fill_berry"
	nutrition = BERRYPIE_NUTRITION

/obj/item/reagent_containers/food/snacks/raw_pie/blackberry
	name = "uncooked blackberry pie"
	tastes = list("raw dough and a cold tart goo" = 1)
	filling_color = "#141d42"
	overlay_state = "fill_blackberry"
	nutrition = FRUITPIE_NUTRITION

/obj/item/reagent_containers/food/snacks/raw_pie/raspberry
	name = "uncooked raspberry pie"
	tastes = list("raw dough and a cold sour goo" = 1)
	filling_color = "#750b26"
	overlay_state = "fill_raspberry"
	nutrition = FRUITPIE_NUTRITION

/obj/item/reagent_containers/food/snacks/raw_pie/pompkaun
	name = "uncooked pompkaun pie"
	tastes = list("raw dough and a cold goo " = 1)
	filling_color = "#7e420a"
	overlay_state = "fill_pompkaun"
	nutrition = FRUITPIE_NUTRITION

/obj/item/reagent_containers/food/snacks/raw_pie/meat
	name = "uncooked meat pie"
	tastes = list("raw dough and sinewy flesh" = 1)
	icon_state = "meatpie_raw"
	filling_color = "#b44f44"
	overlay_state = "fill_meat"
	nutrition = MEATPIE_NUTRITION

/obj/item/reagent_containers/food/snacks/raw_pie/borowiki
	name = "uncoooked borowiki pie"
	tastes = list("raw dough and diced mushroom" = 1)
	filling_color = "#7c6b75"
	overlay_state = "fill_pot"
	nutrition = VEGGIEPIE_NUTRITION

/*--------------\
| Pie templates |
\--------------*/

/obj/item/reagent_containers/food/snacks/pie
	name = "pie"
	desc = ""
	color = "#e7e2df"
	dropshrink = 0.8
	var/stunning = FALSE

/obj/item/reagent_containers/food/snacks/pie/cooked
	icon_state = "pie"
	nutrition = PIEDOUGH_NUTRITION*COOK_MOD
	slice_path = /obj/item/reagent_containers/food/snacks/pieslice
	faretype = FARE_LAVISH //an entire pie! all to yourself!
	portable = FALSE
	slices_num = 6
	slice_batch = TRUE
	eat_effect = null
	foodtype = GRAIN | DAIRY
	chopping_sound = TRUE
	dropshrink = 0.8
	item_weight = 500 GRAMS


/obj/item/reagent_containers/food/snacks/pie/throw_impact(atom/hit_atom, datum/thrownthing/throwingdatum)
	. = ..()
	if(!.) //if we're not being caught
		splat(hit_atom)

/obj/item/reagent_containers/food/snacks/pie/proc/splat(atom/movable/hit_atom)
	if(isliving(loc)) //someone caught us!
		return
	var/turf/T = get_turf(hit_atom)
	new/obj/effect/decal/cleanable/food/pie_smudge(T)
	if(reagents && reagents.total_volume)
		reagents.reaction(hit_atom, TOUCH)
	if(isliving(hit_atom))
		var/mob/living/L = hit_atom
		if(stunning)
			L.Paralyze(20) //splat!
		L.adjust_eye_blur(2 SECONDS)
		L.visible_message("<span class='warning'>[L] is hit by [src]!</span>", "<span class='danger'>I'm hit by [src]!</span>")
	qdel(src)

/obj/item/reagent_containers/food/snacks/pie/CheckParts(list/parts_list)
	..()
	for(var/obj/item/reagent_containers/food/snacks/M in parts_list)
		filling_color = M.filling_color
		update_snack_overlays(M)
		color = M.filling_color
		if(M.reagents)
			M.reagents.remove_reagent(/datum/reagent/consumable/nutriment, M.reagents.total_volume)
			M.reagents.trans_to(src, M.reagents.total_volume)
		qdel(M)

/obj/item/reagent_containers/food/snacks/pieslice
	nutrition = PIEDOUGH_NUTRITION*COOK_MOD*SLICED_MOD
	tastes = list("pie" = 1)
	name = "pie slice"
	desc = ""
	icon_state = "slice"
	dropshrink = 0.9
	filling_color = "#FFFFFF"
	foodtype = GRAIN | DAIRY
	color = "#e7e2df"
	rotprocess = SHELFLIFE_LONG
	faretype = FARE_FINE
	portable = FALSE
	item_weight = 80 GRAMS

// ------ UNIQUE SPRITE PIE SLICES -----

/obj/item/reagent_containers/food/snacks/pieslice/blackberry
	icon_state = "blackberrypie_slice"

/obj/item/reagent_containers/food/snacks/pieslice/raspberry
	icon_state = "raspberrypie_slice"

/obj/item/reagent_containers/food/snacks/pieslice/pompkaun
	icon_state = "pompkaunpie_slice"

// ------ GOOD PIE SLICES -----
/obj/item/reagent_containers/food/snacks/pieslice/good
	eat_effect = /datum/status_effect/buff/foodbuff

/obj/item/reagent_containers/food/snacks/pieslice/good/pot
	nutrition = POTPIE_NUTRITION * COOK_MOD * SLICED_MOD
	filling_color = "#9d8c3b"

/obj/item/reagent_containers/food/snacks/pieslice/good/fish
	filling_color = "#bb5a93"
	nutrition = MEATPIE_NUTRITION * COOK_MOD * SLICED_MOD

/obj/item/reagent_containers/food/snacks/pieslice/good/meat
	filling_color = "#b44f44"
	nutrition = MEATPIE_NUTRITION * COOK_MOD * SLICED_MOD

/obj/item/reagent_containers/food/snacks/pieslice/good/berry
	filling_color = "#394da5"
	nutrition = BERRYPIE_NUTRITION * COOK_MOD * SLICED_MOD

/obj/item/reagent_containers/food/snacks/pieslice/good/berry/poison
	list_reagents = list(/datum/reagent/poison/berry = 3)

/obj/item/reagent_containers/food/snacks/pieslice/good/blackberry
	icon_state = "blackberrypie_slice"
	nutrition = FRUITPIE_NUTRITION * COOK_MOD * SLICED_MOD

/obj/item/reagent_containers/food/snacks/pieslice/good/raspberry
	icon_state = "raspberrypie_slice"
	nutrition = FRUITPIE_NUTRITION * COOK_MOD * SLICED_MOD

/obj/item/reagent_containers/food/snacks/pieslice/good/pompkaun
	icon_state = "pompkaunpie_slice"
	nutrition = FRUITPIE_NUTRITION * COOK_MOD * SLICED_MOD

/obj/item/reagent_containers/food/snacks/pieslice/good/apple
	filling_color = "#eca48c"
	nutrition = FRUITPIE_NUTRITION * COOK_MOD * SLICED_MOD

/obj/item/reagent_containers/food/snacks/pieslice/good/pear
	filling_color = "#edd28c"
	nutrition = FRUITPIE_NUTRITION * COOK_MOD * SLICED_MOD

/obj/item/reagent_containers/food/snacks/pieslice/good/borowiki
	filling_color = "#7c6b75"
	nutrition = VEGGIEPIE_NUTRITION * COOK_MOD * SLICED_MOD

// -------------- MEAT PIE -----------------
/obj/item/reagent_containers/food/snacks/pie/cooked/meat // bae item
	name = "meat pie"
	desc = "A pie that is fit for meat lovers. It contains meat, meat, and nothing but meat."
	foodtype = GRAIN | DAIRY | MEAT
	nutrition = MEATPIE_NUTRITION * COOK_MOD

/obj/item/reagent_containers/food/snacks/pie/cooked/meat/meat
	icon_state = "meatpie"
	tastes = list("meat and butterdough" = 1)
	filling_color = "#b44f44"

/obj/item/reagent_containers/food/snacks/pie/cooked/meat/meat/good
	eat_effect = /datum/status_effect/buff/foodbuff
	slice_path = /obj/item/reagent_containers/food/snacks/pieslice/good/meat
	tastes = list("succulent meat and crispy butterdough" = 1)

/obj/item/reagent_containers/food/snacks/pie/cooked/meat/meat/good/Initialize(mapload)
	. = ..()
	good_quality_descriptors()

// -------------- FISH PIE -----------------
/obj/item/reagent_containers/food/snacks/pie/cooked/meat/fish
	name = "fish pie"
	icon_state = "fishpie"
	tastes = list("baked fish and butterdough" = 1)
	filling_color = "#bb5a93"

/obj/item/reagent_containers/food/snacks/pie/cooked/meat/fish/good
	eat_effect = /datum/status_effect/buff/foodbuff
	slice_path = /obj/item/reagent_containers/food/snacks/pieslice/good/fish
	tastes = list("baked fish and crispy butterdough" = 1)

/obj/item/reagent_containers/food/snacks/pie/cooked/meat/fish/good/Initialize(mapload)
	. = ..()
	good_quality_descriptors()

// -------------- POT PIE -----------------
/obj/item/reagent_containers/food/snacks/pie/cooked/pot
	name = "pot pie"
	desc = "A pie made with a host of different ingredients. May or may not contain meat."
	slices_num = 6
	nutrition = POTPIE_NUTRITION * COOK_MOD
	tastes = list("mysterious filling and butterdough" = 1)
	filling_color = "#9d8c3b"
	foodtype = GRAIN | DAIRY | MEAT

/obj/item/reagent_containers/food/snacks/pie/cooked/pot/good
	eat_effect = /datum/status_effect/buff/foodbuff
	slice_path = /obj/item/reagent_containers/food/snacks/pieslice/good/pot
	tastes = list("succulent filling and crispy butterdough" = 1)

/obj/item/reagent_containers/food/snacks/pie/cooked/meat/pot/good/Initialize(mapload)
	. = ..()
	good_quality_descriptors()

// -------------- BERRY PIE -----------------
/obj/item/reagent_containers/food/snacks/pie/cooked/berry
	name = "berry pie"
	desc = "A sweet pie made from jacksberries. A popular choice for banquets among peasants, and enjoyed by all."
	slices_num = 6
	tastes = list("butterdough" = 1, "berries" = 1)
	filling_color = "#394da5"
	nutrition = BERRYPIE_NUTRITION * COOK_MOD

/obj/item/reagent_containers/food/snacks/pie/cooked/berry/poison
	list_reagents = list(/datum/reagent/poison/berry = 12)

/obj/item/reagent_containers/food/snacks/pie/cooked/berry/good
	eat_effect = /datum/status_effect/buff/foodbuff
	slice_path = /obj/item/reagent_containers/food/snacks/pieslice/good/berry
	tastes = list("crispy butterdough" = 1, "sweet berries" = 1)

/obj/item/reagent_containers/food/snacks/pie/cooked/berry/good/Initialize(mapload)
	. = ..()
	good_quality_descriptors()

// -------------- BLACKBERRY PIE -----------------
/obj/item/reagent_containers/food/snacks/pie/cooked/blackberry
	name = "blackberry pie"
	icon_state = "blackberrypie"
	desc = "A sweet pie made from blackberries. A classic Vanderlinian treat, nearly lost to time."
	nutrition = FRUITPIE_NUTRITION * COOK_MOD
	slice_path = /obj/item/reagent_containers/food/snacks/pieslice/blackberry
	tastes = list("blackberry and butterdough" = 1)

/obj/item/reagent_containers/food/snacks/pie/cooked/blackberry/good
	eat_effect = /datum/status_effect/buff/foodbuff
	slice_path = /obj/item/reagent_containers/food/snacks/pieslice/good/blackberry
	tastes = list("gooey blackberries and crispy butterdough" = 1)

/obj/item/reagent_containers/food/snacks/pie/cooked/blackberry/good/Initialize(mapload)
	. = ..()
	good_quality_descriptors()

// -------------- RASPBERRY PIE -----------------
/obj/item/reagent_containers/food/snacks/pie/cooked/raspberry
	name = "raspberry pie"
	icon_state = "pompkaunpie"
	desc = "A sweet pie made from raspberries. A classic Vanderlinian treat, nearly lost to time."
	nutrition = FRUITPIE_NUTRITION * COOK_MOD
	slice_path = /obj/item/reagent_containers/food/snacks/pieslice/raspberry
	tastes = list("raspberry and butterdough" = 1)

/obj/item/reagent_containers/food/snacks/pie/cooked/raspberry/good
	eat_effect = /datum/status_effect/buff/foodbuff
	slice_path = /obj/item/reagent_containers/food/snacks/pieslice/good/raspberry
	tastes = list("gooey raspberries and crispy butterdough" = 1)

/obj/item/reagent_containers/food/snacks/pie/cooked/raspberry/good/Initialize(mapload)
	. = ..()
	good_quality_descriptors()

// -------------- POMPKAUN PIE -----------------
/obj/item/reagent_containers/food/snacks/pie/cooked/pompkaun
	name = "pompkaun pie"
	icon_state = "pompkaunpie"
	desc = "Usually eaten in the second to last month of autumn, when the pompkauns have been carved for Dendor but have not yet rotted."
	nutrition = FRUITPIE_NUTRITION * COOK_MOD
	slice_path = /obj/item/reagent_containers/food/snacks/pieslice/pompkaun
	tastes = list("pompkaun and butterdough" = 1)

/obj/item/reagent_containers/food/snacks/pie/cooked/pompkaun/good
	eat_effect = /datum/status_effect/buff/foodbuff
	slice_path = /obj/item/reagent_containers/food/snacks/pieslice/good/pompkaun
	tastes = list("warm pompkaun glop and crispy butterdough" = 1)

/obj/item/reagent_containers/food/snacks/pie/cooked/pompkaun/good/Initialize(mapload)
	. = ..()
	good_quality_descriptors()

// -------------- APPLE PIE -----------------
/obj/item/reagent_containers/food/snacks/pie/cooked/apple
	name = "apple pie"
	desc = "A sweet pie made from apples. Some claim it to taste even better with cheese."
	nutrition = FRUITPIE_NUTRITION * COOK_MOD
	tastes = list("apples and butterdough" = 1)

/obj/item/reagent_containers/food/snacks/pie/cooked/apple/good
	eat_effect = /datum/status_effect/buff/foodbuff
	slice_path = /obj/item/reagent_containers/food/snacks/pieslice/good/apple
	tastes = list("baked apples and crispy butterdough" = 1)

/obj/item/reagent_containers/food/snacks/pie/cooked/apple/good/Initialize(mapload)
	. = ..()
	good_quality_descriptors()

// -------------- PEAR PIE -----------------
/obj/item/reagent_containers/food/snacks/pie/cooked/pear
	name = "pear pie"
	desc = "A sweet pie made from pears. Not as famous as it's other fruit cousins."
	nutrition = FRUITPIE_NUTRITION * COOK_MOD
	tastes = list("pears and butterdough" = 1)

/obj/item/reagent_containers/food/snacks/pie/cooked/pear/good
	eat_effect = /datum/status_effect/buff/foodbuff
	slice_path = /obj/item/reagent_containers/food/snacks/pieslice/good/pear
	tastes = list("baked pears and crispy butterdough" = 1)

/obj/item/reagent_containers/food/snacks/pie/cooked/pear/good/Initialize(mapload)
	. = ..()
	good_quality_descriptors()

// -------------- BOROWIKI PIE -----------------
/obj/item/reagent_containers/food/snacks/pie/cooked/borowiki
	name = "borowiki pie"
	desc = "A savory pie filled with hearty borowiki mushrooms."
	nutrition = VEGGIEPIE_NUTRITION * COOK_MOD
	tastes = list("borowiki and butterdough" = 1)

/obj/item/reagent_containers/food/snacks/pie/cooked/borowiki/good
	eat_effect = /datum/status_effect/buff/foodbuff
	slice_path = /obj/item/reagent_containers/food/snacks/pieslice/good/borowiki
	tastes = list("savory borowiki and crispy butterdough" = 1)

/obj/item/reagent_containers/food/snacks/pie/cooked/borowiki/good/Initialize(mapload)
	. = ..()
	good_quality_descriptors()

/*--------\
| Handpie |
\--------*/		// dwarven pie on the go, good shelflife until bitten, made from pie dough and mince, truffles or jacksberries

/obj/item/reagent_containers/food/snacks/foodbase/handpieraw
	name = "raw handpie"
	desc = "The dwarven take on pies, called pierogi in their dialect. A fistful of food to stand the test of time."
	icon_state = "handpie_raw"
	cooked_smell = /datum/pollutant/food/pie_base
	nutrition = BUTTERDOUGHSLICE_NUTRITION
	w_class = WEIGHT_CLASS_NORMAL
	dropshrink = 0.8
	transfers_tastes = TRUE
	item_weight = 150 GRAMS

/obj/item/reagent_containers/food/snacks/foodbase/handpieraw/mushroom
	w_class = WEIGHT_CLASS_NORMAL
	foodtype = GRAIN | VEGETABLES
	nutrition = BUTTERDOUGHSLICE_NUTRITION + VEGGIE_NUTRITION
	tastes = list("delicious truffles" = 1)

/obj/item/reagent_containers/food/snacks/foodbase/handpieraw/mince
	w_class = WEIGHT_CLASS_NORMAL
	foodtype = GRAIN | MEAT
	nutrition = BUTTERDOUGHSLICE_NUTRITION + MINCE_NUTRITION
	tastes = list("succulent meat" = 1)

/obj/item/reagent_containers/food/snacks/foodbase/handpieraw/cheese
	w_class = WEIGHT_CLASS_NORMAL
	foodtype = GRAIN | DAIRY
	nutrition = BUTTERDOUGHSLICE_NUTRITION + CHEESE_NUTRITION
	tastes = list("hot cheese" = 1)

/obj/item/reagent_containers/food/snacks/foodbase/handpieraw/apple
	w_class = WEIGHT_CLASS_NORMAL
	foodtype = GRAIN | FRUIT
	nutrition = BUTTERDOUGHSLICE_NUTRITION + FRUIT_NUTRITION
	tastes = list("sweet apple" = 1)

/obj/item/reagent_containers/food/snacks/foodbase/handpieraw/berry
	w_class = WEIGHT_CLASS_NORMAL
	foodtype = GRAIN | FRUIT
	nutrition = BUTTERDOUGHSLICE_NUTRITION + BERRY_NUTRITION
	tastes = list("sweet berry" = 1)

/obj/item/reagent_containers/food/snacks/handpie
	name = "handpie"
	desc = "The dwarven take on pies, called pierogi in their dialect. A fistful of food to stand the test of time. This is pretty dry."
	icon_state = "handpie"
	bitesize = 4
	nutrition = (BUTTERDOUGHSLICE_NUTRITION + MINCE_NUTRITION) * COOK_MOD
	tastes = list("dry dough" = 1)
	dropshrink = 0.8
	faretype = FARE_FINE
	item_weight = 150 GRAMS

/obj/item/reagent_containers/food/snacks/handpie/good
	desc = "The dwarven take on pies, called pierogi in their dialect. A fistful of food to stand the test of time."
	eat_effect = /datum/status_effect/buff/foodbuff
	bitesize = 4
	tastes = list("crispy dough" = 1)

/obj/item/reagent_containers/food/snacks/handpie/good/Initialize(mapload)
	. = ..()
	good_quality_descriptors()

/obj/item/reagent_containers/food/snacks/handpie/on_consume(mob/living/eater)
	..()
	icon_state = "handpie[bitecount]"
	if(bitecount == 1)
		rotprocess = SHELFLIFE_DECENT
		addtimer(CALLBACK(src, PROC_REF(begin_rotting)), 20, TIMER_CLIENT_TIME) //

/*--------\
| TARTSS   |
\--------*/
/*	........   Tart making   ................ */

/obj/item/reagent_containers/food/snacks/foodbase/tartcrust
	name = "tart crust"
	desc = "The delicate foundation of a tart."
	tastes = list("crunchy pastry" = 1)
	icon_state = "tartcrust"
	w_class = WEIGHT_CLASS_NORMAL
	eat_effect = /datum/status_effect/debuff/uncookedfood
	dropshrink = 0.9
	nutrition = TARTCRUST_NUTRITION
	foodtype = GRAIN | DAIRY | FRUIT | RAW
	item_weight = 200 GRAMS


/obj/item/reagent_containers/food/snacks/raw_tart
	name = "uncooked tart"
	desc = "A tart ready for the oven."
	icon_state = "tartuncooked"
	var/overlay_state = ""
	var/glaze_state = "tartuncooked_glaze"
	var/glaze_color = "#ffffff"
	nutrition = FRUITTART_NUTRITION
	item_weight = 300 GRAMS

/obj/item/reagent_containers/food/snacks/raw_tart/Initialize()
	. = ..()
	update_appearance(UPDATE_OVERLAYS)

/obj/item/reagent_containers/food/snacks/raw_tart/update_overlays()
	. = ..()
	if(overlay_state)
		var/mutable_appearance/fill = mutable_appearance(icon, "[overlay_state]3")
		. += fill
	. += mutable_appearance(icon, "tartuncooked")
	if(glaze_state)
		var/mutable_appearance/glaze = mutable_appearance(icon, glaze_state)
		glaze.color = glaze_color
		. += glaze

/obj/item/reagent_containers/food/snacks/raw_tart/avocado
	name = "uncooked avocado tart"
	tastes = list("crunchy pastry and creamy avocado" = 1)
	overlay_state = "fill_tart"
	glaze_color = "#7dbb7d"

/obj/item/reagent_containers/food/snacks/raw_tart/mango
	name = "uncooked mango tart"
	tastes = list("crunchy dough and tropical fruit" = 1)
	overlay_state = "fill_tart"
	glaze_color = "#f9c23c"

/obj/item/reagent_containers/food/snacks/raw_tart/mangosteen
	name = "uncooked mangosteen tart"
	tastes = list("crunchy pastry and exotic fruit" = 1)
	overlay_state = "fill_tart"
	glaze_color = "#b566c7"

/obj/item/reagent_containers/food/snacks/raw_tart/pineapple
	name = "uncooked ananas tart"
	tastes = list("crunchy pastry and acidic ananas" = 1)
	overlay_state = "fill_tart"
	glaze_color = "#f8dc4b"
	foodtype = GRAIN | DAIRY | FRUIT | PINEAPPLE | RAW

/obj/item/reagent_containers/food/snacks/raw_tart/dragonfruit
	name = "uncooked piyata tart"
	tastes = list("crunchy pastry and slightly tart fruit" = 1)
	overlay_state = "fill_tart"
	glaze_color = "#f0a1c2"

/obj/item/reagent_containers/food/snacks/raw_tart/chocolate
	name = "uncooked chocolate tart"
	tastes = list("crunchy pastry and rich chocolate" = 1)
	overlay_state = "fill_tart"
	glaze_color = "#612D08"

/*	........   Tart Cooked   ................ */
/obj/item/reagent_containers/food/snacks/tart
	name = "tart"
	desc = "A sweet and delicate pastry."

/obj/item/reagent_containers/food/snacks/tart/cooked
	faretype = FARE_LAVISH
	portable = FALSE
	slices_num = 4
	slice_batch = TRUE
	eat_effect = null
	foodtype = GRAIN | DAIRY | FRUIT
	chopping_sound = TRUE
	dropshrink = 0.9
	nutrition = FRUITTART_NUTRITION
	eat_effect = /datum/status_effect/buff/foodbuff
	item_weight = 350 GRAMS

/obj/item/reagent_containers/food/snacks/tart/cooked/avocado
	name = "avocado tart"
	desc = "A smooth and creamy tart filled with mashed avocado."
	icon_state = "avocadotart"
	tastes = list("avocado and butterdough" = 1)
	slice_path = /obj/item/reagent_containers/food/snacks/tartslice/avocado

/obj/item/reagent_containers/food/snacks/tart/cooked/mango
	name = "mangga tart"
	desc = "A tart filled with the tropical mangga flesh."
	icon_state = "mangotart"
	tastes = list("mango and butterdough" = 1)
	slice_path = /obj/item/reagent_containers/food/snacks/tartslice/mango

/obj/item/reagent_containers/food/snacks/tart/cooked/mangosteen
	name = "mangosteen tart"
	desc = "A tart with the sweet tang of mangosteen."
	icon_state = "mangosteentart"
	tastes = list("mangosteen and butterdough" = 1)
	slice_path = /obj/item/reagent_containers/food/snacks/tartslice/mangosteen

/obj/item/reagent_containers/food/snacks/tart/cooked/pineapple
	name = "ananas tart"
	desc = "A tart bursting with bright, tangy pineapple."
	icon_state = "pineappletart"
	foodtype = GRAIN | DAIRY | FRUIT | PINEAPPLE
	tastes = list("ananas and butterdough" = 1)
	slice_path = /obj/item/reagent_containers/food/snacks/tartslice/pineapple

/obj/item/reagent_containers/food/snacks/tart/cooked/dragonfruit
	name = "piyata tart"
	desc = "A tart topped with mild, refreshing dragonfruit."
	icon_state = "dragonfruittart"
	tastes = list("piyata and butterdough" = 1)
	slice_path = /obj/item/reagent_containers/food/snacks/tartslice/dragonfruit

/obj/item/reagent_containers/food/snacks/tart/cooked/chocolate
	name = "chocolate tart"
	desc = "A tart filled with rich, sweet chocolate."
	icon_state = "choctart"
	tastes = list("chocolate and butterdough" = 1)
	slice_path = /obj/item/reagent_containers/food/snacks/tartslice/chocolate

/obj/item/reagent_containers/food/snacks/tartslice
	name = "tart slice"
	desc = "A small slice of tart."
	icon_state = ""
	dropshrink = 0.9
	foodtype = GRAIN | DAIRY | FRUIT
	rotprocess = SHELFLIFE_LONG
	faretype = FARE_FINE
	portable = FALSE
	nutrition = FRUITTART_NUTRITION * 0.25
	eat_effect = /datum/status_effect/buff/foodbuff
	item_weight = 90 GRAMS

/obj/item/reagent_containers/food/snacks/tartslice/avocado
	name = "avocado tart slice"
	icon_state = "avocadotart_slice"
	tastes = list("avocado and butterdough" = 1)

/obj/item/reagent_containers/food/snacks/tartslice/mango
	name = "mangga tart slice"
	icon_state = "mangotart_slice"
	tastes = list("mango and butterdough" = 1)

/obj/item/reagent_containers/food/snacks/tartslice/mangosteen
	name = "mangosteen tart slice"
	icon_state = "mangosteentart_slice"
	tastes = list("mangosteen and butterdough" = 1)

/obj/item/reagent_containers/food/snacks/tartslice/pineapple
	name = "ananas tart slice"
	icon_state = "pineappletart_slice"
	tastes = list("ananas and butterdough" = 1)
	foodtype = GRAIN | DAIRY | FRUIT | PINEAPPLE

/obj/item/reagent_containers/food/snacks/tartslice/dragonfruit
	name = "piyata tart slice"
	icon_state = "dragonfruittart_slice"
	tastes = list("piyata and butterdough" = 1)

/obj/item/reagent_containers/food/snacks/tartslice/chocolate
	name = "chocolate tart slice"
	icon_state = "choctart_slice"
	tastes = list("chocolate and butterdough" = 1)
