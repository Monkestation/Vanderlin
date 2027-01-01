#define LOBBY_SCREEN_SLIDE_DURATION 1.25 SECONDS
#define MOVE_AMOUNT 400

#define LOBBY_LIST_HEIGHT 198

/datum/hud/new_player
	///Whether the menu is currently on the client's screen or not
	var/menu_hud_status = FALSE
	var/menu_collapse_started
	var/menu_enable_pending = FALSE
	var/right_chassis_collapsed = FALSE
	var/list/shown_station_trait_buttons

/datum/hud/new_player/New(mob/owner)
	if (!owner?.client)
		return

	var/atom/movable/screen/using = new /atom/movable/screen/backhudl/empty(null, src)
	static_inventory += using

	var/list/buttons = subtypesof(/atom/movable/screen/lobby)
	for (var/atom/movable/screen/lobby/lobbyscreen as anything in buttons)
		if (!initial(lobbyscreen.always_available))
			continue
		lobbyscreen = new lobbyscreen(null, src)
		lobbyscreen.alpha = 0
		lobbyscreen.mouse_opacity = MOUSE_OPACITY_TRANSPARENT
		static_inventory += lobbyscreen
		if (!lobbyscreen.always_shown)
			lobbyscreen.RegisterSignal(src, COMSIG_HUD_LOBBY_COLLAPSED, TYPE_PROC_REF(/atom/movable/screen/lobby, collapse_button))
			lobbyscreen.RegisterSignal(src, COMSIG_HUD_LOBBY_EXPANDED, TYPE_PROC_REF(/atom/movable/screen/lobby, expand_button))

		if (lobbyscreen.can_be_looked_at_by_skull)
			RegisterSignal(lobbyscreen, COMSIG_ATOM_MOUSE_ENTERED, TYPE_PROC_REF(/datum/hud/new_player, skull_look_at_source))

	. = ..()
	RegisterSignal(src, COMSIG_HUD_RIGHT_CHASSIS_TOGGLED, PROC_REF(toggle_right_chassis))
	menu_collapse_started = world.time
	SEND_SIGNAL(src, COMSIG_HUD_LOBBY_COLLAPSED)
	if(SSatoms.initialized == INITIALIZATION_INNEW_REGULAR)
		enable_menus()

/datum/hud/new_player/proc/enable_menus()
	if(menu_hud_status)
		return

	var/remaining_delay = menu_collapse_started + (1.5 SECONDS) - world.time
	if(remaining_delay > 0)
		if(menu_enable_pending)
			return
		menu_enable_pending = TRUE
		spawn(remaining_delay)
			if(!QDELETED(src))
				menu_enable_pending = FALSE
				enable_menus()
		return

	menu_hud_status = TRUE
	for(var/atom/movable/screen/lobby/lobbyscreen as anything in static_inventory)
		lobbyscreen.alpha = initial(lobbyscreen.alpha)
		lobbyscreen.mouse_opacity = initial(lobbyscreen.mouse_opacity)

	SEND_SIGNAL(src, COMSIG_HUD_LOBBY_EXPANDED)
	mymob.playsound_local(, 'sound/lobby/metal_chain.ogg', 50, TRUE)

	var/atom/movable/screen/lobby/button/character_setup/setup_button = locate(/atom/movable/screen/lobby/button/character_setup) in static_inventory
	if(setup_button)
		flick("[setup_button.base_icon_state]_enabled", setup_button)
		setup_button.set_button_status(TRUE)

	refresh_menu()

/datum/hud/new_player/proc/refresh_menu()
	if(!menu_hud_status || !istype(mymob, /mob/dead/new_player))
		return
	var/mob/dead/new_player/player = mymob
	var/atom/movable/screen/lobby/button/ready/ready_button = locate() in static_inventory
	ready_button?.sync_readiness(player)
	var/atom/movable/screen/lobby/right_chassis/right_chassis_screen/panel = locate() in static_inventory
	panel?.update_display()

/datum/hud/new_player/proc/toggle_right_chassis(datum/source)
	SIGNAL_HANDLER
	right_chassis_collapsed = !right_chassis_collapsed
	for(var/atom/movable/screen/lobby/right_chassis/panel in static_inventory)
		panel.animate_right_chassis_panel(right_chassis_collapsed)
	for(var/atom/movable/screen/lobby/button/arrows/page_arrow in static_inventory)
		page_arrow.animate_right_chassis_panel(right_chassis_collapsed)
	refresh_menu()
	if(!right_chassis_collapsed)
		addtimer(CALLBACK(src, PROC_REF(everybody_shakes)), 0.6 SECONDS)

