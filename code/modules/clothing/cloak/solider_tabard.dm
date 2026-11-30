
/obj/item/clothing/cloak/stabard
	name = "surcoat"
	icon_state = "stabard"
	alternate_worn_layer = TABARD_LAYER
	body_parts_covered = CHEST|GROIN
	boobed = TRUE
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/detailed/tabards.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/detailed/tabards.dmi'
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_CLOAK
	detail_tag = "_quad"
	detail_color = CLOTHING_RED_OCHRE
	sellprice = VALUE_LIGHT_GAMBESSON
	var/picked

/obj/item/clothing/cloak/stabard/examine(mob/user)
	. = ..()

	if(!picked)
		. += span_notice("<b>Alt+click</b> to customize.")

/obj/item/clothing/cloak/stabard/AltClick(mob/user, list/modifiers)
	. = ..()
	if(. == SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN)
		return

	. = SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

	if(picked)
		return

	var/the_time = world.time

	var/list/stabard_dyes = GLOB.noble_dyes.Copy()
	stabard_dyes += GLOB.peasant_dyes

	var/design = tgui_input_list(user, "Select a design.","Tabard Design", list("None", "Split", "Quadrants", "Boxes", "Diamonds"))
	if(!design)
		return

	var/colorone = tgui_input_list(user, "Select a primary color.","Tabard Design", stabard_dyes)
	if(!colorone)
		return

	var/colortwo
	if(design != "None")
		colortwo = tgui_input_list(user, "Select a primary color.","Tabard Design", stabard_dyes)
		if(!colortwo)
			return

	if(world.time > (the_time + 30 SECONDS))
		return

	switch(design)
		if("None")
			detail_tag = ""
		if("Split")
			detail_tag = "_spl"
		if("Quadrants")
			detail_tag = "_quad"
		if("Boxes")
			detail_tag = "_box"
		if("Diamonds")
			detail_tag = "_dim"

	color = stabard_dyes[colorone]
	if(colortwo)
		detail_color = stabard_dyes[colortwo]

	update_appearance(UPDATE_OVERLAYS)

	if(tgui_alert(user, "Are you pleased with your heraldry?", "Heraldry", list("Yes", "No")) != "Yes")
		detail_color = initial(detail_color)
		color = initial(color)
		detail_tag = initial(detail_tag)
		update_appearance(UPDATE_OVERLAYS)
		return

	picked = TRUE

/obj/item/clothing/cloak/stabard/guard
	desc = "A tabard with the lord's heraldic colors. This one is worn typically by guards."
	color = CLOTHING_BLOOD_RED
	detail_tag = "_spl"
	detail_color = CLOTHING_PLUM_PURPLE
	uses_lord_coloring = LORD_PRIMARY | LORD_DETAIL_AND_COLOR

/obj/item/clothing/cloak/stabard/guard/AltClick(mob/user, list/modifiers)
	if(. == SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN)
		return

	. = SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

	if(picked)
		return

	var/the_time = world.time

	var/design = tgui_input_list(user, "Select a design.", "Tabard Design", list("None", "Split", "Quadrants", "Boxes", "Diamonds"))
	if(!design)
		return

	if(world.time > (the_time + 30 SECONDS))
		return

	switch(design)
		if("None")
			detail_tag = ""
		if("Split")
			detail_tag = "_spl"
		if("Quadrants")
			detail_tag = "_quad"
		if("Boxes")
			detail_tag = "_box"
		if("Diamonds")
			detail_tag = "_dim"

	color = GLOB.lordsecondary ? GLOB.lordsecondary : initial(color)
	detail_color = GLOB.lordprimary ? GLOB.lordprimary : initial(detail_color)

	update_appearance(UPDATE_OVERLAYS)

	if(tgui_alert(user, "Are you pleased with your heraldry?", "Heraldry", list("Yes", "No")) != "Yes")
		color = GLOB.lordsecondary ? GLOB.lordsecondary : initial(color)
		detail_color = GLOB.lordprimary ? GLOB.lordprimary : initial(detail_color)
		detail_tag = initial(detail_tag)
		update_appearance(UPDATE_OVERLAYS)
		return

	picked = TRUE

/obj/item/clothing/cloak/stabard/colored
	misc_flags = CRAFTING_TEST_EXCLUDE

/obj/item/clothing/cloak/stabard/colored/dungeon
	color = CLOTHING_SOOT_BLACK

