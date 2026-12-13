/obj/item/clothing/shirt/shadowshirt
	name = "silk shirt"
	desc = "A sleeveless shirt woven of glossy material."
	icon_state = "shadowshirt"
	item_state = "shadowshirt"
	r_sleeve_status = SLEEVE_TORN
	l_sleeve_status = SLEEVE_TORN
	body_parts_covered = CHEST|VITALS
	allowed_race = RACES_PLAYER_ELF_ALL
	allowed_sex = list(FEMALE)
	salvage_result = /obj/item/natural/silk

/obj/item/clothing/shirt/apothshirt
	name = "apothecary shirt"
	desc = "When trudging through late-autumn forests, one needs to keep warm."
	icon_state = "apothshirt"
	item_state = "apothshirt"
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	body_parts_covered = CHEST|VITALS

/obj/item/clothing/shirt/rags
	slot_flags = ITEM_SLOT_ARMOR
	name = "rags"
	desc = "Better than going naked? You be the judge."
	body_parts_covered = CHEST|GROIN|VITALS
	color = "#b0b0b0"
	icon_state = "rags"
	item_state = "rags"
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	fiber_salvage = FALSE

/obj/item/clothing/shirt/tribalrag
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	name = "tribalrag"
	desc = ""
	body_parts_covered = CHEST|VITALS
	boobed = TRUE
	icon_state = "tribalrag"
	item_state = "tribalrag"
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	flags_inv = HIDEBOOB

/obj/item/clothing/shirt/jester
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR
	name = "jester's tunick"
	desc = "Just remember that the last laugh is on you."
	body_parts_covered = CHEST|GROIN|ARMS|VITALS
	icon_state = "jestershirt"
	icon = 'icons/roguetown/clothing/shirts.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/shirts.dmi'
	boobed = TRUE
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL

/obj/item/clothing/shirt/guard
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR
	name = "watchmen garb"
	desc = "A fine looking shirt, with some padding."
	body_parts_covered = CHEST|GROIN|ARMS|VITALS
	icon_state = "guardshirt"
	sleeved = 'icons/roguetown/clothing/onmob/helpers/watchmen_sleeves.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/watchmen_onmob.dmi'// TODO: DUMP INTO APPROPRIATE FILE IF PR WILL BE APROVED
	icon = 'icons/roguetown/clothing/watchmen_item.dmi' // TODO: DUMP INTO APPROPRIATE FILE IF PR WILL BE APROVED
	detail_tag = "_detail"
	color = CLOTHING_WHITE
	detail_color = CLOTHING_SOOT_BLACK
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	uses_lord_coloring = LORD_PRIMARY | LORD_DETAIL_AND_COLOR

	armor_class = AC_LIGHT
	armor_type = /datum/armor/padded

/obj/item/clothing/shirt/grenzelhoft
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR
	name = "grenzelhoftian hip-shirt"
	desc = "A true fashion statement worn by Grenzelhoftian swordsmen."
	body_parts_covered = CHEST|GROIN|ARMS|VITALS
	armor_type = /datum/armor/shirt/grenzelhoft
	icon_state = "grenzelshirt"
	sleeved = 'icons/roguetown/clothing/onmob/helpers/stonekeep_merc.dmi'
	boobed = TRUE
	detail_tag = "_detail"
	detail_color = CLOTHING_RED_OCHRE
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	var/picked = FALSE
	colorgrenz = TRUE

/obj/item/clothing/shirt/grenzelhoft/Initialize()
	. = ..()
	if(!picked)
		var/mob/living/carbon/human/L = loc
		if(!istype(L))
			return
		if(!L.client)
			return
		INVOKE_ASYNC(src, PROC_REF(get_player_input))

/obj/item/clothing/shirt/grenzelhoft/proc/get_player_input()
	if(!ishuman(loc))
		return

	var/list/colors = list(
	"PURPLE"="#865c9c",
	"RED"="#933030",
	"BROWN"="#685542",
	"GREEN"="#79763f",
	"BLUE"="#395480",
	"YELLOW"="#b5b004",
	"TEAL"="#249589",
	"WHITE"="#ffffff",
	"ORANGE"="#b86f0c",
	"Royal Majenta"="#962e5c")
	var/mob/living/carbon/human/L = loc
	var/choice = tgui_input_list(L, "Choose a color.", "GRENZELHOFTIAN COLORPLEX", colors)
	var/playerchoice = colors[choice]
	picked = TRUE
	detail_color = playerchoice
	update_appearance(UPDATE_OVERLAYS)
	for(var/obj/item/clothing/V in L.get_equipped_items(FALSE))
		if(V.colorgrenz)
			V.detail_color = playerchoice
			V.update_appearance(UPDATE_OVERLAYS)
	L.regenerate_icons()

