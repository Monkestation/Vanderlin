/obj/effect/temp_visual/item_land
	name = "dust"
	desc = "woosh!"
	icon = 'icons/effects/item_land.dmi'
	icon_state = "land"
	layer = BELOW_MOB_LAYER
	plane = GAME_PLANE
	pixel_x = -16
	pixel_z = -16
	// base_pixel_z = -16
	base_pixel_x = -16
	duration = 0.5 SECONDS

/obj/effect/temp_visual/mook_dust/small

/obj/effect/temp_visual/mook_dust/small/Initialize(mapload)
	. = ..()
	transform = transform.Scale(0.5)