/datum/hud/new_player/proc/skull_look_at_source(datum/source)
	SIGNAL_HANDLER

	var/atom/movable/screen/lobby/screen_source = source

	var/atom/movable/screen/lobby/eyes/skull_eyes = locate(/atom/movable/screen/lobby/eyes) in  static_inventory

	var/new_dir = SOUTH

	if(istype(source, /atom/movable/screen/lobby/button/skull))
		skull_eyes.dir = new_dir // if we look at ourselves - assign south
		flick("eyes_hovered_over", skull_eyes)
		return

	var/list/eyes_offsets = screen_loc_to_offset(skull_eyes.screen_loc)

	var/list/source_offsets = screen_loc_to_offset(screen_source.screen_loc)

	var/eyes_x = eyes_offsets[1]
	var/eyes_y = eyes_offsets[2]

	var/source_x = source_offsets[1]
	var/source_y = source_offsets[2]

	var/delta_x = source_x - eyes_x
	var/delta_y = source_y - eyes_y
	if (abs(delta_x) > abs(delta_y) * 2)
		delta_y = 0
	else if (abs(delta_y) > abs(delta_x) * 2)
		delta_x = 0

	new_dir = get_dir_from_offset(SIGN(delta_x), SIGN(delta_y))
	skull_eyes.dir = new_dir

/datum/hud/new_player/proc/everybody_shakes(datum/source)
	SIGNAL_HANDLER

	shake_camera(mymob, 4, 2)
	/*
	mymob.playsound_local(, 'sound/lead_pipe_hit.ogg', 50, TRUE)
	*/
//copypaste begin

INITIALIZE_IMMEDIATE(/atom/movable/screen/lobby)

#define BUTTONS_WEST_OFFSET WEST:58

/atom/movable/screen/lobby
	plane = LOBBY_MENU_PLANE
	layer = LOBBY_MENU_LAYER
	screen_loc = "TOP,CENTER"
	var/panel_scale = 1
	/// Whether this HUD element can be hidden from the client's "screen" (moved off-screen) or not
	var/always_shown = FALSE
	/// If true we will create this button every time the HUD is generated
	var/always_available = TRUE
	/// How much to move up on collapse
	var/collapse_y_move = MOVE_AMOUNT
	/// Whether this element needs an explicit off-screen start on its first expansion
	var/initial_expand_animation = FALSE
	var/initial_expand_y_offset = 0
	/// Does the skull look at this when the mouse hovers over it?
	var/can_be_looked_at_by_skull = FALSE
	/// which chink sound to play when clicking this.
	var/click_sound = 'sound/lobby/metal_chink.ogg'

/atom/movable/screen/lobby/Click(location, control, params)
	. = ..()

	click_effect(hud.mymob.client, params)

	if(click_sound)
		hud.mymob.playsound_local(soundin = click_sound, vol = 70, vary = TRUE)

/atom/movable/screen/lobby/proc/click_effect(client/click_client, params)
	var/list/click_params = params2list(params)
	var/click_screen_loc = LAZYACCESS(click_params, SCREEN_LOC)
	if(!click_screen_loc)
		return

	var/list/click_offset = screen_loc_to_offset(click_screen_loc, click_client.view)
	var/atom/movable/screen/chink_click_effect/effect = new
	effect.screen_loc = offset_to_screen_loc(click_offset[1] - 6, click_offset[2] - 6, click_client.view) // I don't even know.
	click_client.screen += effect
	animate(effect, alpha = 0, time = 0.5 SECONDS, flags = ANIMATION_PARALLEL)
	QDEL_IN(effect, 0.6 SECONDS)

/atom/movable/screen/chink_click_effect
	icon = 'icons/hud/lobby/chink.dmi'
	icon_state = "chink"
	plane = LOBBY_MENU_PLANE
	layer = LOBBY_BOTTOM_BUTTON_LAYER
	alpha = 200
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT

///Run sleeping actions after initialize
/atom/movable/screen/lobby/proc/SlowInit()
	return

///Animates moving the button off-screen
/atom/movable/screen/lobby/proc/collapse_button(datum/source)
	SIGNAL_HANDLER
	animate(src, transform = transform.Translate(x = 0, y = -10), time = 0.20 SECONDS, easing = CUBIC_EASING|EASE_IN|EASE_OUT)
	animate(transform = transform.Translate(x = 0, y = collapse_y_move + 10), time = LOBBY_SCREEN_SLIDE_DURATION, easing = CUBIC_EASING|EASE_IN|EASE_OUT)