/obj/item/clothing/shirt/ornate
	name = "ornate base"
	desc = "If you see this, someone messed up and either spawned the wrong item or mapped in the wrong item, yell at them!"
	icon = 'icons/roguetown/clothing/ornate_tunic.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/ornate_tunic.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/ornate_tunic.dmi'
	boobed = TRUE
	abstract_type = /obj/item/clothing/shirt/ornate
	sellprice = 30

/obj/item/clothing/shirt/ornate/tunic
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR
	name = "ornate tunic"
	desc = "A red tunic with gold accents, fit for nobility."
	icon_state = "ornatetunic"

/obj/item/clothing/shirt/ornate/dress
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR
	name = "ornate dress"
	desc = "A red dress with gold accents, fit for nobility."
	icon_state = "ornatedress"

/obj/item/clothing/shirt/clothvest
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR|ITEM_SLOT_CLOAK
	name = "cloth vest"
	desc = "a plain cloth vest, versatile and fashionable."
	icon_state = "clothvest"
	sleeved = 'icons/roguetown/clothing/onmob/helpers/sleeves_shirts.dmi'
	color = CLOTHING_LINEN

/obj/item/clothing/shirt/clothvest/colored
	misc_flags = CRAFTING_TEST_EXCLUDE

/obj/item/clothing/shirt/clothvest/colored/red
	color = CLOTHING_ROYAL_RED

/obj/item/clothing/shirt/clothvest/colored/random/Initialize()
	color = pick(CLOTHING_LINEN, CLOTHING_BARK_BROWN, CLOTHING_FOREST_GREEN, CLOTHING_BERRY_BLUE, CLOTHING_BLOOD_RED, CLOTHING_PEAR_YELLOW, CLOTHING_ROYAL_TEAL)
	return ..()

/obj/item/clothing/shirt/vampire
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR
	name = "regal silks"
	desc = ""
	body_parts_covered = CHEST|GROIN|LEGS|VITALS
	prevent_crits = list(BCLASS_BITE, BCLASS_TWIST)
	icon_state = "vrobe"
	item_state = "vrobe"
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL


/obj/item/clothing/shirt/fancyjacket
	name = "fancy jacket"
	desc = "My, so modern -- so elegant. Which fine hands sewed this?"
	icon_state = "fancyjacket"
	icon = 'icons/roguetown/clothing/shirts.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/shirts.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/helpers/sleeves_shirts.dmi'
	body_parts_covered = CHEST|GROIN|ARMS|VITALS
	boobed = FALSE
	flags_inv = HIDEBOOB
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL


/obj/item/clothing/shirt/explorer
	name = "explorer's vest"
	desc = "Vest belonging to those who seek knowledge!"
	icon_state = "explorervest"
	icon = 'icons/roguetown/clothing/shirts.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/shirts.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/helpers/sleeves_shirts.dmi'
	body_parts_covered = CHEST|GROIN|ARMS|VITALS
	boobed = TRUE
	flags_inv = HIDEBOOB
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	color = null

/obj/item/clothing/shirt/saree
	name = "saree"
	desc = "Expertly made with a single swatch of fabric!"
	icon_state = "saree"
	icon = 'icons/roguetown/clothing/shirts.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/shirts.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/helpers/sleeves_shirts.dmi'
	detail_tag = "_detail"
	detail_color = CLOTHING_CHESTNUT
	body_parts_covered = CHEST|GROIN|ARMS|VITALS
	boobed = TRUE
	flags_inv = HIDEBOOB
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL

/obj/item/clothing/shirt/dress/slit
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_SHIRT
	name = "slitted dress"
	desc = "A finely sewn dress with a slit to expose the thigh, how scandalous!"
	icon_state = "slitdress"
	item_state = "slitdress"
	r_sleeve_status = SLEEVE_NOMOD
	l_sleeve_status = SLEEVE_NOMOD

/obj/item/clothing/shirt/dress/velvetdress
	name = "velvet dress"
	desc = "A garment made with embroidered velvet, both elegant and warm. Poetry made manifest in swaying fabric."
	icon_state = "velvetdress"
	item_state = "velvetdress"
	sleeved = 'icons/roguetown/clothing/onmob/helpers/sleeves_shirts.dmi'

/obj/item/clothing/shirt/dress/nobledress
	name = "noble's pinafore"
	desc = "A comfortable dress adapted from simpler garments often worn by working-class women."
	icon_state = "nobledress"
	item_state = "nobledress"
	sleeved = 'icons/roguetown/clothing/onmob/helpers/sleeves_shirts.dmi'
	detail_tag = "_detail"
	detail_color = CLOTHING_WHITE

/obj/item/clothing/shirt/sweater
    name = "rockhill sweater"
    desc = "Warm but breatheable, a common garment for the Rockhill worker."
    icon_state = "sweater"
    item_state = "sweater"
    sleeved = 'icons/roguetown/clothing/onmob/helpers/sleeves_shirts.dmi'
    r_sleeve_status = SLEEVE_NORMAL
    l_sleeve_status = SLEEVE_NORMAL
    body_parts_covered = CHEST|VITALS
    slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR
