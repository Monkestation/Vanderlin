/mob/living/Logout()
	if(scoping || looking_vertically)
		stop_looking()
	update_z(null)
	STOP_PROCESSING(SSclient_mobs, src)
	..()
	if(!key && mind) //key and mind have become separated.
		mind.active = FALSE	//This is to stop say, a mind.transfer_to call on a corpse causing a ghost to re-enter its body.
