/atom/movable/screen/plane_master
	screen_loc = "-4,1"
	icon_state = "blank"
	appearance_flags = PLANE_MASTER|NO_CLIENT_COLOR
	blend_mode = BLEND_OVERLAY
	var/show_alpha = 255
	var/hide_alpha = 0

	//--rendering relay vars--
	///integer: what plane we will relay this planes render to
	var/render_relay_plane = RENDER_PLANE_MASTER
	///bool: Whether this plane should get a render target automatically generated
	var/generate_render_target = TRUE
	///integer: blend mode to apply to the render relay in case you dont want to use the plane_masters blend_mode
	var/blend_mode_override
	///reference: current relay this plane is utilizing to render
	var/atom/movable/render_plane_relay/relay

/atom/movable/screen/plane_master/proc/Show(override)
	alpha = override || show_alpha

/atom/movable/screen/plane_master/proc/Hide(override)
	alpha = override || hide_alpha

//Why do plane masters need a backdrop sometimes? Read https://secure.byond.com/forum/?post=2141928
//Trust me, you need one. Period. If you don't think you do, you're doing something extremely wrong.
/atom/movable/screen/plane_master/proc/backdrop(mob/mymob)
	SHOULD_CALL_PARENT(TRUE)
	if(!isnull(render_relay_plane))
		relay_render_to_plane(mymob, render_relay_plane)

/atom/movable/screen/plane_master/openspace
	name = "open space plane master"
	plane = OPENSPACE_PLANE
	appearance_flags = PLANE_MASTER
	render_relay_plane = RENDER_PLANE_GAME

/atom/movable/screen/plane_master/openspace/Initialize(mapload, datum/hud/hud_owner)
	. = ..()
	add_filter("openspace_blur", 1, gauss_blur_filter(1))

/atom/movable/screen/plane_master/floor
	name = "floor plane master"
	plane = FLOOR_PLANE
	appearance_flags = PLANE_MASTER
	blend_mode = BLEND_OVERLAY
	render_relay_plane = RENDER_PLANE_GAME

/atom/movable/screen/plane_master/seethrough
	name = "Seethrough"
	plane = SEETHROUGH_PLANE
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	render_relay_plane = RENDER_PLANE_GAME

/atom/movable/screen/plane_master/game_world
	name = "game world plane master"
	plane = GAME_PLANE
	appearance_flags = PLANE_MASTER //should use client color
	blend_mode = BLEND_OVERLAY
	render_relay_plane = RENDER_PLANE_GAME

/atom/movable/screen/plane_master/massive_obj
	name = "massive object plane master"
	plane = MASSIVE_OBJ_PLANE
	appearance_flags = PLANE_MASTER //should use client color
	blend_mode = BLEND_OVERLAY
	render_relay_plane = RENDER_PLANE_GAME

/atom/movable/screen/plane_master/ghost
	name = "ghost plane master"
	plane = GHOST_PLANE
	appearance_flags = PLANE_MASTER //should use client color
	blend_mode = BLEND_OVERLAY
	render_relay_plane = RENDER_PLANE_NON_GAME

/atom/movable/screen/plane_master/point
	name = "point plane master"
	plane = POINT_PLANE
	appearance_flags = PLANE_MASTER //should use client color
	blend_mode = BLEND_OVERLAY
	render_relay_plane = RENDER_PLANE_GAME

/**
 * Plane master handling byond internal blackness
 * vars are set as to replicate behavior when rendering to other planes
 * do not touch this unless you know what you are doing
 */
/atom/movable/screen/plane_master/blackness
	name = "darkness plane master"
	plane = BLACKNESS_PLANE
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	blend_mode = BLEND_MULTIPLY
	appearance_flags = PLANE_MASTER | NO_CLIENT_COLOR | PIXEL_SCALE
	//byond internal end
	render_relay_plane = RENDER_PLANE_GAME
	blend_mode_override = BLEND_OVERLAY

/atom/movable/screen/plane_master/lighting
	name = "lighting plane master"
	plane = LIGHTING_PLANE
	blend_mode_override = BLEND_MULTIPLY
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	render_relay_plane = RENDER_PLANE_GAME

/atom/movable/screen/plane_master/above_lighting
	name = "above lighting plane master"
	plane = ABOVE_LIGHTING_PLANE
	appearance_flags = PLANE_MASTER //should use client color
	blend_mode = BLEND_OVERLAY
	render_relay_plane = RENDER_PLANE_GAME

/*!
 * This system works by exploiting BYONDs color matrix filter to use layers to handle emissive blockers.
 *
 * Emissive overlays are pasted with an atom color that converts them to be entirely some specific color.
 * Emissive blockers are pasted with an atom color that converts them to be entirely some different color.
 * Emissive overlays and emissive blockers are put onto the same plane.
 * The layers for the emissive overlays and emissive blockers cause them to mask eachother similar to normal BYOND objects.
 * A color matrix filter is applied to the emissive plane to mask out anything that isn't whatever the emissive color is.
 * This is then used to alpha mask the lighting plane.
 */
