/obj/item/weapon/proc/launch_throw(mob/thrower, atom/target)
	if(!isturf(loc) || throw_speed <= 0 || throw_range <= 0 || HAS_TRAIT(src, TRAIT_NODROP))
		return
	if(move_resist == INFINITY || thrower.move_force < move_resist * MOVE_FORCE_THROW_RATIO)
		return
	thrownby = WEAKREF(thrower)
	var/obj/projectile/bullet/thrown_weapon/flight = new(loc)
	flight.firer = thrower
	flight.def_zone = thrower.zone_selected
	flight.preparePixelProjectile(target, thrower)
	flight.load_weapon(src)
	flight.fire()

/// The projectile only transports the weapon. The limb takes ownership on a successful embed.
/obj/projectile/bullet/thrown_weapon
	embedchance = 100
	impact_effect_type = null
	hitsound_wall = null
	icon_state = ""
	var/turf/destination

/obj/projectile/bullet/thrown_weapon/proc/load_weapon(obj/item/weapon/weapon)
	dropped = weapon
	weapon.forceMove(src)
	name = weapon.name
	damage = weapon.throwforce
	armor_penetration = weapon.armor_penetration
	woundclass = weapon.thrown_bclass
	speed = 1 / weapon.throw_speed
	destination = get_turf(original)
	// Projectile steps are one tile long even on diagonals.
	range = CEILING(weapon.throw_range / max(abs(sin(Angle)), abs(cos(Angle))), 1)
	decayedRange = range
	add_overlay(weapon.throw_appearance(0))

/obj/projectile/bullet/thrown_weapon/Range()
	if(loc == destination)
		on_range()
		return
	return ..()

/obj/projectile/bullet/thrown_weapon/on_hit(atom/target, blocked, pierce_hit)
	if(istype(dropped, /obj/item/weapon))
		var/obj/item/weapon/weapon = dropped
		weapon.throw_rotation = Angle - weapon.throw_sprite_angle
	return ..()

/obj/projectile/bullet/thrown_weapon/handle_drop()
	if(QDELETED(dropped) || dropped.loc != src)
		return
	var/obj/item/weapon/weapon = dropped
	dropped = null
	var/turf/landing = get_turf(src) || starting
	weapon.throw_rotation = Angle - weapon.throw_sprite_angle
	weapon.forceMove(landing)
	weapon.update_transform()
	landing?.make_landing_effect()

/obj/projectile/bullet/thrown_weapon/Destroy()
	// Covers misses, blocked hits and early deletion. Never pull a weapon out of a limb.
	handle_drop()
	destination = null
	return ..()

/obj/item/proc/throw_appearance(angle)
	var/mutable_appearance/sprite = mutable_appearance(icon, icon_state, color = color)
	var/list/dimensions = get_icon_dimensions(icon)
	sprite.pixel_x = (world.icon_size - dimensions["width"]) / 2
	sprite.pixel_y = (world.icon_size - dimensions["height"]) / 2
	var/matrix/rotation = matrix()
	rotation.Turn(angle - throw_sprite_angle)
	sprite.transform = rotation
	return sprite

// Ordinary throws (e.g. explosion debris) have no projectile armor result.
/obj/item/weapon/can_embed()
	if(!isnull(throw_sprite_angle) && !istype(loc, /obj/projectile/bullet/thrown_weapon))
		return FALSE
	return ..()

/obj/item/proc/turn_embedded_weapon(mob/living/victim, old_dir, new_dir)
	SIGNAL_HANDLER
	update_embed_visual(new_dir)

/// Falling sideways can change facing via animate() without calling setDir().
/obj/item/proc/refresh_embedded_pose(mob/living/victim)
	SIGNAL_HANDLER
	update_embed_visual(victim.dir)

/// A separate click target for each shaft. The actual item stays inside its limb.
/obj/effect/embedded_projectile
	vis_flags = VIS_INHERIT_PLANE
	layer = ABOVE_MOB_LAYER
	mouse_opacity = MOUSE_OPACITY_ICON
	var/obj/item/projectile_item
	var/mob/living/wearer
	var/slot_offset = 0

/obj/effect/embedded_projectile/Initialize(mapload, obj/item/item, mob/living/victim)
	. = ..()
	if(!item || !victim)
		return INITIALIZE_HINT_QDEL
	projectile_item = item
	wearer = victim
	name = item.name
	icon = item.icon
	icon_state = item.icon_state
	color = item.color
	// Alternate offsets on either side of the first hit, reusing gaps after removal.
	var/list/occupied = list()
	for(var/obj/effect/embedded_projectile/other in victim.vis_contents)
		if(other.projectile_item.loc == item.loc)
			occupied += other.slot_offset
	while(slot_offset in occupied)
		slot_offset = slot_offset > 0 ? -slot_offset : 3 - slot_offset

/obj/effect/embedded_projectile/Destroy()
	projectile_item = null
	wearer = null
	return ..()

