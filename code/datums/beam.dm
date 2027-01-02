/** # Beam Datum and Effect
 * **IF YOU ARE LAZY AND DO NOT WANT TO READ, GO TO THE BOTTOM OF THE FILE AND USE THAT PROC!**
 *
 * This is the beam datum! It's a really neat effect for the game in drawing a line from one atom to another.
 * It has two parts:
 * The datum itself which manages redrawing the beam to constantly keep it pointing from the origin to the target.
 * The effect which is what the beams are made out of. They're placed in a line from the origin to target, rotated towards the target and snipped off at the end.
 * These effects are kept in a list and constantly created and destroyed (hence the proc names draw and reset, reset destroying all effects and draw creating more.)
 *
 * Now supports rendering beams across multiple Z-levels!
 *
 * You can add more special effects to the beam itself by changing what the drawn beam effects do. For example you can make a vine that pricks people by making the beam_type
 * include a crossed proc that damages the crosser. Examples in venus_human_trap.dm
*/
/datum/beam
	/// Where the beam goes from
	var/atom/origin = null
	/// Where the beam goes to
	var/atom/target = null
	/// List of beam objects. These have their visuals set by the visuals var which is created on starting
	var/list/elements = list()
	/// Icon used by the beam.
	var/icon
	/// Icon state of the main segments of the beam
	var/icon_state = ""
	/// The beam will qdel if it's longer than this many tiles.
	var/max_distance = 0
	/// The objects placed in the elements list
	var/beam_type = /obj/effect/ebeam
	/// This is used as the visual_contents of beams, so you can apply one effect to this and the whole beam will look like that. never gets deleted on redrawing.
	var/obj/effect/ebeam/visuals
	/// The color of the beam we're drawing.
	var/beam_color
	/// If we use an emissive appearance
	var/emissive = TRUE
	/// The layer of our beam
	var/beam_layer
	/// The plane of our beam
	var/beam_plane
	/// Invisibility of our beam
	var/invisibility
	/// Mana pool for leylines
	var/datum/mana_pool/mana_pool
	/// If set will be used instead of origin's pixel_x in offset calculations
	var/override_origin_pixel_x = null
	/// If set will be used instead of origin's pixel_y in offset calculations
	var/override_origin_pixel_y = null
	/// If set will be used instead of targets's pixel_x in offset calculations
	var/override_target_pixel_x = null
	/// If set will be used instead of targets's pixel_y in offset calculations
	var/override_target_pixel_y = null
	/// If TRUE, renders the beam on all Z-levels between origin and target
	var/render_on_z_levels = TRUE

	/// Interpolate redraws over the moving endpoint's glide.
	var/animate = TRUE
	var/stretch_to_endpoints = FALSE
	/// Absolute pixel coordinates at the beginning and end of the current glide.
	var/list/glide_from
	var/list/glide_to
	var/glide_start = 0
	var/glide_duration = 0
	var/initial_glide_time = 0
	/// Keep the first frame visible even for short-lived flashes.
	var/fade_in_time = 0

/datum/beam/New(
	origin,
	target,
	icon = 'icons/effects/beam.dmi',
	icon_state = "1-full",
	time = 50,
	max_distance = 10,
	beam_type = /obj/effect/ebeam,
	beam_color = null,
	emissive = TRUE,
	beam_layer = ABOVE_ALL_MOB_LAYER,
	beam_plane = GAME_PLANE_UPPER,
	invisibility = null,
	mana_pool = null,
	override_origin_pixel_x = null,
	override_origin_pixel_y = null,
	override_target_pixel_x = null,
	override_target_pixel_y = null,
	render_on_z_levels = TRUE,
	animate = TRUE,
)
	src.animate = animate
	if(animate)
		fade_in_time = min(world.tick_lag, time / 2)
	src.origin = origin
	src.target = target
	src.icon = icon
	src.icon_state = icon_state
	src.max_distance = max_distance
	src.beam_type = beam_type
	src.beam_color = beam_color
	src.emissive = emissive
	src.beam_layer = beam_layer
	src.beam_plane = beam_plane
	src.invisibility = invisibility
	src.override_origin_pixel_x = override_origin_pixel_x
	src.override_origin_pixel_y = override_origin_pixel_y
	src.override_target_pixel_x = override_target_pixel_x
	src.override_target_pixel_y = override_target_pixel_y
	src.render_on_z_levels = render_on_z_levels

	if(mana_pool)
		src.mana_pool = mana_pool

	if(time < INFINITY)
		QDEL_IN(src, time)

