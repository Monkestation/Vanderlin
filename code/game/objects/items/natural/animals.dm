

/obj/item/natural/hide
	name = "hide"
	icon_state = "hide"
	desc = "Hide from one of Dendor's creachers."
	dropshrink = 0.90
	force = 0
	throwforce = 0
	w_class = WEIGHT_CLASS_SMALL
	resistance_flags = FLAMMABLE
	pickup_sound = 'sound/items/skins/skin_pick_up.ogg'
	drop_sound = 'sound/items/skins/skin_drop.ogg'
	sellprice = 5
	item_weight = 350 GRAMS

/obj/item/natural/hide/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(!istype(tool, /obj/item/paper/scroll))
		return ..()

	if(!isturf(loc) || !locate(/obj/structure/table) in loc)
		to_chat(user, "<span class='warning'>You need to put the [src] on a table to work on it.</span>")
		return ITEM_INTERACT_BLOCKING

	var/crafttime = max(0, 100 - GET_MOB_SKILL_VALUE_OLD(user, /datum/attribute/skill/magic/arcane) * 5)
	if(!do_after(user, crafttime, target = src))
		return ITEM_INTERACT_BLOCKING

	playsound(src, 'sound/items/book_close.ogg', 100, TRUE)
	to_chat(user, span_notice("I add the first few pages to the leather cover..."))
	new /obj/item/spellbook_unfinished(loc)
	qdel(tool)
	qdel(src)
	return ITEM_INTERACT_SUCCESS

/obj/item/natural/hide/cured
	name = "cured leather"
	icon_state = "leather"
	desc = "A hide piece that has been cured and may now be worked."
	sellprice = 7
	bundletype = /obj/item/natural/bundle/curred_hide

/obj/item/natural/bundle/curred_hide
	name = "bundle of cured leather"
	desc = "A bunch of cured leather pieces bundled together."
	icon_state = "leatherroll1"
	maxamount = 10
	spitoutmouth = FALSE
	stacktype = /obj/item/natural/hide/cured
	stackname = "cured leather"
	icon1 = "leatherroll1"
	icon1step = 5
	icon2 = "leatherroll2"
	icon2step = 10

/obj/item/natural/cured/essence
	name = "essence of wilderness"
	icon_state = "wessence"
	desc = "A mystical essence imbued with the power of Dendor. Merely holding it transports one's mind to ancient times."
	resistance_flags = FLAMMABLE
	w_class = WEIGHT_CLASS_SMALL
	sellprice = 20
	item_weight = 100 GRAMS

/obj/item/natural/fur // a piece of skin with animal hair on it. Could be called a fur but its untanned and also encompasses rat skins and goat skins so pelt is more suitable at least to my ears.
	name = "fur"
	icon_state = "wool1"
	desc = "Pelt from one of Dendor's creachers."
	dropshrink = 0.90
	force = 0
	throwforce = 0
	w_class = WEIGHT_CLASS_SMALL
	resistance_flags = FLAMMABLE
	drop_sound = /datum/sound_effect/cloth_drop
	sellprice = 5
	item_weight = 300 GRAMS

/obj/item/natural/fur/gote
	name = "gote fur"
	desc = "Pelt from a gote."
	icon_state = "pelt_gote"

/obj/item/natural/fur/volf
	name = "volf fur"
	desc = "Pelt from a volf."
	icon_state = "pelt_volf"

/obj/item/natural/fur/mole
	name = "mole fur"
	desc = "Pelt from a mole."
	icon_state = "pelt_mole"

/obj/item/natural/fur/rous
	name = "rous fur"
	desc = "Pelt from a rous."
	icon_state = "pelt_rous"

/obj/item/natural/fur/cabbit
	name = "cabbit fur"
	desc = "Pelt from a cabbit."
	icon_state = "wool2"

/obj/item/natural/fur/direbear
	name = "direbear fur"
	desc = "fur from one of Dendor's mightiest creachers."
	icon_state = "pelt_direbear"
	color = "#33302b"
	sellprice = 28

/obj/item/natural/fur/fox
	name = "venard fur"
	desc = "Fur from a venard."
	icon_state = "pelt_fox"
	color = null

/obj/item/natural/fur/raccoon
	name = "raccoon fur"
	desc = "Fur from a raccoon."
	icon_state = "pelt_raccoon"
	color = null
	sellprice = 12

/obj/item/natural/fur/bobcat
	name = "bobcat fur"
	desc = "Fur from a lynx."
	icon_state = "pelt_bobcat"
	color = null

/obj/item/natural/head
	possible_item_intents = list(/datum/intent/use)
	layer = 3.1
	grid_height = 64
	grid_width = 64
	w_class = WEIGHT_CLASS_NORMAL
	item_weight = 750 GRAMS

	var/meat_to_give = /obj/item/reagent_containers/food/snacks/meat/steak
	var/rotten = FALSE

	/// The amount of blood this can restore when used with Hunter's Will
	var/blood_value = 0

