/datum/action/cooldown/self_amputation
	name = "Drop a limb"
	desc = "Concentrate to make a limb pop right off your body."

/datum/action/cooldown/self_amputation/Trigger(trigger_flags, atom/target)
	. = ..()

	var/mob/living/carbon/carbon_owner = owner

	if(!istype(carbon_owner))
		return

	var/list/parts = list()
	for(var/obj/item/bodypart/to_remove as anything in carbon_owner.bodyparts)
		if(to_remove.body_zone == BODY_ZONE_CHEST || !to_remove.dismemberable)
			continue
		parts += to_remove

	if(!length(parts))
		to_chat(owner, span_notice("You can't shed any more limbs!"))
		return

	var/obj/item/bodypart/to_remove = tgui_input_list(owner, "Choose a limb to shed", "Autotomy", parts, "Choose a limb to shed")

	if(!to_remove)
		return

	playsound(owner, 'sound/effects/pop.ogg', 50, TRUE)

	to_remove.dismember()