/datum/beam/proc/Start()
	visuals = new beam_type()
	visuals.icon = icon
	visuals.icon_state = icon_state
	visuals.color = beam_color
	visuals.vis_flags = VIS_INHERIT_PLANE|VIS_INHERIT_LAYER
	visuals.layer = beam_layer
	visuals.plane = beam_plane
	if(invisibility)
		visuals.invisibility = invisibility
	visuals.update_appearance()
	Draw(initial_glide_time)
	if(QDELETED(src))
		return
	RegisterSignal(origin, COMSIG_MOVABLE_MOVED, PROC_REF(redrawing) , TRUE)
	RegisterSignal(target, COMSIG_MOVABLE_MOVED, PROC_REF(redrawing) , TRUE)

/// Start the redraw in the same tick as the mover's glide.
/datum/beam/proc/redrawing(atom/movable/mover, atom/oldloc, direction)
	SIGNAL_HANDLER
	if(QDELETED(origin) || QDELETED(target) || get_dist(origin, target) >= max_distance)
		qdel(src)
		return
	Draw(beam_glide_time(mover))

/// Forced moves and direction-only redraws may have no glide speed.
/proc/beam_glide_time(atom/movable/mover)
	if(!istype(mover) || mover.glide_size <= 0)
		return world.tick_lag
	return ICON_SIZE_ALL / mover.glide_size * world.tick_lag

/// Sample the visible endpoints so interrupted glides resume from the current frame.
/datum/beam/proc/get_last_geometry()
	if(!glide_to)
		return null
	if(!glide_duration || world.time >= glide_start + glide_duration)
		return glide_to.Copy()
	var/progress = clamp((world.time - glide_start) / glide_duration, 0, 1)
	var/list/frame = list()
	for(var/key in glide_to)
		frame[key] = LERP(glide_from[key], glide_to[key], progress)
	return frame

/// Seed a replacement beam before Start() draws its first frame.
/datum/beam/proc/inherit_glide(list/geometry, animate_time)
	if(animate && geometry && animate_time > 0)
		glide_to = geometry.Copy()
		glide_duration = 0
		initial_glide_time = animate_time

/datum/beam/Destroy()
	QDEL_LIST(elements)
	QDEL_NULL(visuals)
	UnregisterSignal(origin, COMSIG_MOVABLE_MOVED)
	UnregisterSignal(target, COMSIG_MOVABLE_MOVED)
	target = null
	origin = null
	return ..()

