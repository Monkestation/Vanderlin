/obj/projectile/bullet/reusable/dart
	name = "dart"
	desc = "A thorn fashioned into a primitive dart."
	icon = 'icons/roguetown/weapons/ammo.dmi'
	icon_state = "dart_proj"
	ammo_type = /obj/item/ammo_casing/caseless/dart
	range = 6
	hitsound = 'sound/combat/hits/hi_arrow2.ogg'
	embedchance = 100
	woundclass = BCLASS_STAB
	damage = 20
	speed = 0.3
	accuracy = 50

/obj/projectile/bullet/reusable/dart/Initialize(mapload, ...)
	. = ..()
	create_reagents(50, NO_REACT)

/obj/projectile/bullet/reusable/dart/poison
	name = "poison dart"
	desc = "A dart with its tip coated in a weak poison."
	icon_state = "dartpoison_proj"
	ammo_type = /obj/item/ammo_casing/caseless/dart/poison
