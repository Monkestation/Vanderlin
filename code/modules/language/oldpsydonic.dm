/datum/language/oldpsydonic
	name = "Old Psydonic"
	desc = "A nearly forgotten tongue now practiced almost exclusively by the Order of the Empty Throne."
	icon_state = "psydon"
	spans = list(SPAN_PSYDON_OLD)
	speech_verb = "states"
	ask_verb = "questions"
	exclaim_verb = "shouts"
	key = "m"
	space_chance = 20
	sentence_chance = 0
	between_word_sentence_chance = 10
	between_word_space_chance = 75
	additional_syllable_low = 1
	additional_syllable_high = 2
	default_priority = 80

	mutual_understanding = list(
		/datum/language/newpsydonic = 35,
	)

	accent_blacklists = list(
		ACCENT_GRENZ,
	)

	syllables = list(
		"ja",
		"ne",
		"be",
		"lie",
		"tsch",
		"wie",
		"ich",
		"sei",
		"ei",
		"er",
		"war",
		"auf",
		"sind",
		"sie",
		"bei",
		"ein",
		"von",
		"di",
		"ze",
		"je",
		"tut",
		"oß",
		"akt",
		"män",
		"aus",
		"uns",
		"nei",
		"wo",
		"nur",
		"geb",
		"unt",
		"dur",
		"hil",
		"vie",
		"alt",
		"sie",
		"zu",
		"da",
		"übe",
		"mach",
		"seh",
		"ihm",
		"zwe",
		"tag",
		"ers",
		"zt",
		"an",
		"zus",
		"zwi",
		"ges",
		"fre",
	)
