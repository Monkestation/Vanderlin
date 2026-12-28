/obj/projectile/bullet/reusable
	name = "reusable bullet"
	desc = ""
	ammo_type = /obj/item/ammo_casing/caseless
	impact_effect_type = null

/obj/projectile/bullet/reusable/handle_drop()
	if(ammo_type)
		if(dropped)
			dropped.forceMove(get_turf(src))
		else
			dropped = new ammo_type(get_turf(src))

/obj/projectile/bullet/reusable/on_hit(atom/target, blocked, pierce_hit)
	if(!dropped && ammo_type)
		dropped = new ammo_type(src)
	if(dropped?.embed_tip_offset)
		dropped.throw_rotation = Angle - dropped.throw_sprite_angle
	. = ..()
	if(!dropped?.embed_tip_offset || !reagents)
		return
	// The resolved hit zone and penetration already came from bullet_act.
	if(iscarbon(target) && embedchance && blocked != 100)
		var/mob/living/carbon/victim = target
		if(victim.can_inject(null, FALSE, def_zone))
			reagents.reaction(victim, INJECT)
			reagents.trans_to(victim, reagents.total_volume)
			return
	DISABLE_BITFIELD(reagents.flags, NO_REACT)
	reagents.handle_reactions()

/obj/projectile/bullet/reusable/Destroy()
	// Shields, walls and early deletion may skip the ordinary drop callback.
	if(!QDELETED(dropped) && dropped.embed_tip_offset && dropped.loc == src)
		handle_drop()
	return ..()

/obj/projectile/bullet/reusable/on_range()
	handle_drop()
	return ..()