/obj/effect/embedded_projectile/Click(location, control, params)
	if(QDELETED(wearer) || QDELETED(projectile_item))
		return
	var/list/modifiers = params2list(params)
	if(!isliving(usr) || !modifiers[LEFT_CLICK] || modifiers[SHIFT_CLICKED] || modifiers[CTRL_CLICKED] || modifiers[ALT_CLICKED] || usr.get_active_held_item() || !usr.Adjacent(wearer))
		return usr.ClickOn(wearer, params)
	if(usr.next_move > world.time || usr.check_click_intercept(modifiers, src))
		return
	wearer.try_remove_embedded_item(usr, projectile_item)

/obj/item/proc/update_embed_visual(facing)
	if(!embed_visual)
		return
	var/obj/item/bodypart/limb = loc
	var/zone = istype(limb) ? limb.body_zone : BODY_ZONE_CHEST
	var/side = 0
	var/height = 2
	switch(zone)
		if(BODY_ZONE_HEAD)
			height = 10
		if(BODY_ZONE_L_ARM, BODY_ZONE_R_ARM)
			side = zone == BODY_ZONE_L_ARM ? 6 : -6
			height = 1
		if(BODY_ZONE_L_LEG, BODY_ZONE_R_LEG)
			side = zone == BODY_ZONE_L_LEG ? 3 : -3
			height = -8

	// Rotate the shaft around its buried point, keeping left and right anatomical.
	var/facing_angle = dir2angle(facing)
	var/angle = embed_angle + facing_angle
	var/visual_scale = 0.7
	var/matrix/rotation = matrix()
	rotation.Scale(visual_scale)
	rotation.Turn(angle - throw_sprite_angle)
	embed_visual.transform = rotation
	var/list/dimensions = get_icon_dimensions(icon)
	var/reach = embed_tip_offset * visual_scale
	var/spacing = embed_visual.slot_offset
	embed_visual.pixel_x = (world.icon_size - dimensions["width"]) / 2 + round(-side * cos(facing_angle) - reach * sin(angle) + spacing * cos(angle))
	embed_visual.pixel_y = (world.icon_size - dimensions["height"]) / 2 + round(height - reach * cos(angle) - spacing * sin(angle))

/// Only full-length projectiles opt into visible embedding. Small shot keeps its ordinary wound behavior.
/obj/projectile/proc/uses_visible_embedding()
	var/obj/item/ammo = ammo_type
	return embedchance && (istype(src, /obj/projectile/bullet/thrown_weapon) || (ispath(ammo, /obj/item) && initial(ammo.embed_tip_offset)))

/// Called after on_hit has populated dropped, but before normal turf impact releases it.
/turf/closed/wall/proc/try_embed_projectile(obj/projectile/shot)
	if(!shot.uses_visible_embedding() || shot.armor_penetration < embed_protection)
		return FALSE
	var/obj/item/item = shot.dropped
	if(QDELETED(item) || item.loc != shot || item.anchored || !item.can_embed())
		return FALSE

	// Place the tip just inside the struck face, leaving the shaft pointing back at the shooter.
	var/reach = item.embed_tip_offset * (item.dropshrink || 1)
	shot.dropped = null
	item.forceMove(src)
	item.throw_rotation = shot.Angle - item.throw_sprite_angle
	item.update_transform()
	item.pixel_x = item.base_pixel_x + round(12 * clamp(shot.x - x, -1, 1) - reach * sin(shot.Angle))
	item.pixel_y = item.base_pixel_y + round(12 * clamp(shot.y - y, -1, 1) - reach * cos(shot.Angle))
	item.AddComponent(/datum/component/wall_embed)
	playsound(src, 'sound/combat/newstuck.ogg', 60, TRUE)
	return TRUE

/// Keep the actual item clickable and release it when extracted or when its wall disappears.
/datum/component/wall_embed
	dupe_mode = COMPONENT_DUPE_UNIQUE
	var/turf/closed/wall/wall

/datum/component/wall_embed/Initialize()
	var/obj/item/item = parent
	if(!istype(item) || !iswallturf(item.loc))
		return COMPONENT_INCOMPATIBLE
	wall = item.loc
	item.is_embedded = TRUE
	item.set_anchored(TRUE)
	RegisterSignal(wall, COMSIG_TURF_CHANGE, PROC_REF(release_item))
	RegisterSignal(item, COMSIG_MOVABLE_MOVED, PROC_REF(release_item))
	RegisterSignals(item, list(COMSIG_ATOM_ATTACK_HAND, COMSIG_ITEM_PICKUP), PROC_REF(pull_free))

/datum/component/wall_embed/proc/pull_free(obj/item/item, mob/user)
	SIGNAL_HANDLER
	to_chat(user, span_notice("I pull \the [item] out of \the [wall]."))
	playsound(wall, 'sound/foley/flesh_rem.ogg', 60, TRUE, -2)
	qdel(src)

/datum/component/wall_embed/proc/release_item()
	SIGNAL_HANDLER
	qdel(src)

/datum/component/wall_embed/UnregisterFromParent()
	var/obj/item/item = parent
	UnregisterSignal(wall, COMSIG_TURF_CHANGE)
	UnregisterSignal(item, list(COMSIG_ATOM_ATTACK_HAND, COMSIG_MOVABLE_MOVED, COMSIG_ITEM_PICKUP))
	wall = null
	item.is_embedded = FALSE
	item.set_anchored(FALSE)
	item.pixel_x = item.base_pixel_x
	item.pixel_y = item.base_pixel_y
	return ..()
