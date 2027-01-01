/datum/particle_weather/fog
	name = "Fog"
	desc = "Banks of mist drift across the land."
	forecast_tag = "fog"
	target_trait = PARTICLEWEATHER_FOG
	particleEffectType = null
	var/list/sheets = list()
	var/transition_end
	var/fading = FALSE

/datum/particle_weather/fog/start()
	if(running)
		return
	var/wind = pick(-1, 1)
	sheets += new /obj/effect/abstract/fog_sheet(null, "bank", "#73899c", 60, 1, wind, 48 SECONDS)
	sheets += new /obj/effect/abstract/fog_sheet(null, "ribbons", "#a0bdb5", 54, 2, -wind, 28 SECONDS)
	sheets += new /obj/effect/abstract/fog_sheet(null, "wisps", "#d2d9dd", 45, 3, wind, 16 SECONDS)
	transition_end = world.time + 15 SECONDS
	. = ..()
	SEND_SIGNAL(SSParticleWeather, COMSIG_FOG_CHANGED)

/datum/particle_weather/fog/wind_down()
	fading = TRUE
	transition_end = world.time + 15 SECONDS
	SEND_SIGNAL(SSParticleWeather, COMSIG_FOG_CHANGED)
	addtimer(CALLBACK(src, PROC_REF(end)), 15 SECONDS)

/datum/particle_weather/fog/Destroy()
	SEND_SIGNAL(SSParticleWeather, COMSIG_FOG_CHANGED)
	QDEL_LIST(sheets)
	return ..()

/datum/particle_weather/fog/try_weather_act(mob/living/L)
	return

/datum/particle_weather/fog/weather_obj_act(obj/L)
	return