///Animates moving the button back into place
/atom/movable/screen/lobby/proc/expand_button(datum/source)
	SIGNAL_HANDLER
	if(initial_expand_animation)
		initial_expand_animation = FALSE
		transform = matrix().Translate(x = 0, y = collapse_y_move + 10 + initial_expand_y_offset)
		animate(src, transform = matrix(), time = LOBBY_SCREEN_SLIDE_DURATION, easing = CUBIC_EASING|EASE_IN|EASE_OUT)
		animate(transform = matrix().Translate(x = 0, y = 10), time = 0.35 SECONDS, easing = CUBIC_EASING|EASE_IN|EASE_OUT)
		return
	animate(src, transform = transform.Translate(x = 0, y = -collapse_y_move - 10), time = LOBBY_SCREEN_SLIDE_DURATION, easing = CUBIC_EASING|EASE_IN|EASE_OUT)
	animate(transform = transform.Translate(x = 0, y = 10), time = 0.35 SECONDS, easing = CUBIC_EASING|EASE_IN|EASE_OUT)

/atom/movable/screen/lobby/chain
	icon = 'icons/hud/lobby/chain.dmi'
	icon_state = "chain"
	layer = LOBBY_BACKGROUND_LAYER
	screen_loc = "WEST:10,TOP:145"
	collapse_y_move = 150
	initial_expand_animation = TRUE
	initial_expand_y_offset = 40
	click_sound = 'sound/lobby/metal_chink_light.ogg'

/atom/movable/screen/lobby/left_chassis
	icon = 'icons/hud/lobby/left_chassis.dmi'
	icon_state = "left_chassis"
	layer = LOBBY_BACKGROUND_LAYER
	screen_loc = "WEST:29,TOP:5"

/atom/movable/screen/lobby/right_chassis
	icon = 'icons/hud/lobby/right_chassis.dmi'
	icon_state = "right_chassis"
	plane = LOBBY_MENU_PLANE
	layer = LOBBY_BACKGROUND_LAYER - 0.1
	screen_loc = "WEST:139,TOP:6"

/atom/movable/screen/lobby_roster_row
	icon = null
	appearance_flags = RESET_COLOR | NO_CLIENT_COLOR | PIXEL_SCALE
	vis_flags = VIS_INHERIT_PLANE | VIS_INHERIT_LAYER
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	maptext_x = 10
	maptext_width = 261
	maptext_height = 12

/atom/movable/screen/lobby/right_chassis/right_chassis_screen
	icon = 'icons/hud/lobby/right_chassis_screen.dmi'
	icon_state = "right_chassis_screen"
	layer = LOBBY_BELOW_MENU_LAYER
	screen_loc = "WEST:170,TOP:-32"
	maptext_width = 450
	maptext_height = 70
	maptext_x = 10
	maptext_y = 241
	click_sound = 'sound/lobby/glass_chink.ogg'
	var/current_page = 1
	var/page_count = 1
	var/showing_actors = FALSE
	var/list/displayed_rows
	var/list/roster_rows = list()
	var/list/preview_entries
	var/preview_actors = FALSE

/atom/movable/screen/lobby/right_chassis/right_chassis_screen/Destroy(force)
	QDEL_LIST(roster_rows)
	return ..()

/atom/movable/screen/lobby/right_chassis/right_chassis_screen/proc/set_preview_count(count, actors = FALSE)
	count = clamp(floor(count), 0, 1000)
	preview_actors = actors && count > 0
	preview_entries = list()
	var/static/list/roles = list("Serf", "Town Guard", "Apprentice Blacksmith", "No role")
	for(var/i in 1 to count)
		var/role = roles[1 + ((i - 1) % length(roles))]
		if(actors)
			preview_entries += "Test Actor [i] as [role]"
		else if(i == 1)
			preview_entries += "Kimberly - No role"
		else
			preview_entries += "Test Puppetmaster [i] - [role]"
	current_page = 1
	update_display()

/atom/movable/screen/lobby/right_chassis/right_chassis_screen/Initialize(mapload, datum/hud/hud_owner)
	. = ..()
	RegisterSignal(SSdcs, COMSIG_GLOB_PLAYER_READY_TOGGLE, PROC_REF(update_ready_players))
	update_display()

