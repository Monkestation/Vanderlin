// Roof edges queue nearby receivers. Each indoor tile samples visible sky
// at its four corners and reuses the shared day/night color overlay.

/obj/proc/weather_act_on(weather_trait, severity)
	return

/atom/movable/outdoor_effect
	name = "outdoor effect"
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	anchored = TRUE
	appearance_flags = RESET_COLOR | RESET_ALPHA | RESET_TRANSFORM
	plane = WEATHER_EFFECT_PLANE

	var/state = SKY_VISIBLE	// If we can see the see the sky, are blocked, or we have a blocked neighbour (SKY_BLOCKED/VISIBLE/VISIBLE_BORDER)
	var/weatherproof = FALSE // If we have a weather overlay

	var/turf/source_turf
	var/mutable_appearance/sunlight_overlay
	var/sky_exposure = 0
	var/was_border = FALSE

/atom/movable/outdoor_effect/Initialize(mapload)
	. = ..()
	source_turf = loc
	if(source_turf.outdoor_effect)
		qdel(source_turf.outdoor_effect, force = TRUE)
	source_turf.outdoor_effect = src

/atom/movable/outdoor_effect/Destroy(force)
	if(!force)
		return QDEL_HINT_LETMELIVE

	if(was_border)
		source_turf.queue_sky_diffusion()

	//Remove ourselves from our turf
	if(source_turf && source_turf.outdoor_effect == src)
		source_turf.outdoor_effect = null

	return ..()

// Revisit receivers on both sides of a changing roof edge.
#define SKY_REACH 3
#define SKY_FALLOFF(dx, dy) (1 - min(1, sqrt((dx)**2 + (dy)**2 - 0.5) / SKY_REACH))

/atom/movable/outdoor_effect/proc/process_state()
	if(was_border || state == SKY_VISIBLE_BORDER)
		source_turf.queue_sky_diffusion()
	was_border = state == SKY_VISIBLE_BORDER

/turf/proc/queue_sky_diffusion()
	for(var/turf/target in range(SKY_REACH, src))
		if(target.turf_flags & TURF_SUNLIGHT_QUEUED || target.outdoor_effect?.state)
			continue
		target.turf_flags |= TURF_SUNLIGHT_QUEUED
		GLOB.SUNLIGHT_QUEUE_CORNER += target

/atom/movable/outdoor_effect/proc/diffused_sky()
	var/turf/tile = source_turf
	var/sw = 0
	var/se = 0
	var/nw = 0
	var/ne = 0
	if(!IS_OPAQUE_TURF(tile))
		var/old_lum = tile.luminosity
		tile.luminosity = SKY_REACH
		for(var/turf/emitter in view(SKY_REACH, tile))
			if(!emitter.outdoor_effect?.state || IS_OPAQUE_TURF(emitter))
				continue
			var/dx = emitter.x - tile.x
			var/dy = emitter.y - tile.y
			sw = max(sw, SKY_FALLOFF(dx + 0.5, dy + 0.5))
			se = max(se, SKY_FALLOFF(dx - 0.5, dy + 0.5))
			nw = max(nw, SKY_FALLOFF(dx + 0.5, dy - 0.5))
			ne = max(ne, SKY_FALLOFF(dx - 0.5, dy - 0.5))
		tile.luminosity = old_lum
	sky_exposure = (sw + se + nw + ne) / 4
	return SSoutdoor_effects.get_sunlight_overlay(sw, se, nw, ne)

#undef SKY_REACH
#undef SKY_FALLOFF

/* Related object changes */
/* I moved this here to consolidate sunlight changes as much as possible, so its easily disabled */

/* area fuckery */
/area/var/turf/pseudo_roof

/* turf fuckery */
/turf/var/tmp/atom/movable/outdoor_effect/outdoor_effect /* a turf's sunlight overlay */
/turf/var/tmp/is_being_weathered = FALSE // if we're in the weathered_turfs list or not
/turf/var/turf/pseudo_roof /* our roof turf - may be a path for top z level, or a ref to the turf above*/

//non-weatherproof turfs
/turf/var/weatherproof = TRUE
/turf/open/openspace/weatherproof = FALSE

