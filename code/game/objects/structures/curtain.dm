/obj/structure/curtain
	name = "curtain"
	desc = ""
	icon = 'icons/obj/watercloset.dmi'
	icon_state = "bathroom-open"
	var/icon_type = "bathroom"//used in making the icon state
	color = "#ACD1E9" //Default color, didn't bother hardcoding other colors, mappers can and should easily change it.
	alpha = 200 //Mappers can also just set this to 255 if they want curtains that can't be seen through
	plane = GAME_PLANE_UPPER
	anchored = TRUE
	opacity = FALSE
	density = FALSE
	var/open = TRUE
	var/directional = FALSE //Can it be closed from one side only? i.e. Window curtains vs surgical drapes, curtain doors...

/obj/structure/curtain/proc/toggle(mob/user)
	user.changeNext_move(CLICK_CD_FAST)
	if(directional && !(get_dir(src, user) == dir))
		to_chat(user, span_notice("I can't reach the curtains from this side."))
		return
	if(open)
		set_opacity(TRUE)
		icon_state = "[icon_type]-open"
		open = FALSE
	else
		set_opacity(FALSE)
		icon_state = "[icon_type]-closed"
		open = TRUE
	update_appearance(UPDATE_ICON_STATE)

/obj/structure/curtain/update_icon_state()
	. = ..()
	icon_state = "[icon_type]-[open ? "open" : "closed"]"

/obj/structure/curtain/attackby(obj/item/attacking_item, mob/user, list/modifiers)
	. = ..()
	if(istype(attacking_item, /obj/item/weapon/knife/scissors))
		user.visible_message("<span class='warning'>[user] cuts apart [src].</span>",
			"<span class='notice'>I start to cut apart [src].</span>", "<span class='hear'>I hear cutting.</span>")

		if(attacking_item.use_tool(src, user, 50, volume = 100))
			to_chat(user, "<span class='notice'>I cut apart [src].</span>")
			deconstruct()
			playsound(attacking_item, 'sound/items/flint.ogg', 100, TRUE)
			return ITEM_INTERACT_SUCCESS

/obj/structure/curtain/attack_hand(mob/user)
	. = ..()
	if(.)
		return
	toggle(user)

/obj/structure/curtain/dir
	icon_state = MAP_SWITCH("bathroom-open", "curtaindir")
	directional = TRUE

/obj/structure/curtain/bounty
	icon_type = "bounty"
	icon_state = "bounty-open"
	color = null
	alpha = 255

/obj/structure/curtain/bounty/dir
	icon_state = MAP_SWITCH("bounty-open", "bountydir")
	directional = TRUE

/obj/structure/curtain/bluecurtain
	icon_type = "curtain_blue"
	icon_state = "curtain_blue-open"
	color = null
	alpha = 255
	name = "fancy blue curtain"

/obj/structure/curtain/bluecurtain/dir
	icon_state = MAP_SWITCH("curtain_blue-open", "curtain_bluedir")
	directional = TRUE

/obj/structure/curtain/cyancurtain
	icon_type = "curtain_cyan"
	icon_state = "curtain_cyan-open"
	color = null
	alpha = 255
	name = "fancy cyan curtain"

/obj/structure/curtain/cyancurtain/dir
	icon_state = MAP_SWITCH("curtain_cyan-open", "curtain_cyandir")
	directional = TRUE

/obj/structure/curtain/browncurtain
	icon_type = "curtain_brown"
	icon_state = "curtain_brown-open"
	color = null
	alpha = 255
	name = "fancy brown curtain"

/obj/structure/curtain/browncurtain/dir
	icon_state = MAP_SWITCH("curtain_brown-open", "curtain_browndir")
	directional = TRUE

/obj/structure/curtain/greencurtain
	icon_type = "curtain_green"
	icon_state = "curtain_green-open"
	color = null
	alpha = 255
	name = "fancy green curtain"