/atom/movable/screen/lobby/right_chassis/right_chassis_screen/proc/update_ready_players(datum/source)
	SIGNAL_HANDLER
	update_display()

/atom/movable/screen/lobby/right_chassis/right_chassis_screen/proc/update_display(page_direction = 0)
	if(QDELETED(hud))
		return

	var/round_started = SSticker.current_state >= GAME_STATE_PLAYING
	var/actors_active = round_started || preview_actors
	if(showing_actors != actors_active)
		showing_actors = actors_active
		displayed_rows = null
		current_page = 1
		page_direction = 0

	var/list/entries
	var/time_label
	var/list_label
	if(showing_actors)
		if(!preview_actors)
			preview_entries = null
		if(round_started && isnull(SSticker.cached_actors))
			SSticker.refresh_actor_list_cache()
		entries = round_started ? SSticker.cached_actors : list()
		if(preview_actors)
			entries = entries + preview_entries
		time_label = round_started ? "<b>Play duration:</b> [DisplayTimeText(world.time - SSticker.round_start_time)]" : "<b>Actors list preview</b>"
		list_label = "Actors ([length(entries)]):"
	else
		if(isnull(SSticker.cached_readied_players))
			SSticker.refresh_readied_player_cache()
		entries = SSticker.cached_readied_players
		if(length(preview_entries))
			entries = entries + preview_entries
		var/countdown = SSticker.current_state == GAME_STATE_SETTING_UP ? "Opening the curtains..." : DisplayTimeText(SSticker.GetTimeLeft())
		time_label = "<b>Theatre opens in:</b> [countdown]"
		list_label = length(entries) ? "Readied puppetmasters ([length(entries)]):" : "No puppetmasters"

	var/scenario = SSmapping.config?.map_name || "Unknown"
	maptext = MAPTEXT("<span style='font-size: 8pt; color: #b8b4b4; text-shadow: 1px 1px 1px #000000;'><b>Puppetmasters backstage:</b> [length(GLOB.clients)]<br><b>Scenario:</b> [html_encode(scenario)]<br>[time_label]<br><br><b>[list_label]</b></span>")
	render_page(entries, page_direction)

	for(var/atom/movable/screen/lobby/button/arrows/page_arrow in hud.static_inventory)
		page_arrow.update_page_button_visibility(src)

/atom/movable/screen/lobby/right_chassis/right_chassis_screen/proc/render_page(list/entries, page_direction = 0)
	var/row_spacing = 11
	var/rows_per_page = floor(LOBBY_LIST_HEIGHT / row_spacing)
	page_count = max(1, CEILING(length(entries) / rows_per_page, 1))
	current_page = clamp(current_page, 1, page_count)
	if(page_direction)
		current_page = WRAP(current_page + page_direction, 1, page_count + 1)

	var/first = (current_page - 1) * rows_per_page + 1
	var/list/rows = entries.Copy(first, min(first + rows_per_page, length(entries) + 1))
	if(!length(rows) && showing_actors)
		rows += "No actors."
	if(compare_list(rows, displayed_rows))
		return

	displayed_rows = rows
	while(length(roster_rows) > length(rows))
		var/atom/movable/screen/lobby_roster_row/unused = roster_rows[length(roster_rows)]
		roster_rows.len--
		vis_contents -= unused
		qdel(unused)
	var/static/regex/line_breaks = regex(@"[\r\n\t]+", "g")
	for(var/i in 1 to length(rows))
		var/entry = line_breaks.Replace(rows[i], " ")
		if(length_char(entry) > 80)
			entry = "[copytext_char(entry, 1, 78)]..."
		var/atom/movable/screen/lobby_roster_row/row
		if(i > length(roster_rows))
			row = new()
			roster_rows += row
			vis_contents += row
		else
			row = roster_rows[i]
		row.maptext_y = maptext_y - row.maptext_height - (i - 1) * row_spacing
		row.maptext = MAPTEXT("<span style='font-size: 7.25pt; color: #b8b4b4; text-shadow: 1px 1px 1px #000000; vertical-align: top; text-overflow: ellipsis;'>[html_encode(entry)]</span>")

/atom/movable/screen/lobby/proc/animate_right_chassis_panel(collapsed)
	var/matrix/panel_transform = matrix().Scale(panel_scale, panel_scale)
	if(collapsed)
		panel_transform.Translate(450, 0)
		animate(src, transform = panel_transform, time = 0.4 SECONDS, easing = CUBIC_EASING|EASE_IN, flags = ANIMATION_PARALLEL)
	else
		animate(src, transform = panel_transform, time = 0.5 SECONDS, easing = CUBIC_EASING|EASE_IN, flags = ANIMATION_PARALLEL)

