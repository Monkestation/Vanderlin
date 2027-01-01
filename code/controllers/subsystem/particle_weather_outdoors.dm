/datum/time_of_day
	var/name = ""
	var/sky_opacity = 0.46
	var/color = ""
	var/start = 6 HOURS // 6:00 am

/datum/time_of_day/dawn
	name = DAWN
	color = list("#394579", "#49385d", "#3a1537")
	start = 6 HOURS

/datum/time_of_day/sunrise
	sky_opacity = 0.75
	name = "Sunrise"
	color = "#F598AB"
	start = 7 HOURS

/datum/time_of_day/daytime
	sky_opacity = 0.9
	name = "Daytime"
	color = list("#dbbfbf", "#ddd7bd", "#add1b0", "#a4c0ca", "#ae9dc6", "#d09fbf")
	start = 8 HOURS

/datum/time_of_day/sunset
	sky_opacity = 0.75
	name = "Sunset"
	color = "#ff8a63"
	start = 16 HOURS

/datum/time_of_day/dusk
	sky_opacity = 0.56
	name = DUSK
	color = list("#c26f56", "#c05271", "#b84933")
	start = 17 HOURS

/datum/time_of_day/midnight
	name = "Midnight"
	color = list("#100a18", "#0c0412", "#0f0012")
	start = 18 HOURS

GLOBAL_LIST_EMPTY(SUNLIGHT_QUEUE_WORK)   /* turfs to be stateChecked */
GLOBAL_LIST_EMPTY(SUNLIGHT_QUEUE_UPDATE) /* turfs to have their colors updated via corners (filter out the unroofed dudes) */
GLOBAL_LIST_EMPTY(SUNLIGHT_QUEUE_CORNER) /* turfs to have their color/lights/etc updated */

SUBSYSTEM_DEF(outdoor_effects)
	name = "Outdoor Weather Calc"
	wait = LIGHTING_INTERVAL
	flags = SS_TICKER
	init_order = INIT_ORDER_OUTDOOR_EFFECTS
	var/list/atom/movable/screen/plane_master/weather_effect/weather_planes_need_vis = list()

	var/list/atom/movable/screen/plane_master/sunlight/sunlighting_planes = list()
	var/datum/time_of_day/current_step_datum
	var/datum/time_of_day/next_step_datum
	var/list/mutable_appearance/sunlight_overlays

	/// RGB and coverage are shared by all viewers, including those joining mid-transition.
	var/list/sky_from
	var/list/sky_to
	var/sky_start
	var/sky_duration = 0
	var/sky_opacity = 0
	var/sky_lum = 0
	var/picked_color
	//Ensure midnight is the liast step
	var/list/datum/time_of_day/time_cycle_steps = list(
		new /datum/time_of_day/dawn(),
		new /datum/time_of_day/sunrise(),
		new /datum/time_of_day/daytime(),
		new /datum/time_of_day/sunset(),
		new /datum/time_of_day/dusk(),
		new /datum/time_of_day/midnight()
	)
	var/alist/turf_weather_affectable_z_levels = alist()
	var/last_override

	var/static/mutable_appearance/global_weather_effect

/datum/controller/subsystem/outdoor_effects/Initialize(timeofday)
	#ifdef FORCE_RANDOM_WORLD_GEN
	return ..()
	#endif
	if(!initialized)
		setup_weather_effect()
		for(var/zlevel in SSmapping.levels_by_trait(ZTRAIT_WEATHER_STUFF))
			if(SSmapping.level_trait(zlevel, ZTRAIT_IGNORE_WEATHER_TRAIT))
				continue
			turf_weather_affectable_z_levels[zlevel] = TRUE
		get_time_of_day()
		InitializeTurfs()
		initialized = TRUE
	fire(FALSE, TRUE)
	..()

/datum/controller/subsystem/outdoor_effects/stat_entry(msg)
	msg = "W:[length(GLOB.SUNLIGHT_QUEUE_WORK)]|U:[length(GLOB.SUNLIGHT_QUEUE_UPDATE)]|C:[length(GLOB.SUNLIGHT_QUEUE_CORNER)]"
	return ..()

/datum/controller/subsystem/outdoor_effects/proc/InitializeTurfs(list/targets)
	var/list/sunlight_z = SSmapping.levels_by_trait(ZTRAIT_TOWN) + \
		SSmapping.levels_by_trait(ZTRAIT_CENTCOM) + \
		SSmapping.levels_by_trait(ZTRAIT_OUTLAND)

	for(var/z in sunlight_z)
		if(SSmapping.level_trait(z, ZTRAIT_IGNORE_WEATHER_TRAIT))
			continue
		GLOB.SUNLIGHT_QUEUE_WORK += Z_TURFS(z)