/obj/item/natural/head/Initialize()
	. = ..()
	randomize_price() //headeater

//quality from butchering, 0 is bad, 1 is normal, 2 is good, -1 means its rotten and useless
/obj/item/natural/head/proc/ButcheringResults(butchering_quality)
	switch(butchering_quality)
		if(2)
			sellprice = floor(sellprice * 1.25)
		if(1)
			EMPTY_BLOCK_GUARD
		if(0)
			sellprice = floor(sellprice * 0.75)
		if(-1)
			sellprice = floor(sellprice * 0.1)
			var/initial_name = name
			name = "rotten [initial_name]"
			rotten = TRUE

/obj/item/natural/head/MiddleClick(mob/living/user, list/modifiers)
	var/obj/item/held_item = user.get_active_held_item()
	if(held_item)
		var/path_to_check = ispath(held_item) ? held_item : held_item.type
		if(ispath(path_to_check, /obj/item/weapon/knife))
			var/butchering_skill = GET_MOB_SKILL_VALUE_OLD(user, /datum/attribute/skill/labor/butchering)
			var/used_time = 8
			used_time = (used_time - 0.5 * butchering_skill) SECONDS
			visible_message("[user] begins to butcher \the [src].")
			playsound(src, 'sound/foley/gross.ogg', 100, FALSE)
			var/amt2raise = GET_MOB_ATTRIBUTE_VALUE(user, STAT_INTELLIGENCE)/4
			if(do_after(user, used_time, src))
				var/obj/item/I = new meat_to_give(get_turf(src))
				if(rotten && istype(I,/obj/item/reagent_containers/food/snacks))
					var/obj/item/reagent_containers/food/snacks/F = I
					F.become_rotten()

				new /obj/effect/decal/cleanable/blood/splatter(get_turf(src))
				user.adjust_experience(/datum/attribute/skill/labor/butchering, amt2raise, FALSE)
				qdel(src)
	..()

/obj/item/natural/head/volf
	name = "volf head"
	desc = "The severed head of a fearsome volf."
	icon_state = "volfhead"
	sellprice = 5
	blood_value = BLOOD_VOLUME_SURVIVE
	item_weight = 1.2 KILOGRAMS

/obj/item/natural/head/saiga
	name = "saiga head"
	desc = "The severed head of a proud saiga."
	icon_state = "saigahead"
	sellprice = 3
	blood_value = BLOOD_VOLUME_BAD
	item_weight = 1.2 KILOGRAMS

/obj/item/natural/head/troll
	name = "troll head"
	desc = "The severed head of a giant troll."
	icon_state = "trollhead"
	grid_height = 96
	grid_width = 96
	w_class = WEIGHT_CLASS_BULKY
	sellprice = 20
	blood_value = BLOOD_VOLUME_OKAY
	item_weight = 2.1 KILOGRAMS

/obj/item/natural/head/troll/apply_components()
	AddComponent(/datum/component/two_handed, require_twohands=TRUE)

/obj/item/natural/head/troll/axe
	name = "troll head"
	desc = "The severed head of a once mighty warrior troll."
	icon_state = "trollhead_axe"
	sellprice = 30

/obj/item/natural/head/troll/cave
	name = "cave troll head"
	icon_state = "cavetrollhead"
	sellprice = 45

/obj/item/natural/head/rous
	name = "rous head"
	desc = "The severed head of an unusually large rat."
	icon_state = "roushead"
	sellprice = 2
	meat_to_give = /obj/item/reagent_containers/food/snacks/meat/mince/beef
	item_weight = 500 GRAMS

/obj/item/natural/head/direbear
	name = "direbear head"
	desc = "The head of a terrifying direbear."
	icon_state = "direbearhead"
	layer = 3.1
	sellprice = 20
	blood_value = BLOOD_VOLUME_SAFE
	item_weight = 1.6 KILOGRAMS

/obj/item/natural/head/fox
	name = "venard head"
	desc = "The head of a majestic venard."
	icon_state = "foxhead"
	layer = 3.1
	grid_height = 32
	sellprice = 12 // fur trade
	blood_value = BLOOD_VOLUME_SURVIVE
	item_weight = 400 GRAMS

/obj/item/natural/head/spider
	name = "beespider head"
	desc = "The severed head of a venomous beespider."
	icon_state = "spiderhead"
	sellprice = 6
	meat_to_give = /obj/item/reagent_containers/food/snacks/meat/strange
	item_weight = 200 GRAMS

/obj/item/natural/head/bug
	name = "bogbug head"
	desc = "The severed head of a gross bogbug."
	icon_state = "boghead"
	sellprice = 10
	meat_to_give = /obj/item/reagent_containers/food/snacks/meat/strange
	item_weight = 400 GRAMS