/atom/movable/screen/lobby/right_chassis/proc/signal_shake(datum/source)
	SIGNAL_HANDLER
	SEND_SIGNAL(hud, COMSIG_HUD_EVERYBODY_SHAKE)

/atom/movable/screen/lobby/button
	mouse_over_pointer = MOUSE_HAND_POINTER
	///Is the button currently enabled?
	VAR_PROTECTED/enabled = TRUE
	///Is the button currently being hovered over with the mouse?
	var/highlighted = FALSE
	layer = LOBBY_MENU_LAYER
	can_be_looked_at_by_skull = TRUE

	click_sound = 'sound/lobby/button_press.ogg'

/atom/movable/screen/lobby/button/Click(location, control, params)
	if(!usr.client)
		return

	. = ..()

	if(!enabled)
		return

	flick("[base_icon_state]_pressed", src)

	return TRUE

/atom/movable/screen/lobby/button/MouseEntered(location,control,params)
	if(!usr?.client || !enabled)
		return

	. = ..()
	highlighted = TRUE
	update_appearance(UPDATE_ICON)

/atom/movable/screen/lobby/button/MouseExited()
	if(!usr.client)
		return

	. = ..()
	highlighted = FALSE
	update_appearance(UPDATE_ICON)

/atom/movable/screen/lobby/button/update_icon(updates)
	. = ..()
	if(!enabled)
		icon_state = "[base_icon_state]_disabled"
		return
	else if(highlighted)
		icon_state = "[base_icon_state]_highlighted"
		return
	icon_state = base_icon_state

///Updates the button's status: TRUE to enable interaction with the button, FALSE to disable
/atom/movable/screen/lobby/button/proc/set_button_status(status)
	if(status == enabled)
		return FALSE
	enabled = status
	update_appearance(UPDATE_ICON)
	mouse_over_pointer = enabled ? MOUSE_HAND_POINTER : MOUSE_INACTIVE_POINTER
	return TRUE

/atom/movable/screen/lobby/button/skull
	icon = 'icons/hud/lobby/skull.dmi'
	base_icon_state = "skull"
	icon_state = "skull"
	screen_loc = "WEST:1,TOP:-150"
	collapse_y_move = 150
	initial_expand_animation = TRUE
	initial_expand_y_offset = 40
	var/blip_enabled = TRUE

/atom/movable/screen/lobby/eyes
	icon = 'icons/hud/lobby/eyes.dmi'
	base_icon_state = "eyes"
	icon_state = "eyes"
	layer = LOBBY_SHUTTER_LAYER
	screen_loc = "WEST:1,TOP:-151" // FORGIVE ME, I WAS LAZY
	collapse_y_move = 150
	initial_expand_animation = TRUE
	initial_expand_y_offset = 40

/atom/movable/screen/lobby/button/skull/proc/collapse_menu()
	SEND_SIGNAL(hud, COMSIG_HUD_LOBBY_COLLAPSED)
	hud.mymob.playsound_local(, 'sound/lobby/metal_chain.ogg', 50, TRUE)

/atom/movable/screen/lobby/button/skull/proc/expand_menu()
	SEND_SIGNAL(hud, COMSIG_HUD_LOBBY_EXPANDED)
	hud.mymob.playsound_local(, 'sound/lobby/metal_chain.ogg', 50, TRUE)

/atom/movable/screen/lobby/button/skull/Click(location, control, params)
	. = ..()
	if(!.)
		return

	if(!enabled)
		return

	if(!istype(hud, /datum/hud/new_player))
		return
	var/datum/hud/new_player/our_hud = hud
	//base_icon_state = our_hud.menu_hud_status ? "expand" : "collapse"
	// name = "[our_hud.menu_hud_status ? "Expand" : "Collapse"] Lobby Menu"
	set_button_status(FALSE)

	//animate bottom buttons' movement
	if(our_hud.menu_hud_status)
		collapse_menu()
	else
		expand_menu()
	our_hud.menu_hud_status = !our_hud.menu_hud_status
	our_hud.refresh_menu()

	//re-enable clicking the button when the shutter animation finishes
	//we use sleep here so it can work during game setup, as addtimer would not work until the game would finish setting up
	sleep(1.1 * LOBBY_SCREEN_SLIDE_DURATION)
	set_button_status(TRUE)