/// Resolve the phase from the current clock, including backwards jumps and round start.
/datum/controller/subsystem/outdoor_effects/proc/get_time_of_day(immediate = FALSE)
	var/time = station_time()
	switch(GLOB.todoverride)
		if(DAWN)
			time = SSnightshift.nightshift_dawn_start
		if(DAY)
			time = SSnightshift.nightshift_day_start
		if(DUSK)
			time = SSnightshift.nightshift_dusk_start
		if(NIGHT)
			time = SSnightshift.nightshift_start_time

	var/index = length(time_cycle_steps)
	while(index > 0 && time < time_cycle_steps[index].start)
		index--
	if(!index)
		index = length(time_cycle_steps)
	var/datum/time_of_day/new_step = time_cycle_steps[index]
	var/override_changed = last_override != GLOB.todoverride
	if(!immediate && !override_changed && current_step_datum == new_step)
		if(sky_from)
			update_sky_lum()
		return

	// Only a natural transition should fade from the previous phase.
	var/fade = !immediate && !override_changed && new_step == next_step_datum && time >= new_step.start && time - new_step.start < 1 MINUTES
	last_override = GLOB.todoverride
	next_step_datum = time_cycle_steps[index == length(time_cycle_steps) ? 1 : index + 1]
	if(current_step_datum != new_step)
		current_step_datum = new_step
		picked_color = islist(new_step.color) ? pick(new_step.color) : new_step.color

	var/list/channels = rgb2num(picked_color)
	sky_from = fade ? current_sky_matrix() : null
	sky_to = list(
		channels[1] / 255, 0, 0, 0,
		0, channels[2] / 255, 0, 0,
		0, 0, channels[3] / 255, 0,
		0, 0, 0, current_step_datum.sky_opacity,
		0, 0, 0, 0,
	)
	sky_start = world.time
	sky_duration = sky_from ? min(1 HOURS / SSticker.station_time_rate_multiplier, daytimeDiff(time, next_step_datum.start)) : 0
	update_sky_lum()
	for(var/atom/movable/screen/plane_master/sunlight/sky in sunlighting_planes)
		tint_sky(sky)

/* set sunlight color + add weather effect to clients */
/datum/controller/subsystem/outdoor_effects/fire(resumed, init_tick_checks)
	MC_SPLIT_TICK_INIT(3)
	if(!init_tick_checks)
		MC_SPLIT_TICK
	var/i = 0

	//Add our weather particle obj to any new weather screens
	if(SSParticleWeather.initialized)
		for(i in 1 to length(weather_planes_need_vis))
			var/atom/movable/screen/plane_master/weather_effect/W = weather_planes_need_vis[i]
			if(W)
				W.vis_contents |= SSParticleWeather.getweatherEffect()
			if(init_tick_checks)
				CHECK_TICK
			else if (MC_TICK_CHECK)
				break
		if(i)
			weather_planes_need_vis.Cut(1, i+1)
			i = 0

	for(i in 1 to length(GLOB.SUNLIGHT_QUEUE_WORK))
		var/turf/T = GLOB.SUNLIGHT_QUEUE_WORK[i]
		if(T)
			T.update_sky_and_weather_states()
			if(T.outdoor_effect)
				// this may be causing some trivial GC fails for outdoor_effect
				// but that doesn't seem to cause much of a performance impact in my testing
				// if that changes, use |= instead of +=, and if that's still too slow
				// then add a flag on outdoor_effect to prevent duplicate queueing
				GLOB.SUNLIGHT_QUEUE_UPDATE += T.outdoor_effect

		if(init_tick_checks)
			CHECK_TICK
		else if (MC_TICK_CHECK)
			break
	if(i)
		GLOB.SUNLIGHT_QUEUE_WORK.Cut(1, i+1)
		i = 0

	if(!init_tick_checks)
		MC_SPLIT_TICK

	for (i in 1 to length(GLOB.SUNLIGHT_QUEUE_UPDATE))
		var/atom/movable/outdoor_effect/U = GLOB.SUNLIGHT_QUEUE_UPDATE[i]
		if(U)
			U.process_state()
			update_outdoor_effect_overlays(U)

		if(init_tick_checks)
			CHECK_TICK
		else if (MC_TICK_CHECK)
			break
	if (i)
		GLOB.SUNLIGHT_QUEUE_UPDATE.Cut(1, i+1)
		i = 0


	if(!init_tick_checks)
		MC_SPLIT_TICK

	// this list can get REALLY LONG so we do this to avoid list copies
	for (i in 1 to length(GLOB.SUNLIGHT_QUEUE_CORNER))
		var/turf/T = GLOB.SUNLIGHT_QUEUE_CORNER[i]
		T.turf_flags &= ~TURF_SUNLIGHT_QUEUED
		var/atom/movable/outdoor_effect/U = T.outdoor_effect

		/* if we haven't initialized but we are affected, create new and check state */
		if(!U)
			T.outdoor_effect = new /atom/movable/outdoor_effect(T)
			T.update_sky_and_weather_states()
			U = T.outdoor_effect

			/* in case we aren't indoor somehow, wack us into the proc queue, we will be skipped on next indoor check */
			if(U.state != SKY_BLOCKED)
				GLOB.SUNLIGHT_QUEUE_UPDATE += U // no need for |= because we just made U

		if(U.state != SKY_BLOCKED)
			continue

		//This might need to be run more liberally
		update_outdoor_effect_overlays(U)

		if(init_tick_checks)
			CHECK_TICK
		else if (MC_TICK_CHECK)
			break

	if (i)
		GLOB.SUNLIGHT_QUEUE_CORNER.Cut(1, i+1)
		i = 0

	get_time_of_day()