/atom/movable/screen/plane_master/lighting/Initialize()
	. = ..()
	add_filter("emissives", 1, alpha_mask_filter(render_source = EMISSIVE_RENDER_TARGET, flags = MASK_INVERSE))
	add_filter("object_lighting", 2, alpha_mask_filter(render_source = O_LIGHTING_VISUAL_RENDER_TARGET, flags = MASK_INVERSE))

/atom/movable/screen/plane_master/lighting/backdrop(mob/mymob)
	. = ..()
	mymob.overlay_fullscreen("lighting_backdrop_lit", /atom/movable/screen/fullscreen/lighting_backdrop/lit)
	mymob.overlay_fullscreen("lighting_backdrop_unlit", /atom/movable/screen/fullscreen/lighting_backdrop/unlit)

/**
 * Things placed on this mask the lighting plane. Doesn't render directly.
 *
 * Gets masked by blocking plane. Use for things that you want blocked by
 * mobs, items, etc.
 */
/atom/movable/screen/plane_master/emissive
	name = "emissive plane master"
	plane = EMISSIVE_PLANE
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	render_target = EMISSIVE_RENDER_TARGET
	render_relay_plane = null

/atom/movable/screen/plane_master/emissive/Initialize()
	. = ..()
	add_filter("em_block_masking", 1, color_matrix_filter(GLOB.em_mask_matrix))

///Contains space parallax
/atom/movable/screen/plane_master/parallax
	name = "parallax plane master"
	plane = SPACE_PLANE_PARALLAX
	blend_mode = BLEND_MULTIPLY
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	render_relay_plane = null

/atom/movable/screen/plane_master/parallax_white
	name = "parallax whitifier plane master"
	plane = SPACE_PLANE
	render_relay_plane = null

/atom/movable/screen/plane_master/camera_static
	name = "camera static plane master"
	plane = CAMERA_STATIC_PLANE
	appearance_flags = PLANE_MASTER
	blend_mode = BLEND_OVERLAY
	render_relay_plane = null

/atom/movable/screen/plane_master/game_world_fov_hidden
	name = "game world fov hidden plane master"
	plane = GAME_PLANE_FOV_HIDDEN
	appearance_flags = PLANE_MASTER //should use client color
	blend_mode = BLEND_OVERLAY
	render_relay_plane = GAME_PLANE

/atom/movable/screen/plane_master/game_world_fov_hidden/Initialize()
	. = ..()
	add_filter("vision_cone", 1, alpha_mask_filter(render_source = FIELD_OF_VISION_MASK_RENDER_TARGET, flags = MASK_INVERSE))

/atom/movable/screen/plane_master/game_world_above
	name = "above game world plane master"
	plane = GAME_PLANE_UPPER
	appearance_flags = PLANE_MASTER
	blend_mode = BLEND_OVERLAY
	render_relay_plane = RENDER_PLANE_GAME

/atom/movable/screen/plane_master/o_light_visual
	name = "overlight light visual plane master"
	plane = O_LIGHTING_VISUAL_PLANE
	render_target = O_LIGHTING_VISUAL_RENDER_TARGET
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	blend_mode = BLEND_MULTIPLY
	blend_mode_override = BLEND_MULTIPLY
	render_relay_plane = RENDER_PLANE_GAME

/// Contains object permanence images for FoV
/atom/movable/screen/plane_master/game_world_object_permanence
	name = "object permanence plane master"
	plane = GAME_PLANE_OBJECT_PERMANENCE
	appearance_flags = PLANE_MASTER //should use client color
	blend_mode = BLEND_OVERLAY
	render_relay_plane = GAME_PLANE

/atom/movable/screen/plane_master/game_world_object_permanence/Initialize(mapload)
	. = ..()
	// only render images inside the FOV mask
	add_filter("vision_cone", 1, alpha_mask_filter(render_source = FIELD_OF_VISION_MASK_RENDER_TARGET))

//Contains all weather overlays
/atom/movable/screen/plane_master/weather_overlay
	name = "weather overlay master"
	plane = WEATHER_OVERLAY_PLANE
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	render_target = WEATHER_RENDER_TARGET
	blend_mode = BLEND_MULTIPLY
	render_relay_plane = null //Used as alpha filter for weather_effect fullscreen

/atom/movable/screen/plane_master/weather_overlay/Initialize(mapload, datum/hud/hud_owner)
	. = ..()
	RegisterSignal(SSParticleWeather, COMSIG_FOG_CHANGED, PROC_REF(refresh_fog_edges))
	refresh_fog_edges()