///Prefs menu
/atom/movable/screen/lobby/button/character_setup
	name = "View Character Setup"
	screen_loc = "WEST:57,TOP:-90"
	icon = 'icons/hud/lobby/character_setup.dmi'
	icon_state = "character_setup"
	base_icon_state = "character_setup"
	enabled = FALSE

/atom/movable/screen/lobby/meter_arrow
	name = "Meter arrow"
	screen_loc = "WEST:29,TOP:-22"
	icon = 'icons/hud/lobby/meter_arrow.dmi'
	icon_state = "ticking"
	base_icon_state = "ticking"
	layer = LOBBY_MENU_LAYER
	click_sound = 'sound/lobby/glass_chink.ogg'

/atom/movable/screen/lobby/button/character_setup/Initialize(mapload, datum/hud/hud_owner)
	. = ..()

	set_button_status(FALSE)
	if(SSatoms.initialized != INITIALIZATION_INNEW_REGULAR)
		RegisterSignal(SSatoms, COMSIG_SUBSYSTEM_POST_INITIALIZE, PROC_REF(enable_menus))

/atom/movable/screen/lobby/button/character_setup/Click(location, control, params)
	. = ..()
	if(!.)
		return

	hud.mymob.client?.setup_character()

/atom/movable/screen/lobby/button/character_setup/proc/enable_menus(datum/source)
	SIGNAL_HANDLER
	UnregisterSignal(SSatoms, COMSIG_SUBSYSTEM_POST_INITIALIZE)
	var/datum/hud/new_player/our_hud = hud
	our_hud.enable_menus()

///Button that appears before the game has started
/atom/movable/screen/lobby/button/ready
	name = "Toggle Readiness"
	screen_loc = "WEST:57,TOP:-150"
	icon = 'icons/hud/lobby/ready_button.dmi'
	icon_state = "not_ready"
	base_icon_state = "not_ready"

/atom/movable/screen/lobby/button/ready/Initialize(mapload, datum/hud/hud_owner)
	. = ..()
	switch(SSticker.current_state)
		if(GAME_STATE_PREGAME, GAME_STATE_STARTUP)
			RegisterSignal(SSticker, COMSIG_TICKER_ENTER_SETTING_UP, PROC_REF(hide_ready_button))
		if(GAME_STATE_SETTING_UP)
			set_button_status(FALSE)
			RegisterSignal(SSticker, COMSIG_TICKER_ERROR_SETTING_UP, PROC_REF(show_ready_button))
		else
			set_button_status(FALSE)

/atom/movable/screen/lobby/button/ready/proc/hide_ready_button(datum/source)
	SIGNAL_HANDLER
	set_button_status(FALSE)
	UnregisterSignal(SSticker, COMSIG_TICKER_ENTER_SETTING_UP)
	RegisterSignal(SSticker, COMSIG_TICKER_ERROR_SETTING_UP, PROC_REF(show_ready_button))

/atom/movable/screen/lobby/button/ready/proc/show_ready_button(datum/source)
	SIGNAL_HANDLER
	set_button_status(TRUE)
	UnregisterSignal(SSticker, COMSIG_TICKER_ERROR_SETTING_UP)
	RegisterSignal(SSticker, COMSIG_TICKER_ENTER_SETTING_UP, PROC_REF(hide_ready_button))

/atom/movable/screen/lobby/button/ready/proc/sync_readiness(mob/dead/new_player/player)
	var/state = player.ready == PLAYER_READY_TO_PLAY ? "ready" : "not_ready"
	if(base_icon_state == state)
		return
	base_icon_state = state
	update_appearance(UPDATE_ICON)

/atom/movable/screen/lobby/button/ready/Click(location, control, params)
	. = ..()
	if(!. || SSticker.current_state > GAME_STATE_PREGAME)
		return
	var/mob/dead/new_player/new_player = hud.mymob
	if(new_player.ready == PLAYER_READY_TO_PLAY)
		if(SSticker.job_change_locked)
			return
		new_player.ready = PLAYER_NOT_READY
	else
		new_player.ready = PLAYER_READY_TO_PLAY
	sync_readiness(new_player)
	SEND_SIGNAL(hud, COMSIG_HUD_PLAYER_READY_TOGGLE)
	SEND_GLOBAL_SIGNAL(COMSIG_GLOB_PLAYER_READY_TOGGLE)