/datum/controller/subsystem/outdoor_effects/proc/current_sky_matrix()
	if(!sky_from || !sky_duration || world.time >= sky_start + sky_duration)
		return sky_to
	var/progress = (world.time - sky_start) / sky_duration
	var/list/result = sky_to.Copy()
	for(var/index in list(1, 6, 11, 16))
		result[index] = LERP(sky_from[index], sky_to[index], progress)
	return result

/datum/controller/subsystem/outdoor_effects/proc/update_sky_lum()
	var/list/tint = current_sky_matrix()
	sky_opacity = tint[16]
	sky_lum = sky_opacity * (tint[1] + tint[6] + tint[11]) / 3
	if(tint == sky_to)
		sky_from = null

/datum/controller/subsystem/outdoor_effects/proc/tint_sky(atom/movable/screen/plane_master/sunlight/sky)
	animate(sky)
	sky.color = current_sky_matrix()
	var/remaining = sky_start + sky_duration - world.time
	if(remaining > 0)
		animate(sky, color = sky_to, time = remaining)

// Updates overlays and vis_contents for outdoor effects
/datum/controller/subsystem/outdoor_effects/proc/update_outdoor_effect_overlays(atom/movable/outdoor_effect/OE)
	var/mutable_appearance/MA
	if ((OE.state != SKY_BLOCKED) || istype(OE.source_turf, /turf/closed/sea_fog))
		MA = get_sunlight_overlay(1, 1, 1, 1) /* fully lit */
		OE.sky_exposure = 1
	else
		MA = OE.diffused_sky()

	OE.sunlight_overlay = MA
	//Get weather overlay if not weatherproof
	if(!OE.sky_exposure)
		OE.overlays = OE.weatherproof ? null : global_weather_effect
	else
		OE.overlays = OE.weatherproof ? list(MA) : list(MA, global_weather_effect)
	OE.luminosity = MA.luminosity

//Retrieve an overlay from the list - create if necessary
/datum/controller/subsystem/outdoor_effects/proc/get_sunlight_overlay(fr = 0, fg = 0, fb = 0, fa = 0)
	var/index = jointext(args, "|") // using = 0 ensures that the index still works even if we don't pass all args
	if(!sunlight_overlays?[index])
		LAZYSET(sunlight_overlays, index, create_sunlight_overlay(fr, fg, fb, fa))
	return sunlight_overlays[index]

//get our weather overlay
/datum/controller/subsystem/outdoor_effects/proc/setup_weather_effect()
	var/mutable_appearance/MA = new /mutable_appearance()
	MA.icon = 'icons/effects/weather_overlay.dmi'
	MA.icon_state = "weather_overlay"
	MA.plane = WEATHER_OVERLAY_PLANE
	MA.blend_mode = BLEND_OVERLAY
	MA.invisibility = INVISIBILITY_LIGHTING
	global_weather_effect = MA

//Create an overlay appearance from corner values
/datum/controller/subsystem/outdoor_effects/proc/create_sunlight_overlay(fr, fg, fb, fa)
	var/mutable_appearance/MA = new /mutable_appearance()
	MA.icon = LIGHTING_ICON
	MA.icon_state = null
	MA.plane = SUNLIGHTING_PLANE
	MA.blend_mode = BLEND_OVERLAY
	MA.appearance_flags = RESET_COLOR | RESET_ALPHA | RESET_TRANSFORM
	MA.invisibility = INVISIBILITY_LIGHTING
	MA.luminosity = max(fr, fg, fb, fa) > 0
	// The lighting sprite encodes SW, SE, NW and NE in RGBA. Convert
	// coverage to alpha so sheltered corners preserve their local lights.
	MA.color = list(
		0, 0, 0, fr,
		0, 0, 0, fg,
		0, 0, 0, fb,
		0, 0, 0, fa,
		1, 1, 1, 0,
	)
	return MA