/atom/movable/screen/plane_master/weather_overlay/proc/refresh_fog_edges()
	SIGNAL_HANDLER
	var/datum/particle_weather/fog/fog = SSParticleWeather.runningWeather
	if(!istype(fog) || QDELETED(fog) || !length(fog.sheets))
		remove_filter("fog_feather")
		remove_filter("fog_opacity")
		remove_filter("fog_corners")
		return

	add_filter("fog_feather", 1, gauss_blur_filter(10))
	add_filter("fog_opacity", 2, color_matrix_filter(list(
		1, 0, 0, 0,
		0, 1, 0, 0,
		0, 0, 1, 0,
		0, 0, 0, 2.4,
		0, 0, 0, 0,
	)))
	add_filter("fog_corners", 3, gauss_blur_filter(4))

//Contains the weather effect itself
/atom/movable/screen/plane_master/weather_effect
	name = "weather effect plane master"
	plane = WEATHER_EFFECT_PLANE
	blend_mode = BLEND_OVERLAY
	screen_loc = "CENTER-2:-16, CENTER"
	render_relay_plane = RENDER_PLANE_GAME
	var/mob/viewer
	var/datum/weather_field/fog_view

/atom/movable/screen/plane_master/weather_effect/Initialize()
	. = ..()
	SSoutdoor_effects.weather_planes_need_vis |= src

/atom/movable/screen/plane_master/weather_effect/Destroy()
	QDEL_NULL(fog_view)
	viewer = null
	. = ..()
	SSoutdoor_effects.weather_planes_need_vis -= src

/atom/movable/screen/plane_master/weather_effect/backdrop(mob/mymob)
	. = ..()
	if(viewer != mymob)
		if(viewer)
			UnregisterSignal(viewer, COMSIG_MOB_RESET_PERSPECTIVE)
		else
			RegisterSignal(SSParticleWeather, COMSIG_FOG_CHANGED, PROC_REF(refresh_fog))
		viewer = mymob
		RegisterSignal(viewer, COMSIG_MOB_RESET_PERSPECTIVE, PROC_REF(refresh_fog))
	refresh_fog()

/atom/movable/screen/plane_master/weather_effect/proc/refresh_fog()
	SIGNAL_HANDLER
	var/datum/particle_weather/fog/fog = SSParticleWeather.runningWeather
	var/atom/eye = viewer?.client?.eye || viewer
	if(fog_view && (!istype(fog) || QDELETED(fog) || fog_view.eye != eye || fog_view.owner != viewer?.client))
		remove_filter("fog_mask")
		QDEL_NULL(fog_view)
	if(!istype(fog) || QDELETED(fog) || !length(fog.sheets) || !eye)
		return
	if(!fog_view)
		// The mask stays in screen coordinates while the textured image moves with the map.
		add_filter("fog_mask", 1, alpha_mask_filter(render_source = WEATHER_RENDER_TARGET))
		fog_view = new(eye, viewer.client, WEATHER_EFFECT_PLANE)
		fog_view.field.appearance_flags = KEEP_TOGETHER
		fog_view.field.vis_contents += fog.sheets
		fog_view.field.alpha = 0
	else if(viewer.client)
		viewer.client.images |= fog_view.field
	var/remaining = max(0, fog.transition_end - world.time)
	animate(fog_view.field, alpha = fog.fading ? 0 : 255, time = remaining)

// Composite sky coverage over the static turf lights. Lighting's emissive
// and object-light masks then apply to the combined result.
/atom/movable/screen/plane_master/sunlight
	name = "sunlight plane master"
	plane = SUNLIGHTING_PLANE
	blend_mode = BLEND_OVERLAY
	blend_mode_override = BLEND_OVERLAY
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	render_target = SUNLIGHTING_RENDER_TARGET
	render_relay_plane = LIGHTING_PLANE
	var/mob/cloud_viewer
	var/datum/weather_field/cloud_anchor

/atom/movable/screen/plane_master/sunlight/Initialize(mapload)
	. = ..()
	SSoutdoor_effects.sunlighting_planes |= src
	SSoutdoor_effects.tint_sky(src)

/atom/movable/screen/plane_master/sunlight/Destroy()
	QDEL_NULL(cloud_anchor)
	cloud_viewer = null
	SSoutdoor_effects.sunlighting_planes -= src
	return ..()

/atom/movable/screen/plane_master/sunlight/backdrop(mob/mymob)
	. = ..()
	if(cloud_viewer != mymob)
		if(cloud_viewer)
			UnregisterSignal(cloud_viewer, COMSIG_MOB_RESET_PERSPECTIVE)
		cloud_viewer = mymob
		RegisterSignal(cloud_viewer, COMSIG_MOB_RESET_PERSPECTIVE, PROC_REF(refresh_clouds))
	refresh_clouds()