///Shown when the game has started
/atom/movable/screen/lobby/button/join
	name = "Join Game"
	screen_loc = "WEST:57,TOP:-150"
	icon = 'icons/hud/lobby/join_button.dmi'
	icon_state = "" //Default to not visible
	base_icon_state = ""
	enabled = null // set in init

/atom/movable/screen/lobby/button/join/Initialize(mapload, datum/hud/hud_owner)
	. = ..()
	switch(SSticker.current_state)
		if(GAME_STATE_PREGAME, GAME_STATE_STARTUP)
			hide_join_button()
			RegisterSignal(SSticker, COMSIG_TICKER_ENTER_SETTING_UP, PROC_REF(show_join_button))
		if(GAME_STATE_SETTING_UP)
			show_join_button()
			RegisterSignal(SSticker, COMSIG_TICKER_ERROR_SETTING_UP, PROC_REF(hide_join_button))
		else
			show_join_button()

/atom/movable/screen/lobby/button/join/Click(location, control, params)
	. = ..()
	if(!.)
		return

	if(!SSticker?.IsRoundInProgress())
		to_chat(hud.mymob, span_boldwarning("The round is either not ready, or has already finished..."))
		return

	//Determines Relevent Population Cap
	var/relevant_cap
	var/hard_popcap = CONFIG_GET(number/hard_popcap)
	var/extreme_popcap = CONFIG_GET(number/extreme_popcap)
	if(hard_popcap && extreme_popcap)
		relevant_cap = min(hard_popcap, extreme_popcap)
	else
		relevant_cap = max(hard_popcap, extreme_popcap)

	var/mob/dead/new_player/new_player = hud.mymob

	if(SSticker.queued_players.len || (relevant_cap && living_player_count() >= relevant_cap && !(ckey(new_player.key) in GLOB.admin_datums)))
		to_chat(new_player, span_danger("[CONFIG_GET(string/hard_popcap_message)]"))

		var/queue_position = SSticker.queued_players.Find(new_player)
		if(queue_position == 1)
			to_chat(new_player, span_notice("You are next in line to join the game. You will be notified when a slot opens up."))
		else if(queue_position)
			to_chat(new_player, span_notice("There are [queue_position-1] players in front of you in the queue to join the game."))
		else
			SSticker.queued_players += new_player
			to_chat(new_player, span_notice("You have been added to the queue to join the game. Your position in queue is [SSticker.queued_players.len]."))
		return

	new_player.LateChoices()

/atom/movable/screen/lobby/button/join/proc/show_join_button()
	SIGNAL_HANDLER
	base_icon_state = "join"
	set_button_status(TRUE)

/atom/movable/screen/lobby/button/join/proc/hide_join_button()
	SIGNAL_HANDLER
	base_icon_state = ""
	set_button_status(FALSE)

/atom/movable/screen/lobby/button/lore
	name = "Lore Primer"
	screen_loc = "WEST:57,TOP:-185"
	icon = 'icons/hud/lobby/lore.dmi'
	icon_state = "lore"
	base_icon_state = "lore"

/atom/movable/screen/lobby/button/lore/Click(location, control, params)
	. = ..()
	if(!.)
		return

	var/datum/preferences/prefs = hud.mymob.client?.prefs
	prefs?.lore_popup(hud.mymob)

/atom/movable/screen/lobby/button/migration
	name = "Migration"
	screen_loc = "WEST:57,TOP:-220"
	icon = 'icons/hud/lobby/migrate.dmi'
	icon_state = "migrate"
	base_icon_state = "migrate"

/atom/movable/screen/lobby/button/migration/Click(location, control, params)
	. = ..()
	if(!.)
		return

	var/datum/migrant_pref/migrant = hud.mymob.client?.prefs.migrant

	migrant.show_ui()

/atom/movable/screen/lobby/button/collapse_right_chassis
	name = "Actors"
	screen_loc = "WEST:57,TOP:-255"
	icon = 'icons/hud/lobby/actors.dmi'
	icon_state = "actors"
	base_icon_state = "actors"

/atom/movable/screen/lobby/button/collapse_right_chassis/Click(location, control, params)
	. = ..()
	if(!.)
		return

	SEND_SIGNAL(hud, COMSIG_HUD_RIGHT_CHASSIS_TOGGLED)

/atom/movable/screen/lobby/button/link
	layer = LOBBY_MENU_LAYER