/obj/item/clothing/cloak/stabard/colored/dungeon/AltClick(mob/user, list/modifiers)
	return

/obj/item/clothing/cloak/stabard/mercenary/Initialize()
	. = ..()
	detail_tag = pick("_quad", "_spl", "_box", "_dim")
	color = pick_assoc(GLOB.noble_dyes)
	detail_color = pick_assoc(GLOB.noble_dyes)
	update_appearance(UPDATE_ICON)

/obj/item/clothing/cloak/stabard/kaledon
	detail_tag = "_box"
	color = CLOTHING_MAGE_BLUE
	detail_color = CLOTHING_BOG_GREEN

//////////////////////////
/// CRUSADER
////////////////////////

/obj/item/clothing/cloak/stabard/templar
	name = "surcoat of the psydonic order"
	icon_state = "tabard_weeping"
	item_state = "tabard_weeping"
	icon = 'icons/roguetown/clothing/special/templar.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/templar.dmi'
	sleeved = 'icons/roguetown/clothing/special/onmob/templar.dmi'
	detail_tag = null
	detail_color = null
	picked = TRUE

/obj/item/clothing/cloak/stabard/templar/astrata
	name = "surcoat of the solar order"
	icon_state = "tabard_astrata"
	item_state = "tabard_astrata"

/obj/item/clothing/cloak/stabard/templar/astrata/alt
	icon_state = "tabard_astrata_alt"
	item_state = "tabard_astrata_alt"

/obj/item/clothing/cloak/stabard/templar/necra
	name = "surcoat of the necran order"
	icon_state = "tabard_necra"
	item_state = "tabard_necra"

/obj/item/clothing/cloak/stabard/templar/necra/alt
	icon_state = "tabard_necra_alt"
	item_state = "tabard_necra_alt"

/obj/item/clothing/cloak/stabard/templar/dendor
	name = "surcoat of the dendorian order"
	icon_state = "tabard_dendor"
	item_state = "tabard_dendor"

/obj/item/clothing/cloak/stabard/templar/noc
	name = "surcoat of the lunar order"
	icon_state = "tabard_noc"
	item_state = "tabard_noc"

/obj/item/clothing/cloak/stabard/templar/noc/alt
	icon_state = "tabard_noc_alt"
	item_state = "tabard_noc_alt"

/obj/item/clothing/cloak/stabard/templar/abyssor
	name = "surcoat of the abyssal order"
	icon_state = "tabard_abyssor"
	item_state = "tabard_abyssor"

/obj/item/clothing/cloak/stabard/templar/abyssor/alt
	name = "surcoat of the abyssal order"
	icon_state = "tabard_abyssor_alt"
	item_state = "tabard_abyssor_alt"


/obj/item/clothing/cloak/stabard/templar/malum
	name = "surcoat of the malumite order"
	icon_state = "tabard_malum"
	item_state = "tabard_malum"

/obj/item/clothing/cloak/stabard/templar/eora
	name = "surcoat of the eoran order"
	icon_state = "tabard_eora"
	item_state = "tabard_eora"

/obj/item/clothing/cloak/stabard/templar/pestra
	name = "surcoat of the pestran order"
	icon_state = "tabard_pestra"
	item_state = "tabard_pestra"

/obj/item/clothing/cloak/stabard/templar/ravox
	name = "surcoat of the ravoxian order"
	icon_state = "tabard_ravox"
	item_state = "tabard_ravox"

/obj/item/clothing/cloak/stabard/templar/justice
	name = "surcoat of the justice order"
	icon_state = "justicetabard"
	item_state = "justicetabard"
	icon = 'icons/roguetown/clothing/special/ravoxtemplar.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/ravoxtabard.dmi'
	sleeved = 'icons/roguetown/clothing/special/onmob/ravoxtabard.dmi'

/obj/item/clothing/cloak/stabard/templar/xylix
	name = "surcoat of the xylixian order"
	icon_state = "tabard_xylix"
	item_state = "tabard_xylix"

/obj/item/clothing/cloak/stabard/crusader
	name = "surcoat of the golden order"
	desc = "A surcoat drenched in charcoal water, golden thread stitched in the style of Psydon's Knights of Old Psydonia."
	icon_state = "crusader_surcoat"
	icon = 'icons/roguetown/clothing/special/crusader.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/crusader.dmi'
	sleeved = 'icons/roguetown/clothing/special/onmob/crusader.dmi'
	detail_tag = null
	detail_color = null