/atom/movable/screen/plane_master/sunlight/proc/refresh_clouds()
	SIGNAL_HANDLER
	var/atom/eye = cloud_viewer?.client?.eye || cloud_viewer
	if(cloud_anchor && (cloud_anchor.eye != eye || cloud_anchor.owner != cloud_viewer?.client))
		QDEL_NULL(cloud_anchor)
	if(!eye || !SSParticleWeather.clouds)
		if(cloud_anchor)
			addtimer(CALLBACK(src, PROC_REF(clear_clouds)), 15 SECONDS)
		return
	if(!cloud_anchor)
		cloud_anchor = new(eye, cloud_viewer.client, SUNLIGHTING_PLANE)
	else if(cloud_viewer.client)
		cloud_viewer.client.images |= cloud_anchor.field
	cloud_anchor.field.vis_contents |= SSParticleWeather.clouds

/atom/movable/screen/plane_master/sunlight/proc/clear_clouds()
	if(cloud_anchor && !SSParticleWeather.clouds)
		QDEL_NULL(cloud_anchor)

/atom/movable/screen/plane_master/leylines
	name = "leyline plane master"
	plane = LEYLINE_PLANE
	appearance_flags = PLANE_MASTER
	blend_mode = BLEND_OVERLAY
	//render_target = GAME_PLANE_RENDER_TARGET
	render_relay_plane = GAME_PLANE

/atom/movable/screen/plane_master/leylines/backdrop(mob/mymob)
	. = ..()
	alpha = 0
	var/client/client = mymob.client
	if(!client)
		return
	if(!isliving(mymob) && client.toggled_leylines)
		alpha = 255
	else if(HAS_TRAIT(mymob, TRAIT_SEE_LEYLINES))
		alpha = 255

/atom/movable/screen/plane_master/stategy_plane
	name = "stategy plane master"
	plane = STRATEGY_PLANE
	appearance_flags = PLANE_MASTER //should use client color
	blend_mode = BLEND_OVERLAY
	//render_target = GAME_PLANE_RENDER_TARGET
	render_relay_plane = null

/atom/movable/screen/plane_master/stategy_plane/backdrop(mob/mymob)
	. = ..()
	if(!isliving(mymob))
		alpha = 255
	else if(!iscameramob(mymob))
		alpha = 0
	else
		alpha = 255

/atom/movable/screen/plane_master/reflective
	name = "reflective plane master"
	plane = REFLECTION_PLANE
	appearance_flags = PLANE_MASTER
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	render_relay_plane = RENDER_PLANE_GAME

/atom/movable/screen/plane_master/reflective/Initialize(mapload)
	. = ..()
	add_filter("motion_blur", 1, motion_blur_filter(y = 0.7))
	add_filter("reflection", 2, alpha_mask_filter(render_source = REFLECTIVE_DISPLACEMENT_PLANE_RENDER_TARGET))

/atom/movable/screen/plane_master/reflective_cutter
	name = "reflective_cutting_plane"
	plane = REFLECTIVE_DISPLACEMENT_PLANE
	render_target = REFLECTIVE_DISPLACEMENT_PLANE_RENDER_TARGET
	render_relay_plane = null

/atom/movable/screen/plane_master/area
	name = "area plane"
	plane = AREA_PLANE
	render_relay_plane = RENDER_PLANE_GAME

/atom/movable/screen/plane_master/balloon_chat
	name = "balloon alert plane"
	plane = BALLOON_CHAT_PLANE
	render_relay_plane = RENDER_PLANE_NON_GAME

/atom/movable/screen/plane_master/fullscreen
	name = "fullscreen alert plane"
	plane = FULLSCREEN_PLANE
	render_relay_plane = RENDER_PLANE_NON_GAME

/atom/movable/screen/plane_master/hud
	name = "HUD plane"
	plane = HUD_PLANE
	render_relay_plane = null

/atom/movable/screen/plane_master/above_hud
	name = "above HUD plane"
	plane = ABOVE_HUD_PLANE
	render_relay_plane = null

/atom/movable/screen/plane_master/visual_hud
	name = "Visual HUD plane"
	plane = VISUAL_HUD_PLANE
	render_relay_plane = RENDER_PLANE_NON_GAME

/atom/movable/screen/plane_master/runechat
	name = "runechat plane master"
	plane = RUNECHAT_PLANE
	appearance_flags = PLANE_MASTER
	blend_mode = BLEND_OVERLAY
	render_relay_plane = RENDER_PLANE_NON_GAME

/atom/movable/screen/plane_master/runechat/blindness
	name = "blind runechat plane master"
	plane = RUNECHAT_BLIND_PLANE
