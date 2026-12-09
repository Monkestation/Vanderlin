/datum/language/hellspeak
	name = "Infernal"
	desc = "The language of the Tieflings and other beings of the infernal realms."
	icon_state = "infernal"
	spans = list(SPAN_HELL)
	speech_verb = "states"
	ask_verb = "asks"
	exclaim_verb = "shouts"
	key = "h"
	space_chance = 12
	sentence_chance = 0
	between_word_sentence_chance = 10
	between_word_space_chance = 75
	additional_syllable_low = 0
	additional_syllable_high = 3
	default_priority = 80

	accent_blacklists = list(
		ACCENT_TIEFLING,
	)

	syllables = list(
		"ad",
		"al",
		"an",
		"ar",
		"as",
		"ci",
		"co",
		"de",
		"do",
		"el",
		"en",
		"er",
		"es",
		"ie",
		"in",
		"la",
		"lo",
		"me",
		"na",
		"no",
		"nt",
		"on",
		"or",
		"os",
		"pa",
		"qu",
		"ra",
		"re",
		"ro",
		"se",
		"st",
		"ta",
		"te",
		"to",
		"ue",
		"un",
		"aci",
		"ada",
		"ado",
		"ant",
		"ara",
		"ci�",
		"com",
		"con",
		"des",
		"dia",
		"dos",
		"ent",
		"era",
		"ero",
		"est",
		"ido",
		"ien",
		"ier",
		"i�n",
		"las",
		"los",
		"men",
		"nte",
		"nto",
		"par",
		"per",
		"por",
		"que",
		"res",
		"sta",
		"ste",
		"ten",
		"tra",
		"una",
		"ver",
	)