/obj/item/clothing/cloak/stabard/crusader/t
	name = "surcoat of the silver order"
	desc = "A surcoat drenched in charcoal water, white cotton stitched in the symbol of Psydon."
	icon_state = "crusader_surcoatt2"

//////////////////////////
/// SURCOATS
////////////////////////

/obj/item/clothing/cloak/stabard/shortcoat
	name = "short surcoat"
	icon_state = "shortcoat"
	color = CLOTHING_MUSTARD_YELLOW
	detail_tag = "_quad"
	detail_color = CLOTHING_SOOT_BLACK

/obj/item/clothing/cloak/stabard/shortcoat/guard
	desc = "A short surcoat with the lord's heraldic colors."
	color = CLOTHING_BLOOD_RED
	detail_tag = "_quad"
	detail_color = CLOTHING_PLUM_PURPLE
	uses_lord_coloring = LORD_PRIMARY | LORD_DETAIL_AND_COLOR

/obj/item/clothing/cloak/stabard/shortcoat/guard/AltClick(mob/user, list/modifiers)
	if(. == SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN)
		return

	. = SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

	if(picked)
		return

	var/the_time = world.time

	var/design = tgui_input_list(user, "Select a design.", "Tabard Design", list("None", "Split", "Quadrants", "Boxes", "Diamonds"))
	if(!design)
		return

	if(world.time > (the_time + 30 SECONDS))
		return

	switch(design)
		if("None")
			detail_tag = ""
		if("Split")
			detail_tag = "_spl"
		if("Quadrants")
			detail_tag = "_quad"
		if("Boxes")
			detail_tag = "_box"
		if("Diamonds")
			detail_tag = "_dim"

	color = GLOB.lordsecondary ? GLOB.lordsecondary : initial(color)
	detail_color = GLOB.lordprimary ? GLOB.lordprimary : initial(detail_color)

	update_appearance(UPDATE_OVERLAYS)

	if(tgui_alert(user, "Are you pleased with your heraldry?", "Heraldry", list("Yes", "No")) != "Yes")
		color = GLOB.lordsecondary ? GLOB.lordsecondary : initial(color)
		detail_color = GLOB.lordprimary ? GLOB.lordprimary : initial(detail_color)
		detail_tag = initial(detail_tag)
		update_appearance(UPDATE_OVERLAYS)
		return

	picked = TRUE

/obj/item/clothing/cloak/stabard/jupon
	name = "jupon"
	icon_state = "surcoat"
	color = CLOTHING_MUSTARD_YELLOW
	detail_tag = "_spl"
	detail_color = CLOTHING_SOOT_BLACK

/obj/item/clothing/cloak/stabard/jupon/guard
	desc = "A jupon with the lord's heraldic colors."
	color = CLOTHING_BLOOD_RED
	detail_tag = "_quad"
	detail_color = CLOTHING_PLUM_PURPLE
	uses_lord_coloring = LORD_PRIMARY | LORD_DETAIL_AND_COLOR

/obj/item/clothing/cloak/stabard/jupon/guard/AltClick(mob/user, list/modifiers)
	. = ..()
	if(. == SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN)
		return

	. = SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

	if(picked)
		return

	var/the_time = world.time

	var/design = tgui_input_list(user, "Select a design.", "Tabard Design", list("None", "Split", "Quadrants", "Boxes", "Diamonds"))
	if(!design)
		return

	if(world.time > (the_time + 30 SECONDS))
		return

	switch(design)
		if("None")
			detail_tag = ""
		if("Split")
			detail_tag = "_spl"
		if("Quadrants")
			detail_tag = "_quad"
		if("Boxes")
			detail_tag = "_box"
		if("Diamonds")
			detail_tag = "_dim"

	color = GLOB.lordsecondary ? GLOB.lordsecondary : initial(color)
	detail_color = GLOB.lordprimary ? GLOB.lordprimary : initial(detail_color)

	update_appearance(UPDATE_OVERLAYS)

	if(tgui_alert(user, "Are you pleased with your heraldry?", "Heraldry", list("Yes", "No")) != "Yes")
		color = GLOB.lordsecondary ? GLOB.lordsecondary : initial(color)
		detail_color = GLOB.lordprimary ? GLOB.lordprimary : initial(detail_color)
		detail_tag = initial(detail_tag)
		update_appearance(UPDATE_OVERLAYS)
		return

	picked = TRUE
