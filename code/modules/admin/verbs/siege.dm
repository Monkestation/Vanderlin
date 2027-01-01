/client/proc/siege_panel()
	set name = "Siege Panel"
	set category = "Admin.Admin"
	holder?.siege_panel()

/client/proc/siege_pause()
	set name = "Pause or Resume Siege Timers"
	set category = "Admin.Admin"
	holder?.siege_panel(isnull(SSsiege.paused_at) ? "pause" : "resume")

/client/proc/siege_reinforce()
	set name = "Call Siege Reinforcements"
	set category = "Admin.Admin"
	holder?.siege_panel("wave")

/datum/admins/proc/siege_link(label, action, index = 0)
	return "<a href='byond://?src=[REF(src)];[HrefToken()];siege_action=[action];point=[index]'>[label]</a>"

/datum/admins/proc/siege_panel(action = "refresh", index = 0)
	if(!check_rights(R_ADMIN) || usr.client != owner)
		return
	if(GLOB.master_mode != "siege")
		to_chat(usr, span_warning("Siege is not selected for this round."))
		return
	var/datum/controller/subsystem/siege/S = SSsiege
	if(action != "refresh")
		siege_command(action, index)
	if(!usr?.client || usr.client != owner || !check_rights(R_ADMIN))
		return
	var/list/html = list({"<html><head><style>
	body {background:#161e26;color:#ede6d8;font:14px Verdana;padding:12px}
	h2 {margin:0 0 8px;color:#ffb14e} h3 {color:#f5cf96;margin:14px 0 6px}
	div {background:#242f3a;padding:10px;margin-bottom:8px;line-height:1.65}
	a {color:#ffb14e;text-decoration:underline;margin-right:10px}
	small {color:#c2cbd4} table {width:100%;color:#ede6d8;font:14px Verdana}
	td {padding:4px} b {color:#fff}
	</style></head><body>"})
	html += "<h2>Siege &nbsp; [siege_link("Refresh", "refresh")]</h2>"
	html += "<div>[jointext(S.status_lines(), "<br>")]</div>"
	var/live = S.active && SSticker.IsRoundInProgress() && SSticker.setup_done && !S.finished
	if(!S.finished)
		html += "<h3>Round clock</h3><div>"
		if(live)
			html += isnull(S.paused_at) ? siege_link("Pause timers", "pause") : siege_link("Resume timers", "resume")
			if(S.preparing)
				html += siege_link("Set preparation left", "prep")
				html += siege_link("Begin assault now", "begin")
			html += "<br><small>Pausing freezes Siege clocks and capture. Movement, combat and open ghost polls continue.</small><br>"
		else
			html += siege_link("Preparation ([S.setup_duration / 10]s)", "prep")
		html += siege_link(live && !S.preparing ? "Set assault time left" : "Assault duration ([S.duration / 10]s)", "assault")
		html += "</div><h3>Control points</h3><div>"
		html += siege_link("Solo capture time ([S.capture_duration / 10]s)", "speed")
		if(live)
			html += "<table>"
			for(var/i in 1 to length(S.points))
				var/obj/structure/siege_banner/point = S.points[i]
				var/state = i < S.active_index ? "Captured" : (i == S.active_index ? "[S.percent()]%" : "Locked")
				html += "<tr><td>[point.name]</td><td>[state]</td><td>[siege_link("Radius [point.capture_radius]", "radius", i)]</td><td>"
				if(!S.preparing)
					if(i == S.active_index)
						html += siege_link("Progress", "progress", i)
						html += siege_link("Capture", "capture", i)
					else
						html += siege_link("Make active", "select", i)
				html += "</td></tr>"
			html += "</table><small>Making a point active gives earlier points to Ossland and resets this point and those after it.</small>"
		html += "</div><h3>Ossland reinforcements</h3><div>"
		html += siege_link("Waves left ([S.waves])", "waves")
		html += siege_link("Raiders per wave ([S.wave_size])", "size")
		html += siege_link("Interval ([S.wave_interval / 10]s)", "interval")
		if(live && !S.preparing && S.waves && !S.recruiting)
			html += "<br>[siege_link("Set next wave delay", "delay")]"
			if(isnull(S.paused_at))
				html += siege_link("Call wave now", "wave")
		html += "</div>"
		if(live)
			html += "<h3>Leaders and hostages</h3><div>"
			html += S.monarch?.defeat_at ? siege_link("Set Monarch revival time", "monarch") : "Monarch has no death timer. "
			html += S.warlord?.defeat_at ? siege_link("Set Warlord revival time", "warlord") : "Warlord has no death timer."
			if(!S.preparing && !S.camp.supplied)
				html += "<br>[siege_link("Deliver blacksteel now", "supply")]"
				if(S.camp.shipment_at)
					html += siege_link("Restart hostage timers", "hostage")
			html += "</div><h3>End siege</h3><div>[siege_link("Vanderlin wins", "defense")] [siege_link("Ossland wins", "attack")] [siege_link("Stalemate", "draw")]</div>"
	html += "</body></html>"
	usr << browse(jointext(html, ""), "window=siege_control;size=740x770")

/datum/admins/proc/siege_command(action, index)
	if(!check_rights(R_ADMIN) || usr.client != owner)
		return
	var/datum/controller/subsystem/siege/S = SSsiege
	var/live = S.active && SSticker.IsRoundInProgress() && SSticker.setup_done
	var/lobby = SSticker.current_state <= GAME_STATE_PREGAME && !S.active
	if(S.finished || (!live && !lobby))
		return
	var/was_preparing = S.preparing
	var/old_index = S.active_index
	var/obj/structure/siege_banner/point
	if(index && index == round(index) && index >= 1 && index <= length(S.points))
		point = S.points[index]
	var/datum/siege_leader/leader
	var/old_deadline
	var/prompt
	var/current
	var/minimum = 1
	var/maximum = 7200
	var/confirm
	switch(action)
		if("prep")
			if(live && !S.preparing)
				return
			prompt = "Preparation seconds remaining"
			current = live ? (S.assault_start - S.siege_time()) / 10 : S.setup_duration / 10
		if("assault")
			prompt = "Assault seconds remaining"
			current = live && !S.preparing ? (S.assault_start + S.duration - S.siege_time()) / 10 : S.duration / 10
		if("speed")
			prompt = "Seconds for one unopposed raider to capture a point"
			current = S.capture_duration / 10
		if("waves")
			prompt = "Remaining reinforcement waves (0 disables automatic waves)"
			minimum = 0
			maximum = 30
			current = S.waves
		if("size")
			prompt = "Maximum volunteers per new wave"
			maximum = 30
			current = S.wave_size
		if("interval", "delay")
			if(action == "delay" && (!live || S.preparing || !S.waves || S.recruiting))
				return
			prompt = action == "delay" ? "Seconds until next wave" : "Wave interval in seconds, starting with the next wave"
			current = action == "delay" ? (S.next_wave - S.siege_time()) / 10 : S.wave_interval / 10
		if("radius")
			if(!point)
				return
			prompt = "[point.name] capture radius in tiles"
			maximum = 15
			current = point.capture_radius
		if("progress", "capture", "select")
			if(!live || S.preparing || !point || (action != "select" && index != S.active_index))
				return
			if(action == "progress")
				prompt = "[point.name] capture percentage"
				current = S.percent()
				minimum = 0
				maximum = 99
			else if(action == "capture")
				confirm = index == length(S.points) ? "Capture the Throne Room and end the round with an Ossland victory?" : "Give [point.name] to Ossland?"
			else
				confirm = "Activate [point.name]? Earlier points will be captured and all progress from here onward will be reset."
		if("pause", "resume")
			if(!live || (action == "pause") != isnull(S.paused_at))
				return
		if("begin")
			if(!live || !S.preparing)
				return
			confirm = "End preparation and unlock the gates now?"
		if("wave")
			if(!live || S.preparing || !S.waves || S.recruiting || !isnull(S.paused_at))
				return
			confirm = "Use one remaining wave to recruit up to [S.wave_size] ghost volunteers now?"
		if("monarch", "warlord")
			leader = action == "monarch" ? S.monarch : S.warlord
			if(!live || !leader?.defeat_at)
				return
			old_deadline = leader.defeat_at
			prompt = "Seconds left to revive the [leader.title]"
			current = (old_deadline - S.siege_time()) / 10
		if("supply", "hostage")
			if(!live || S.preparing || S.camp.supplied)
				return
			confirm = action == "supply" ? "Unlock blacksteel kits immediately for all Ossland fighters?" : "Restart all active heir capture timers at five minutes?"
		if("defense", "attack", "draw")
			if(!live)
				return
			confirm = "End the round now with [action == "defense" ? "a Vanderlin victory" : (action == "attack" ? "an Ossland victory" : "a stalemate")]?"
		else
			return

	var/value
	if(prompt)
		value = tgui_input_number(usr, prompt, "Siege", clamp(round(current), minimum, maximum), maximum, minimum)
		if(!isnum(value) || value < minimum || value > maximum)
			return
		value = round(value)
	if(confirm && tgui_alert(usr, confirm, "Siege", list("Confirm", "Cancel")) != "Confirm")
		return
	// Dialogs can outlast a phase, a leader death, or the admin's permission.
	if(!usr?.client || usr.client != owner || !check_rights(R_ADMIN) || S != SSsiege || GLOB.master_mode != "siege" || S.finished)
		return
	if(S.preparing != was_preparing || S.active_index != old_index || (live && !SSticker.IsRoundInProgress()) || (lobby && SSticker.current_state > GAME_STATE_PREGAME))
		return
	var/now = S.siege_time()
	var/change = "[prompt] set to [value]"
	switch(action)
		if("prep")
			S.setup_duration = value SECONDS
			if(live)
				S.assault_start = now + S.setup_duration
				S.next_wave = S.assault_start + S.wave_interval
				S.warned = FALSE
		if("begin")
			S.assault_start = now
			S.next_wave = now + S.wave_interval
			S.begin_assault()
			change = "Preparation ended early"
		if("assault")
			S.duration = value SECONDS
			if(live && !S.preparing)
				S.duration += now - S.assault_start
		if("pause", "resume")
			S.set_paused(action == "pause")
			change = action == "pause" ? "Siege timers paused" : "Siege timers resumed"
		if("waves")
			if(!S.waves && value && live)
				S.next_wave = (S.preparing ? S.assault_start : now) + S.wave_interval
			S.waves = value
		if("size")
			S.wave_size = value
		if("interval")
			S.wave_interval = value SECONDS
			if(live)
				S.next_wave = (S.preparing ? S.assault_start : now) + S.wave_interval
		if("delay")
			if(S.recruiting || !S.waves)
				return
			S.next_wave = now + value SECONDS
		if("wave")
			if(!S.call_wave())
				return
			change = "Reinforcement wave called early"
		if("speed")
			var/new_duration = value SECONDS
			S.progress *= new_duration / S.capture_duration
			S.capture_duration = new_duration
		if("radius")
			point.capture_radius = value
		if("progress")
			S.progress = value * S.capture_duration / 100
			S.last_tick = now
		if("select")
			S.activate_point(index)
			change = "[point.name] is now the active objective"
		if("capture")
			S.capture_point()
			change = "Ossland captured [point.name]"
		if("monarch", "warlord")
			if(!leader || leader.defeat_at != old_deadline)
				return
			leader.defeat_at = now + value SECONDS
		if("supply")
			if(S.camp.supplied)
				return
			S.camp.deliver_supplies()
			change = "Blacksteel supplies delivered"
		if("hostage")
			if(!S.camp.shipment_at || S.camp.supplied)
				return
			S.camp.captive_deadlines.Cut()
			S.camp.shipment_at = null
			S.camp.check_captives()
			change = "Hostage timers restarted"
		if("defense", "attack", "draw")
			change = action == "defense" ? "Vanderlin wins" : (action == "attack" ? "Ossland wins" : "Stalemate")
			S.end_siege(change)
	log_admin("[key_name_admin(usr)] adjusted Siege. [change].")
	message_admins("[key_name_admin(usr)] adjusted Siege. [change].")
	if(live && !S.finished && !(action in list("wave", "capture", "supply", "begin")))
		to_chat(world, span_boldannounce("Siege update: [change]."))