/turf/proc/reassess_stack()
	if(!SSlighting.initialized && !SSoutdoor_effects.initialized)
		return

	/* remove roof refs (not path for psuedo roof) so we can recalculate it */
	if(pseudo_roof && !ispath(pseudo_roof))
		pseudo_roof = null

	var/list/SunlightUpdates = list()

	//Add ourselves (we might not have corners initialized, and this handles it)
	SunlightUpdates += src

	for(var/datum/lighting_corner/corner in corners)
		SunlightUpdates |= corner.masters

	GLOB.SUNLIGHT_QUEUE_WORK += SunlightUpdates

	var/turf/T = GET_TURF_BELOW(src)
	if(T)
		T.reassess_stack()

/* check ourselves and neighbours to see what outdoor effects we need */
/* turf won't initialize an outdoor_effect if sky_blocked*/
/turf/proc/update_sky_and_weather_states()
	var/TempState

	var/sky_visible = is_sky_visible()
	var/turf_weatherproof = is_weatherproof()
	if(!sky_visible)/* roofed, so turn off the lights */
		TempState = SKY_BLOCKED
	else
		TempState = SKY_VISIBLE
		for(var/turf/closed/closed_neighbor in orange(1, src)) // use byond's built-in type filtering for speed
			TempState = SKY_VISIBLE_BORDER
			break
		if(TempState != SKY_VISIBLE_BORDER)
			for(var/turf/open/open_neighbor in orange(1, src)) // once again, use orange instead of RANGE_TURFS for the built-in type filtering
				if(!open_neighbor.is_sky_visible()) /* if we have a single roofed/indoor neighbour, we are a border */
					TempState = SKY_VISIBLE_BORDER
					break

	/* if border or indoor, initialize. Set sunlight state if valid */
	if(!outdoor_effect && (TempState != SKY_BLOCKED || !turf_weatherproof))
		outdoor_effect = new /atom/movable/outdoor_effect(src)
	if(outdoor_effect)
		outdoor_effect.state = TempState
		outdoor_effect.weatherproof = turf_weatherproof
		if(turf_weatherproof) // we're weatherproof so make sure we're not being weathered
			if(turf_flags & TURF_BEING_WEATHERED) // only remove it from the list if we're sure it's already in it
				SSParticleWeather.weathered_turfs -= src
				turf_flags &= ~TURF_BEING_WEATHERED
		else if(SSoutdoor_effects.turf_weather_affectable_z_levels[z]) // not weatherproof, enable weathering if allowed
			turf_flags |= TURF_BEING_WEATHERED
			SSParticleWeather.weathered_turfs += src

/// Do this turf and all the turfs above it in the z-stack allow sunlight through?
/turf/proc/is_sky_visible()
	// rare for this to be true but it overrides everything else
	if (pseudo_roof)
		return FALSE
	var/turf/ceiling = _GET_TURF_ABOVE_UNSAFE(src)
	if(ceiling)
		return ceiling.is_sky_visible_through()
	else
		var/area/turf_area = loc
		if(!turf_area.outdoors)
			return FALSE
	return TRUE

/// Does this turf allow the turf below to see the sky?
/// Equivalent to is_sky_visible(recursionStarted = TRUE) in the old format.
/turf/proc/is_sky_visible_through()
	if(!istransparentturf(src))
		return FALSE
	for(var/obj/structure/thing in src)
		if(thing.weatherproof)
			return FALSE
	return is_sky_visible()

/// Does this turf, or ANY turf in the Z-stack above it, block weather effects?
/turf/proc/is_weatherproof()
	// rare for this to be true
	if (pseudo_roof)
		return TRUE
	var/turf/ceiling = _GET_TURF_ABOVE_UNSAFE(src)
	if(ceiling)
		return ceiling.is_weatherproof_ceiling()
	var/area/turf_area = loc
	return !turf_area.outdoors // if this runtimes because a turf isn't in an area i'll just die

/turf/closed/is_weatherproof() // skip checks for this. refactor if you ever allow closed turfs to let weather through ig
	return TRUE

/// Does this turf block the ones below it from receiving weather effects?
/// Equivalent to is_weatherproof(recursionStarted = TRUE) in the old format.
/turf/proc/is_weatherproof_ceiling()
	// due to the type overrides of this proc we can assume src is never a closed turf
	if(weatherproof) // turf weatherproof only applies for passing weather downwards
		return TRUE
	// not inherently weatherproof
	for(var/obj/structure/thing in src) // check for weather blockers (tent walls, etc)
		if(thing.weatherproof)
			return TRUE
	return is_weatherproof() // check our own roof

/turf/closed/is_weatherproof_ceiling() // ditto, skip checks for this.
	return TRUE
