/area/outdoors/wilderness
	name = "coastwood"
	icon = 'icons/turf/areas/forest.dmi'
	icon_state = "woods"
	droning_index = DRONING_FOREST_DAY
	droning_index_night = DRONING_FOREST_NIGHT
	ambient_index = AMBIENCE_BIRDS
	ambient_index_night = AMBIENCE_FOREST
	background_track = 'sound/music/area/forest.ogg'
	background_track_dusk = 'sound/music/area/septimus.ogg'
	background_track_night = 'sound/music/area/forestnight.ogg'
	soundenv = 15
	ambush_times = list(NIGHT,DAWN,DUSK,DAY)
	ambush_types = list(
		/turf/open/floor/grass,
		/turf/open/floor/dirt,
	)

	ambush_mobs = list(
		new /datum/ambush_config/wolf_pack = 15,
		new /datum/ambush_config/lone_troll = 10,
		new /datum/ambush_config/troll_and_wolves = 8,
		new /datum/ambush_config/goblin_ambush_party = 15,
		new /datum/ambush_config/goblin_raid_party = 8,
		new /datum/ambush_config/raccoon_swarm = 20,
		new /datum/ambush_config/mole_pack = 15,
		new /datum/ambush_config/deserter_patrol = 12,
		new /datum/ambush_config/highwayman_duo = 10,
		new /datum/ambush_config/highwayman_gang = 6,
		new /datum/ambush_config/mixed_wildlife = 15,
	)
	first_time_text = "THE SOUTHERN COASTWOODS"
	custom_area_sound = 'sound/misc/stings/ForestSting.ogg'
	converted_type = /area/indoors/shelter/woods
	threat_region = THREAT_REGION_WOODS


/area/outdoors/wilderness/plains
	name = "coastwoodplains"
	icon = 'icons/turf/areas/forest.dmi'
	icon_state = "woods"
	droning_index = DRONING_FOREST_DAY
	droning_index_night = DRONING_FOREST_NIGHT
	ambient_index = AMBIENCE_BIRDS
	ambient_index_night = AMBIENCE_FOREST
	background_track = 'sound/music/area/forest.ogg'
	background_track_dusk = 'sound/music/area/septimus.ogg'
	background_track_night = 'sound/music/area/forestnight.ogg'
	soundenv = 15
	ambush_times = list(NIGHT,DAWN,DUSK,DAY)
	ambush_types = list(
		/turf/open/floor/grass,
		/turf/open/floor/dirt,
	)

	ambush_mobs = list(
		new /datum/ambush_config/wolf_pack = 15,
		new /datum/ambush_config/lone_troll = 10,
		new /datum/ambush_config/troll_and_wolves = 8,
		new /datum/ambush_config/goblin_ambush_party = 15,
		new /datum/ambush_config/goblin_raid_party = 8,
		new /datum/ambush_config/raccoon_swarm = 20,
		new /datum/ambush_config/mole_pack = 15,
		new /datum/ambush_config/deserter_patrol = 12,
		new /datum/ambush_config/highwayman_duo = 10,
		new /datum/ambush_config/highwayman_gang = 6,
		new /datum/ambush_config/mixed_wildlife = 15,
	)
	first_time_text = "THE COASTWOOD PLAINS"
	custom_area_sound = 'sound/misc/stings/ForestSting.ogg'
	converted_type = /area/indoors/shelter/woods
	threat_region = THREAT_REGION_WOODS

/area/outdoors/wilderness/outpost
	icon_state = "outpost"
	threat_region = THREAT_REGION_NORTHERN_GROVE

/area/outdoors/wilderness/outpost/vanderlin
	name = "thatchwood outpost"
	first_time_text = "Thatchwood Outpost"
	threat_region = THREAT_REGION_NORTHERN_GROVE
	ambush_mobs = null

/area/outdoors/wilderness/outpost/vanderlin/outskirts
	name = "thatchwood outpost"
	first_time_text = "Thatchwood Outpost Outskirts"
	threat_region = THREAT_REGION_NORTHERN_GROVE
	ambush_mobs = null

