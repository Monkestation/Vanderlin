PROCESSING_SUBSYSTEM_DEF(pollution)
	name = "Pollution"
	init_order = INIT_ORDER_AIR //Before atoms, because the emitters may need to know the singletons
	flags = SS_BACKGROUND
	runlevels = RUNLEVEL_GAME | RUNLEVEL_POSTGAME
	wait = 0.2 SECONDS

	theatrical_msg = "Covering nose..."

	/// Associative list of types of pollutants to their instanced singletons
	var/list/singletons = list()

/datum/controller/subsystem/processing/pollution/Initialize()
	//Initialize singletons
	for(var/datum/pollutant/pollutant_cast as anything in subtypesof(/datum/pollutant))
		if(!initial(pollutant_cast.name))
			continue
		singletons[pollutant_cast] = new pollutant_cast()
	return ..()
