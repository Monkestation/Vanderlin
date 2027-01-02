/datum/preference/text/ooc_extra
	savefile_key = "ooc_extra"
	savefile_identifier = PREF_CHARACTER
	category = "character_ooc"
	can_randomize = FALSE
	maximum_value_length = 512
	should_update_preview = FALSE

/datum/preference/text/ooc_extra/apply_to_human(mob/living/carbon/human/H, value, datum/preferences/prefs)
	H.ooc_extra = value

/datum/preference/text/ooc_extra/handle_link(datum/preferences/prefs, mob/user)
	if(!prefs.donator)
		to_chat(user, "This is a donator exclusive feature, your OOC Extra link will be applied but others will only be able to view it if you are a patreon supporter or Twitch Subscriber.")

	to_chat(user, span_notice("Add a link from a suitable host (catbox, etc) to an mp3, mp4, or jpg / png file to have it embed at the bottom of your OOC notes."))
	to_chat(user, span_notice("If the link doesn't show up properly in-game, ensure that it's a direct link that opens properly in a browser."))
	to_chat(user, span_notice("Videos will be shrunk to a ~300x300 square. Keep this in mind."))
	to_chat(user, "<font color = '#d6d6d6'>Leave a single space to delete it from your OOC notes.</font>")
	to_chat(user, "<font color ='red'>Abuse of this will get you banned.</font>")
	var/new_extra_link = input(user, "Input the accessory link (https, hosts: gyazo, discord, lensdump, imgbox, catbox):", "OOC Extra", prefs.read_preference(/datum/preference/text/ooc_extra_link)) as text|null
	if(new_extra_link == null)
		return
	if(new_extra_link == "")
		new_extra_link = null
		prefs.update_menu_data(user)
		return
	if(new_extra_link == " ")	//Single space to delete
		prefs.write_preference(/datum/preference/text/ooc_extra, null)
		prefs.write_preference(/datum/preference/text/ooc_extra_link, null)
		to_chat(user, span_notice("Successfully deleted OOC Extra."))
		prefs.update_menu_data(user)
		return

	if(!validated_ooc_extra_link(new_extra_link, user))
		prefs.update_menu_data(user)
		return

	prefs.write_preference(/datum/preference/text/ooc_extra_link, new_extra_link)
	to_chat(user, span_notice("Successfully updated OOC Extra."))
	log_game("[user] has set their OOC Extra to '[new_extra_link]'.")

/proc/validated_ooc_extra_link(value, mob/user)
	var/static/list/valid_extensions = list("jpg", "png", "jpeg", "gif", "mp4", "mp3")
	if(!is_valid_headshot_link(user, value, isnull(user), valid_extensions))
		return ""
	// Share links accepted for headshots cannot be embedded directly.
	if(has_headshot_link_resolver_for_share_url(value))
		if(user)
			to_chat(user, span_warning("OOC Extra requires a direct media link."))
		return ""
	return value