/atom/movable/screen/lobby/button/link/discord
	icon = 'icons/hud/lobby/discord_icon.dmi'
	icon_state = "discord"
	base_icon_state = "discord"
	screen_loc = "WEST:62,TOP:-59"
	mouse_opacity = MOUSE_OPACITY_OPAQUE

/atom/movable/screen/lobby/button/link/discord/Click(location, control, params)
	. = ..()
	var/discord_url = CONFIG_GET(string/discordinvite) || "https://discord.gg/vanderlin"

	usr << link(discord_url)

/atom/movable/screen/lobby/button/link/github
	icon = 'icons/hud/lobby/github_icon.dmi'
	icon_state = "github"
	base_icon_state = "github"
	screen_loc = "WEST:78,TOP:-59"
	mouse_opacity = MOUSE_OPACITY_OPAQUE

/atom/movable/screen/lobby/button/link/github/Click(location, control, params)
	. = ..()
	var/githuburl = CONFIG_GET(string/githuburl)

	usr << link(githuburl)

/atom/movable/screen/lobby/button/link/wiki
	icon = 'icons/hud/lobby/wiki_icon.dmi'
	icon_state = "wiki"
	base_icon_state = "wiki"
	screen_loc = "WEST:94,TOP:-59"
	mouse_opacity = MOUSE_OPACITY_OPAQUE

/atom/movable/screen/lobby/button/link/wiki/Click(location, control, params)
	. = ..()
	var/wikiurl = CONFIG_GET(string/wikiurl)

	usr << link(wikiurl)

/atom/movable/screen/lobby/button/arrows
	layer = LOBBY_MENU_LAYER
	alpha = 0
	always_available = FALSE
	click_sound = 'sound/lobby/glass_chink.ogg'
	panel_scale = 0.8

/atom/movable/screen/lobby/button/arrows/Initialize(mapload, datum/hud/hud_owner)
	. = ..()
	transform = matrix().Scale(panel_scale, panel_scale)
	set_button_status(FALSE)

/atom/movable/screen/lobby/button/arrows/proc/update_page_button_visibility(atom/movable/screen/lobby/right_chassis/right_chassis_screen/panel)
	var/datum/hud/new_player/our_hud = hud
	var/show_button = our_hud.menu_hud_status && !our_hud.right_chassis_collapsed && panel.page_count > 1
	set_button_status(show_button)
	alpha = show_button ? 200 : 0
	mouse_opacity = show_button ? initial(mouse_opacity) : MOUSE_OPACITY_TRANSPARENT
	name = "[initial(name)] ([panel.current_page]/[panel.page_count])"

/atom/movable/screen/lobby/button/arrows/proc/change_page(page_direction)
	var/atom/movable/screen/lobby/right_chassis/right_chassis_screen/panel = locate() in hud.static_inventory
	panel?.update_display(page_direction)

/atom/movable/screen/lobby/button/arrows/left_arrow
	name = "Previous page"
	icon = 'icons/hud/lobby/left_arrow.dmi'
	icon_state = "left_arrow"
	base_icon_state = "left_arrow"
	screen_loc = "WEST:190,TOP:-305"
	always_available = TRUE

/atom/movable/screen/lobby/button/arrows/left_arrow/Click(location, control, params)
	. = ..()
	if(!.)
		return
	change_page(-1)

/atom/movable/screen/lobby/button/arrows/right_arrow
	name = "Next page"
	icon = 'icons/hud/lobby/right_arrow.dmi'
	icon_state = "right_arrow"
	base_icon_state = "right_arrow"
	screen_loc = "WEST:225,TOP:-305"
	maptext_width = 110
	maptext_height = 26
	maptext_x = 39
	maptext_y = 6
	always_available = TRUE

/atom/movable/screen/lobby/button/arrows/right_arrow/update_page_button_visibility(atom/movable/screen/lobby/right_chassis/right_chassis_screen/panel)
	. = ..()
	if(panel.page_count <= 1)
		maptext = null
		return
	maptext = MAPTEXT("<span style='font-size: 10pt; color: #b8b4b4;'>[panel.current_page]/[panel.page_count]</span>")

/atom/movable/screen/lobby/button/arrows/right_arrow/Click(location, control, params)
	. = ..()
	if(!.)
		return
	change_page(1)

#undef LOBBY_LIST_HEIGHT
#undef LOBBY_SCREEN_SLIDE_DURATION
#undef MOVE_AMOUNT
#undef BUTTONS_WEST_OFFSET