/obj/structure/curtain/greencurtain/dir
	icon_state = MAP_SWITCH("curtain_green-open", "curtain_greendir")
	directional = TRUE

/obj/structure/curtain/purplecurtain
	icon_type = "curtain_purple"
	icon_state = "curtain_purple-open"
	color = null
	alpha = 255
	name = "fancy purple curtain"

/obj/structure/curtain/purplecurtain/dir
	icon_state = MAP_SWITCH("curtain_purple-open", "curtain_purpledir")
	directional = TRUE

/obj/structure/curtain/redcurtain
	icon_type = "curtain_red"
	icon_state = "curtain_red-open"
	color = null
	alpha = 255
	name = "fancy red curtain"

/obj/structure/curtain/redcurtain/dir
	icon_state = MAP_SWITCH("curtain_red-open", "curtain_reddir")
	directional = TRUE

/obj/structure/curtain/noccurtain
	icon_type = "curtain_noc"
	icon_state = "curtain_noc-open"
	color = null
	alpha = 255
	name = "fancy navy curtain"
	desc = "Decorative navy curtains, popular amongst Noccites."

/obj/structure/curtain/noccurtain/dir
	icon_state = MAP_SWITCH("curtain_noc-open", "curtain_nocdir")
	directional = TRUE

/obj/structure/curtain/browncurtainold
	icon_type = "old_curtain_brown"
	icon_state = "old_curtain_brown-open"
	color = null
	alpha = 255
	name = "old brown curtain"

/obj/structure/curtain/browncurtainold/dir
	icon_state = MAP_SWITCH("old_curtain_brown-open", "old_curtain_browndir")
	directional = TRUE

/obj/structure/curtain/redcurtainold
	icon_type = "old_curtain_red"
	icon_state = "old_curtain_red-open"
	color = null
	alpha = 255
	name = "old red curtain"

/obj/structure/curtain/redcurtainold/dir
	icon_state = MAP_SWITCH("old_curtain_red-open", "old_curtain_reddir")
	directional = TRUE

/obj/structure/curtain/beigecurtainold
	icon_type = "old_curtain_beige"
	icon_state = "old_curtain_beige-open"
	color = null
	alpha = 255
	name = "old beige curtain"

/obj/structure/curtain/beigecurtainold/dir
	icon_state = MAP_SWITCH("old_curtain_beige-open", "old_curtain_beigedir")
	directional = TRUE

/obj/structure/curtain/greencurtainold
	icon_type = "old_curtain_green"
	icon_state = "old_curtain_green-open"
	color = null
	alpha = 255
	name = "old green curtain"

/obj/structure/curtain/greencurtainold/dir
	icon_state = MAP_SWITCH("old_curtain_green-open", "old_curtain_greendir")
	directional = TRUE

/obj/structure/curtain/bluecurtainold
	icon_type = "old_curtain_blue"
	icon_state = "old_curtain_blue-open"
	color = null
	alpha = 255
	name = "old blue curtain"

/obj/structure/curtain/bluecurtainold/dir
	icon_state = MAP_SWITCH("old_curtain_blue-open", "old_curtain_bluedir")
	directional = TRUE

/obj/structure/curtain/purplecurtainold
	icon_type = "old_curtain_purple"
	icon_state = "old_curtain_purple-open"
	color = null
	alpha = 255
	name = "old purple curtain"

/obj/structure/curtain/purplecurtainold/dir
	icon_state = MAP_SWITCH("old_curtain_purple-open", "old_curtain_purpledir")
	directional = TRUE

/obj/structure/curtain/suncurtain
	icon_type = "sun_curtain"
	icon_state = "sun_curtain-open"
	color = null
	alpha = 255
	name = "sun curtain"

/obj/structure/curtain/suncurtain/dir
	icon_state = MAP_SWITCH("sun_curtain-open", "sun_curtaindir")
	directional = TRUE