/datum/beam/proc/Draw(animate_time = 0)
	if(SEND_SIGNAL(src, COMSIG_BEAM_BEFORE_DRAW) & BEAM_CANCEL_DRAW)
		return
	var/origin_px = (isnull(override_origin_pixel_x) ? origin.pixel_x : override_origin_pixel_x) + origin.pixel_x
	var/origin_py = (isnull(override_origin_pixel_y) ? origin.pixel_y : override_origin_pixel_y) + origin.pixel_y
	var/target_px = (isnull(override_target_pixel_x) ? target.pixel_x : override_target_pixel_x) + target.pixel_x
	var/target_py = (isnull(override_target_pixel_y) ? target.pixel_y : override_target_pixel_y) + target.pixel_y
	if(istype(origin, /mob/living/simple_animal/hostile/retaliate/troll))
		origin_px += 32
	if(istype(target, /mob/living/simple_animal/hostile/retaliate/troll))
		target_px += 32

	var/ox = origin.x * ICON_SIZE_X + origin_px
	var/oy = origin.y * ICON_SIZE_Y + origin_py
	var/tx = target.x * ICON_SIZE_X + target_px
	var/ty = target.y * ICON_SIZE_Y + target_py
	var/DX = tx - ox
	var/DY = ty - oy
	var/length = round(sqrt(DX ** 2 + DY ** 2))
	var/Angle = get_pixel_angle(DY, DX)
	var/matrix/rot_matrix = matrix()
	rot_matrix.Turn(Angle)

	var/first_draw = !glide_to
	var/interrupted = world.time < glide_start + glide_duration
	var/old_length
	var/start_scale = 1
	var/old_angle
	var/matrix/old_rotation
	if(!animate || !glide_to)
		animate_time = 0
	glide_from = animate_time ? get_last_geometry() : null
	if(animate_time)
		var/old_dx = glide_from["tx"] - glide_from["ox"]
		var/old_dy = glide_from["ty"] - glide_from["oy"]
		old_length = round(sqrt(old_dx ** 2 + old_dy ** 2))
		old_angle = get_pixel_angle(old_dy, old_dx)
		// Avoid distorted transforms on sharp turns, including reversals.
		var/angle_delta = abs(Angle - old_angle)
		if(stretch_to_endpoints && length)
			start_scale = old_length / length
			if(!old_length)
				old_angle = Angle
		if(stretch_to_endpoints || min(angle_delta, 360 - angle_delta) < 90)
			old_rotation = matrix()
			old_rotation.Scale(1, start_scale)
			old_rotation.Turn(old_angle)
	glide_to = list("ox" = ox, "oy" = oy, "tx" = tx, "ty" = ty)
	glide_start = world.time
	glide_duration = animate_time
	var/list/old_elements = elements
	elements = list()
	var/turf/origin_turf = get_turf(origin)
	//get z list
	var/list/z_levels = list(origin.z)
	if(render_on_z_levels && origin.z != target.z)
		var/z_step = origin.z < target.z ? 1 : -1
		for(var/z = origin.z + z_step; (z_step > 0 ? z <= target.z : z >= target.z); z += z_step)
			z_levels += z

	for(var/N in 0 to length-1 step 32)//-1 as we want < not <=, but we want the speed of X in Y to Z and step X
		if(QDELETED(src))
			break
		//Calculate pixel offsets (If necessary)
		var/Pixel_x
		var/Pixel_y
		if(DX == 0)
			Pixel_x = 0
		else
			Pixel_x = round(sin(Angle)+32*sin(Angle)*(N+16)/32)
		if(DY == 0)
			Pixel_y = 0
		else
			Pixel_y = round(cos(Angle)+32*cos(Angle)*(N+16)/32)
		//Position the effect so the beam is one continous line
		var/final_x = origin_turf.x
		var/final_y = origin_turf.y
		if(abs(Pixel_x)>32)
			final_x += Pixel_x > 0 ? round(Pixel_x/32) : CEILING(Pixel_x/32, 1)
			Pixel_x %= 32
		if(abs(Pixel_y)>32)
			final_y += Pixel_y > 0 ? round(Pixel_y/32) : CEILING(Pixel_y/32, 1)
			Pixel_y %= 32

		var/turf/check_turf = locate(final_x, final_y, origin.z)
		var/is_open_space = istype(check_turf, /turf/open/openspace)

		var/icon/terminal_icon = null
		if(N+32>length)
			terminal_icon = new(icon, icon_state)
			var/cut_row = length - N
			terminal_icon.DrawBox(null, 1, cut_row, 32, 32)
			// Soft alpha falloff so the tip isn't a hard line.
			var/fade_height = min(4, cut_row - 1)
			if(fade_height > 0)
				var/icon/alpha_mask = new(icon, icon_state)
				alpha_mask.DrawBox(rgb(255, 255, 255, 255), 1, 1, 32, 32)
				var/band_start = cut_row - fade_height
				for(var/y in band_start to cut_row - 1)
					var/from_tip = (cut_row - 1) - y // 0 at the tip row, fade_height-1 furthest back
					var/a = round(255 * (from_tip + 1) / (fade_height + 1), 1)
					alpha_mask.DrawBox(rgb(255, 255, 255, a), 1, y, 32, y)
				alpha_mask.DrawBox(null, 1, cut_row, 32, 32)
				terminal_icon.Blend(alpha_mask, ICON_MULTIPLY)

		for(var/z_level in z_levels)
			if(z_level < origin.z && !is_open_space)
				continue

			var/turf/segment_turf = locate(final_x, final_y, z_level)
			if(!segment_turf)
				continue
			var/obj/effect/ebeam/segment = new beam_type(segment_turf, src)
			elements += segment
			segment.beam_offset = N
			segment.plane = visuals.plane
			if(terminal_icon)
				segment.icon = terminal_icon
				segment.color = beam_color
			else
				segment.vis_contents += visuals
			if(emissive)
				segment.add_overlay(emissive_appearance(terminal_icon ? terminal_icon : icon, terminal_icon ? "" : icon_state))
			var/end_x = origin_px + Pixel_x
			var/end_y = origin_py + Pixel_y
			if(!animate_time)
				segment.transform = rot_matrix
				segment.pixel_x = end_x
				segment.pixel_y = end_y
				if(first_draw && fade_in_time > 0)
					var/full_alpha = segment.alpha
					segment.alpha = 0
					animate(segment, alpha = full_alpha, time = fade_in_time)
				continue

			var/old_pos = stretch_to_endpoints ? (N + 17) * start_scale : min(N + 16, old_length)
			segment.pixel_x = round(glide_from["ox"] + sin(old_angle) * old_pos - final_x * ICON_SIZE_X)
			segment.pixel_y = round(glide_from["oy"] + cos(old_angle) * old_pos - final_y * ICON_SIZE_Y)
			segment.transform = old_rotation ? old_rotation : rot_matrix
			var/end_alpha = segment.alpha
			if(!stretch_to_endpoints && N >= old_length)
				segment.alpha = 0
			animate(segment, pixel_x = end_x, pixel_y = end_y, transform = rot_matrix, alpha = end_alpha, time = animate_time, flags = stretch_to_endpoints ? ANIMATION_LINEAR_TRANSFORM : 0)

	// A single offset may have segments on several levels. Retire each by distance.
	for(var/obj/effect/ebeam/dying as anything in old_elements)
		if(QDELETED(dying))
			continue
		if(stretch_to_endpoints || !animate_time || interrupted || dying.beam_offset < length || istype(dying, /obj/effect/ebeam/reacting))
			qdel(dying)
			continue
		dying.cut_overlays()
		animate(dying, pixel_x = tx - dying.x * ICON_SIZE_X, pixel_y = ty - dying.y * ICON_SIZE_Y, transform = old_rotation ? rot_matrix : dying.transform, alpha = 0, time = animate_time)
		QDEL_IN(dying, animate_time)

