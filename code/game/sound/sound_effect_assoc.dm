/// subtype that accepts weighted lists
/datum/sound_effect/assoc
	abstract_type = /datum/sound_effect/assoc

/datum/sound_effect/assoc/return_sfx()
	return pick_weight(file_paths)

/datum/sound_effect/assoc/cat_meow
	file_paths = list(
		'sound/vo/cat/cat_meow1.ogg' = 33,
		'sound/vo/cat/cat_meow2.ogg' = 33,
		'sound/vo/cat/cat_meow3.ogg' = 33,
		'sound/vo/cat/oranges_meow1.ogg' = 1,
	)

