TIMER_SUBSYSTEM_DEF(runechat)
	name = "Runechat"
	priority = FIRE_PRIORITY_DEFAULT

	theatrical_msg = "Visualising words..."

	var/list/datum/callback/message_queue = list()

/datum/controller/subsystem/timer/runechat/fire(resumed)
	var/processed = 0
	while(processed < length(message_queue))
		var/datum/callback/queued_message = message_queue[++processed]
		queued_message.Invoke()
		if(MC_TICK_CHECK)
			break
	if(processed)
		message_queue.Cut(1, processed + 1)