/// Effect beam object
/obj/effect/ebeam
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	layer = ABOVE_ALL_MOB_LAYER
	anchored = TRUE
	blocks_emissive = EMISSIVE_BLOCK_NONE
	var/datum/beam/owner
	/// Distance in pixels along the beam to the start of this segment.
	var/beam_offset = 0

/obj/effect/ebeam/Initialize(mapload, beam_owner)
	owner = beam_owner
	return ..()

/obj/effect/ebeam/Destroy()
	owner = null
	return ..()

/// A beam subtype used for advanced beams, to react to atoms entering the beam
/obj/effect/ebeam/reacting
	/// If TRUE, atoms that exist in the beam's loc when inited count as "entering" the beam
	var/react_on_init = FALSE
	/// If we can hit multiple times
	var/multiple_hit = TRUE

/obj/effect/ebeam/reacting/Initialize(mapload, beam_owner)
	. = ..()
	var/static/list/loc_connections = list(
		COMSIG_ATOM_ENTERED = PROC_REF(on_entered),
		COMSIG_ATOM_EXITED = PROC_REF(on_exited),
		COMSIG_TURF_CHANGE = PROC_REF(on_turf_change),
	)
	AddElement(/datum/element/connect_loc, loc_connections)

	if(!isturf(loc) || isnull(owner) || mapload || !react_on_init)
		return

	for(var/atom/movable/existing as anything in loc)
		beam_entered(existing)

