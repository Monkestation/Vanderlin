/datum/examine_panel_source

/datum/examine_panel_source/proc/build_data()
	return list()

/datum/examine_panel_source/mob
	var/mob/living/carbon/human/holder

/datum/examine_panel_source/mob/New(mob/living/carbon/human/holder_mob)
	holder = holder_mob

/datum/examine_panel_source/mob/build_data()
	return list(
		"character_name" = holder?.name,
		"headshot" = holder?.headshot_link || "",
		"flavor_text" = holder?.flavortext_display || holder?.flavortext || "",
		"ooc_notes" = holder?.ooc_notes_display || holder?.ooc_notes || "",
		"ooc_extra_link" = validated_ooc_extra_link(holder?.ooc_extra_link),
	)

/datum/examine_panel_source/preferences
	var/datum/preferences/preferences

/datum/examine_panel_source/preferences/New(datum/preferences/preferences_datum)
	preferences = preferences_datum

/datum/examine_panel_source/preferences/build_data()
	var/headshot = preferences.read_preference(/datum/preference/text/headshot_link)
	if(!is_valid_headshot_link(null, headshot, TRUE))
		headshot = ""
	return list(
		"character_name" = preferences.read_preference(/datum/preference/text/real_name),
		"headshot" = headshot || "",
		"flavor_text" = preferences.read_preference(/datum/preference/text/flavortext_display) || "",
		"ooc_notes" = preferences.read_preference(/datum/preference/text/ooc_notes_display) || "",
		"ooc_extra_link" = validated_ooc_extra_link(preferences.read_preference(/datum/preference/text/ooc_extra_link)),
	)

/datum/examine_panel
	var/datum/examine_panel_source/source
	var/mob/viewing

/datum/examine_panel/New(datum/examine_panel_source/panel_source)
	source = panel_source

/datum/examine_panel/Destroy(force)
	qdel(source)
	source = null
	viewing = null
	return ..()

/datum/examine_panel/ui_state(mob/user)
	return GLOB.always_state

/datum/examine_panel/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "ExaminePanel")
		ui.open()

/datum/examine_panel/ui_static_data(mob/user)
	return source?.build_data() || list()

/datum/examine_panel/ui_close()
	qdel(src)
