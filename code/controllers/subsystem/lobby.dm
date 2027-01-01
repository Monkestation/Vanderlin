SUBSYSTEM_DEF(lobbymenu)
	name = "Lobbyrefresh"
	wait = 1 SECONDS
	priority = 100
	flags = SS_NO_INIT
	runlevels = RUNLEVEL_SETUP | RUNLEVEL_LOBBY | RUNLEVEL_GAME | RUNLEVEL_POSTGAME
	var/list/currentrun = list()

/datum/controller/subsystem/lobbymenu/fire(resumed = 0)
	if(!resumed)
		currentrun = GLOB.new_player_list.Copy()

	while(currentrun.len)
		var/mob/dead/new_player/player = currentrun[currentrun.len]
		currentrun.len--
		if(player?.client && istype(player.hud_used, /datum/hud/new_player))
			var/datum/hud/new_player/lobby_hud = player.hud_used
			lobby_hud.refresh_menu()
		if (MC_TICK_CHECK)
			return