/area/outdoors/wilderness/beside_thatchwood

/area/outdoors/wilderness/north
	name = "Northern Coastwood"
/area/outdoors/wilderness/east
	name = "Eastern Coastwood"
/area/outdoors/wilderness/south
	name = "Southern Coastwood"
/area/outdoors/wilderness/central
	name = "Central Coastwood"

/area/outdoors/wilderness/outpost/salem
	name = "salem outpost"
	first_time_text = "Salem Outpost"

/area/indoors/wilderness
	name = "indoors - wilderness"
	icon = 'icons/turf/areas/forest.dmi'
	icon_state = "indoorwild"
	droning_index = DRONING_INDOORS
	droning_index_night = DRONING_INDOORS

/area/indoors/wilderness/tavern
	name = "fermented cackleberry"
	icon_state = "tavern"
	first_time_text = "The Fermented Cackleberry"
	background_track = "sound/blank.ogg"
	background_track_dusk = "sound/blank.ogg"
	background_track_night = "sound/blank.ogg"
	converted_type = /area/outdoors/exposed/tavern

/area/indoors/wilderness/garrison
	name = "garrison"
	icon_state = "garrison"
	background_track = 'sound/music/area/manorgarri.ogg'
	background_track_dusk = null
	background_track_night = null
	background_track_dusk = null
	background_track_night = null
	converted_type = /area/outdoors/exposed/manorgarri

/area/indoors/wilderness/shop
	name = "shop"
	icon_state = "shop"
	background_track = 'sound/music/area/shop.ogg'
	background_track_dusk = null
	background_track_night = null
	converted_type = /area/outdoors/exposed/shop

/area/indoors/wilderness/magic
	name = "Wizard's Tower"
	icon = 'icons/turf/areas/manor.dmi'
	icon_state = "magiciantower"
	ambient_index = AMBIENCE_MYSTICAL
	background_track = 'sound/music/area/magiciantower.ogg'
	background_track_dusk = null
	background_track_night = null
	converted_type = /area/outdoors/exposed/magiciantower

/area/indoors/wilderness/saint_crypt
	name = "Saint's Rest"
	icon_state = "saint_crypt"
	ambient_index = AMBIENCE_DUNGEON
	ambient_index_night = AMBIENCE_DUNGEON
	background_track = 'sound/music/area/churchnight.ogg'
	first_time_text = "SAINT'S REST"

/area/outdoors/wilderness/safe
	ambush_mobs = null
	icon_state = "woods_safe"

/area/outdoors/wilderness/safe/forestguard_fort
	name = "forestguard fort"
	icon_state = "forestguard_outdoors"
	first_time_text = "Forest Garrison Fort"

/area/indoors/wilderness/forestguard
	name = "forestguard camp"
	icon_state = "forestguard_indoors"

/area/indoors/wilderness/forestguard/garrison
	name = "Forest Garrison"
	icon_state = "forestguard_garrison"
	background_track = 'sound/music/area/manorgarri.ogg'
	converted_type = /area/outdoors/exposed/manorgarri

/area/indoors/wilderness/forestguard/garrison/gatehouse
	name = "forestguard gatehouse"

/area/indoors/wilderness/forestguard/garrison/watchtower
	name = "forestguard watchtower"
	first_time_text = "Forest Garrison Watchtower"

/area/indoors/wilderness/forestguard/ship
	name = "forestguard ship"
	icon_state = "forestguard_ship"
	first_time_text = "Forest Garrison Ship"

/area/indoors/wilderness/forestguard/cell
	name = "forestguard cell"
	icon_state = "cell"
	ambient_index = AMBIENCE_DUNGEON
	ambient_index_night = AMBIENCE_DUNGEON
	background_track = 'sound/music/area/manorgarri.ogg'
	background_track_dusk = null
	background_track_night = null
	converted_type = /area/outdoors/exposed/cell

/area/indoors/wilderness/fumarole
	name = "fumarole"
	icon_state = "cavelava"
	ambient_index = AMBIENCE_DUNGEON
	ambient_index_night = AMBIENCE_DUNGEON
	first_time_text = "FUMAROLE"