/obj/effect/ebeam/reacting/proc/on_entered(datum/source, atom/movable/entered)
	SIGNAL_HANDLER

	if(isnull(owner))
		return

	beam_entered(entered)

/obj/effect/ebeam/reacting/proc/on_exited(datum/source, atom/movable/exited)
	SIGNAL_HANDLER

	if(isnull(owner))
		return

	beam_exited(exited)

/obj/effect/ebeam/reacting/proc/on_turf_change(datum/source, path, new_baseturfs, flags, list/datum/callback/post_change_callbacks)
	SIGNAL_HANDLER

	if(isnull(owner))
		return

	beam_turfs_changed(post_change_callbacks)

/// Some atom entered the beam's line
/obj/effect/ebeam/reacting/proc/beam_entered(atom/movable/entered)
	SHOULD_CALL_PARENT(TRUE)
	SEND_SIGNAL(owner, COMSIG_BEAM_ENTERED, src, entered)

/// Some atom exited the beam's line
/obj/effect/ebeam/reacting/proc/beam_exited(atom/movable/exited)
	SHOULD_CALL_PARENT(TRUE)
	SEND_SIGNAL(owner, COMSIG_BEAM_EXITED, src, exited)

/// Some turf the beam covers has changed to a new turf type
/obj/effect/ebeam/reacting/proc/beam_turfs_changed(list/datum/callback/post_change_callbacks)
	SHOULD_CALL_PARENT(TRUE)
	SEND_SIGNAL(owner, COMSIG_BEAM_TURFS_CHANGED, post_change_callbacks)

/**
 * This is what you use to start a beam. Example: origin.Beam(target, args). **Store the return of this proc if you don't set maxdist or time, you need it to delete the beam.**
 *
 * Unless you're making a custom beam effect (see the beam_type argument), you won't actually have to mess with any other procs. Make sure you store the return of this Proc, you'll need it
 * to kill the beam.
 * **Arguments:**
 * BeamTarget: Where you're beaming to. The origin is the atom calling this proc.
 * icon_state: What the beam's icon_state is. The datum effect isn't the ebeam object, it doesn't hold any icon and isn't type dependent.
 * icon: What the beam's icon file is. Don't change this, man. All beam icons should be in beam.dmi anyways.
 * maxdistance: how far the beam will go before stopping itself. Used mainly for two things: preventing lag if the beam may go in that direction and setting a range to abilities that use beams.
 * beam_type: The type of your custom beam. This is for adding other wacky stuff for your beam only. Most likely, you won't (and shouldn't) change it.
 * animate: Set FALSE to snap to moving endpoints.
 * glide_seed: Pixel coordinates from a previous beam's get_last_geometry().
 * glide_time: Duration in deciseconds for the initial glide from glide_seed.
 * render_on_z_levels: If TRUE, renders the beam on all Z-levels between origin and target. Defaults to TRUE.
 */
/atom/proc/Beam(atom/BeamTarget,
	icon_state = "1-full",
	icon = 'icons/effects/beam.dmi',
	time = 50,
	max_distance = 10,
	beam_type = /obj/effect/ebeam,
	beam_color = null,
	emissive = TRUE,
	beam_layer = ABOVE_ALL_MOB_LAYER,
	beam_plane = GAME_PLANE_UPPER,
	invisibility = null,
	mana_pool = null,
	override_origin_pixel_x = null,
	override_origin_pixel_y = null,
	override_target_pixel_x = null,
	override_target_pixel_y = null,
	render_on_z_levels = FALSE,
	animate = TRUE,
	list/glide_seed = null,
	glide_time = 0,
)
	var/datum/beam/newbeam = new(src, BeamTarget, icon, icon_state, time, max_distance, beam_type, beam_color, emissive, beam_layer, beam_plane, invisibility, mana_pool, override_origin_pixel_x, override_origin_pixel_y, override_target_pixel_x, override_target_pixel_y, render_on_z_levels, animate)
	newbeam.inherit_glide(glide_seed, glide_time)
	INVOKE_ASYNC(newbeam, TYPE_PROC_REF(/datum/beam, Start))
	return newbeam