/obj/item/natural/head/mole
	name = "mole head"
	desc = "The severed head of a lesser mole."
	icon_state = "molehead"
	grid_height = 96
	grid_width = 96
	sellprice = 8
	blood_value = BLOOD_VOLUME_SURVIVE
	item_weight = 765 GRAMS

/obj/item/natural/head/mole/apply_components()
	AddComponent(/datum/component/two_handed, require_twohands=TRUE)

/obj/item/natural/head/corpse_gator
	name = "fog gator head"
	desc = "A trophy of victory over the corpse gator, plucked from the sinews of its neck. The eyes still seem to flicker ominously."
	icon_state = "dragonhead"
	grid_height = 96
	grid_width = 96
	sellprice = 112
	blood_value = BLOOD_VOLUME_SAFE
	item_weight = 3 KILOGRAMS

/obj/item/natural/head/corpse_gator/apply_components()
	AddComponent(/datum/component/two_handed, require_twohands=TRUE)

/obj/item/natural/head/gote
	name = "gote head"
	desc = "The severed head of a fiery gote."
	icon_state = "gotehead"
	sellprice = 3
	blood_value = BLOOD_VOLUME_SURVIVE / 2
	item_weight = 1.1 KILOGRAMS

//RTD make this a storage item and make clickign on animals with things put it in storage
/obj/item/natural/saddle
	name = "saddle"
	desc = "A culmination of leather, fur and hide. Strapped onto the backs of beasts for ease of riding."
	icon_state = "saddle"
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK_L
	resistance_flags = FLAMMABLE
	gripped_intents = list(/datum/intent/use)
	force = 0
	throwforce = 0
	sellprice = 30
	item_weight = 7 KILOGRAMS //heavy as shit according to equsitrian wikis (this is for an english saddle)

/obj/item/natural/saddle/apply_components()
	AddComponent(/datum/component/two_handed, require_twohands=TRUE)

/obj/item/natural/saddle/interact_with_atom(atom/interacting_with, mob/living/user, list/modifiers)
	if(!istype(interacting_with, /mob/living/simple_animal))
		return NONE

	var/mob/living/simple_animal/simple = interacting_with

	if(!simple.can_saddle || simple.ssaddle)
		return ITEM_INTERACT_BLOCKING

	if(simple.has_buckled_mobs())
		return ITEM_INTERACT_BLOCKING

	user.visible_message(span_warning("[user] tries to saddle [simple]..."))

	if(!do_after(user, 4 SECONDS, simple))
		return ITEM_INTERACT_BLOCKING

	playsound(src, 'sound/foley/saddledismount.ogg', 100, FALSE)
	user.dropItemToGround(src)
	simple.ssaddle = src
	forceMove(simple)
	simple.update_appearance(UPDATE_OVERLAYS)

	return ITEM_INTERACT_SUCCESS

/mob/living/simple_animal/onbite(mob/living/user)
	. = ..()
	if(.)
		return
	var/damage = GET_MOB_ATTRIBUTE_VALUE(user, STAT_STRENGTH)*0.5
	if(HAS_TRAIT(user, TRAIT_STRONGBITE))
		damage = damage*2
	user.do_attack_animation(src, ATTACK_EFFECT_BITE)
	playsound(user, /datum/sound_effect/smallslash, 100, FALSE, -1)
	got_attacked_effects(null, user)
	user.next_attack_msg.Cut()
	if(stat == DEAD && ishuman(user))
		var/mob/living/carbon/human/H = user
		if(user.has_status_effect(/datum/status_effect/debuff/silver_bane))
			to_chat(user, span_notice("My power is weakened, I cannot heal!"))
			return TRUE
		if(is_species(user, /datum/species/werewolf))
			visible_message(span_danger("[user] ravenously consumes [src]!"), span_warning("I feed on succulent flesh. I feel reinvigorated."))
			H.rage_datum?.update_rage(WW_RAGE_HIGH)
			gib()
		return TRUE
	if(!src.apply_damage(damage, BRUTE))
		return TRUE
	if(is_species(user, /datum/species/werewolf))
		visible_message(span_danger("[user] bites into [src] and thrashes!"))
	else
		visible_message(span_danger("[user] bites [src]!"))
	if(HAS_TRAIT(user, TRAIT_POISONBITE) && src.reagents)
		var/poison = GET_MOB_ATTRIBUTE_VALUE(user, STAT_CONSTITUTION)/2
		src.reagents.add_reagent(/datum/reagent/toxin/venom, poison/2)
		src.reagents.add_reagent(/datum/reagent/medicine/soporpot, poison)
		to_chat(user, span_warning("Your fangs inject venom into [src]!"))
