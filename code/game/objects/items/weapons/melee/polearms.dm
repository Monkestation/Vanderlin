/* POLEARMS
==========================================================*/

/obj/item/weapon/polearm
	throwforce = DAMAGE_STAFF
	icon = 'icons/roguetown/weapons/64/polearms.dmi'
	wdefense = GREAT_PARRY
	SET_BASE_PIXEL(-16, -16)
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	bigboy = TRUE
	gripsprite = TRUE
	wlength = WLENGTH_GREAT
	w_class = WEIGHT_CLASS_BULKY
	resistance_flags = FLAMMABLE // Weapon made mostly of wood
	max_blade_int = 100
	associated_skill = /datum/attribute/skill/combat/polearms
	drop_sound = 'sound/foley/dropsound/wooden_drop.ogg'
	parrysound = list('sound/combat/parry/wood/parrywood (1).ogg', 'sound/combat/parry/wood/parrywood (2).ogg', 'sound/combat/parry/wood/parrywood (3).ogg')
	thrown_bclass = BCLASS_STAB
	grid_height = 96
	grid_width = 64
	sellprice = 20
	item_weight = 2 KILOGRAMS

/obj/item/weapon/polearm/Initialize()
	. = ..()
	AddElement(/datum/element/walking_stick)

/obj/item/weapon/polearm/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -7,"sy" = 2,"nx" = 7,"ny" = 3,"wx" = -2,"wy" = 1,"ex" = 1,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 30,"eturn" = -30,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.6,"sx" = 5,"sy" = -3,"nx" = -5,"ny" = -2,"wx" = -5,"wy" = -1,"ex" = 3,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -22,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)


//................ Wooden Staff ............... //
/obj/item/weapon/polearm/woodstaff
	name = "wooden staff"
	desc = "The ultimate tool of travel for weary wanderers. Support your weight, or crack the heads that don't support you."
	icon_state = "woodstaff"
	force =  DAMAGE_STAFF
	force_wielded =  DAMAGE_STAFF_WIELD
	wdefense = GREAT_PARRY
	wlength = WLENGTH_LONG
	possible_item_intents = list(POLEARM_BASH)
	gripped_intents = list(POLEARM_BASH, MACE_WOODSMASH)
	max_integrity = INTEGRITY_STATIC_200
	smeltresult = /obj/item/fertilizer/ash
	slot_flags = ITEM_SLOT_BACK
	sharpness = IS_BLUNT
	sellprice = 5
	item_weight = 1 KILOGRAMS
	weapon_special = /datum/special_intent/quarterstaff_sweep
	associated_skill = /datum/attribute/skill/combat/polearms/staves

/obj/item/weapon/polearm/woodstaff/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -6,"sy" = -1,"nx" = 8,"ny" = 0,"wx" = -4,"wy" = 0,"ex" = 2,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 32,"eturn" = -23,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.6,"sx" = 4,"sy" = -2,"nx" = -3,"ny" = -2,"wx" = -5,"wy" = -1,"ex" = 3,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -22,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

//................ Quarterstaff ............... //!
/obj/item/weapon/polearm/woodstaff/quarterstaff
	name = "wooden quarterstaff"
	desc = "A staff that makes any journey easier. Durable and swift, capable of bludgeoning stray volves and ruffians alike."
	icon_state = "quarterstaff"
	force_wielded =  DAMAGE_STAFF_WIELD + 3
	max_integrity = INTEGRITY_QUARTERSTAFF * INTEGRITY_MOD_LEATHER
	sellprice = 10
	item_weight = 1.2 KILOGRAMS

//................ Iron-shod Staff ............... //
/obj/item/weapon/polearm/woodstaff/quarterstaff/iron
	name = "iron quarterstaff"
	desc = "A perfect tool for bounty hunters who prefer their prisoners broken and bruised, but not slain. This reinforced staff is capable of clubbing even an armed opponent into submission with some carefully-placed strikes."
	icon_state = "quarterstaff_iron"
	force = DAMAGE_STAFF + 4
	force_wielded = DAMAGE_STAFF_WIELD + 5
	gripped_intents = list(POLEARM_BASH, MACE_SMASH)
	max_integrity = INTEGRITY_QUARTERSTAFF * INTEGRITY_MOD_IRON
	minstr = 7
	item_weight = 1 KILOGRAMS
	smeltresult = null
	melting_material = /datum/material/iron
	melt_amount = 75

/obj/item/weapon/polearm/woodstaff/quarterstaff/steel
	name = "steel quarterstaff"
	desc = "An unusual sight, a knightly combat staff made out of worked steel and reinforced wood. It is a heavy and powerful weapon, more than capable of beating the living daelights out of any brigand."
	icon_state = "quarterstaff_steel"
	force = DAMAGE_STAFF + 6
	force_wielded =  DAMAGE_STAFF_WIELD + 7
	gripped_intents = list(POLEARM_BASH, MACE_SMASH)
	max_integrity = INTEGRITY_QUARTERSTAFF * INTEGRITY_MOD_STEEL
	minstr = 7
	item_weight = 1 KILOGRAMS
	smeltresult = null
	melting_material = /datum/material/steel
	melt_amount = 75

/obj/item/weapon/polearm/woodstaff/quarterstaff/silver
	name = "silver quarterstaff"
	desc = "A quarterstaff with silver reinforcements, more effective against supernatural foes than a steel quarterstaff."
	icon_state = "quarterstaff_silver"
	force = DAMAGE_STAFF + 6
	force_wielded =  DAMAGE_STAFF_WIELD + 7
	gripped_intents = list(POLEARM_BASH, MACE_SMASH)
	max_integrity = INTEGRITY_QUARTERSTAFF * INTEGRITY_MOD_SILVER
	minstr = 7
	item_weight = 1 KILOGRAMS
	smeltresult = null
	melting_material = /datum/material/silver
	melt_amount = 75

/obj/item/weapon/polearm/woodstaff/quarterstaff/silver/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/silver)

/obj/item/weapon/polearm/woodstaff/quarterstaff/gold
	name = "golden quarterstaff"
	desc = "The astute may point out that this staff is poorly-designed. They would be correct. Gold, even low-carat, is a bad material for a \
	weapon. This one additionally manages to be doubly-sinned by having a heavy chunk of gold at the end. It's almost a polehammer. Practical? \
	No. But it makes a statement."
	icon_state = "quarterstaff_gold"
	force = DAMAGE_STAFF + 6
	force_wielded =  DAMAGE_STAFF_WIELD + 7
	gripped_intents = list(POLEARM_BASH, MACE_SMASH)
	max_integrity = INTEGRITY_QUARTERSTAFF * INTEGRITY_MOD_GOLD
	minstr = 8
	item_weight = 1.5 KILOGRAMS
	smeltresult = null
	melting_material = /datum/material/gold
	melt_amount = 75

/obj/item/weapon/polearm/woodstaff/quarterstaff/blacksteel
	name = "blacksteel quarterstaff"
	desc = "A quarterstaff reinforced with blacksteel tips. One might imagine that the elegance of such a design hardly befits the people \
	who would traditionally wield such a weapon; then again, who are we to judge?"
	icon_state = "quarterstaff_blacksteel"
	force = DAMAGE_STAFF + 8
	force_wielded =  DAMAGE_STAFF_WIELD + 8
	max_integrity = INTEGRITY_QUARTERSTAFF * INTEGRITY_MOD_BLACKSTEEL
	smeltresult = null
	melting_material = /datum/material/blacksteel
	melt_amount = 75

/obj/item/weapon/polearm/woodstaff/quarterstaff/bloodsteel
	name = "bloodsteel quarterstaff"
	desc = "A quarterstaff with bloodsteel reinforcements. One would think such a material would be better used on a sharper implement of war, but who are we to judge?"
	icon_state = "quarterstaff_bloodsteel"
	force = DAMAGE_STAFF + 6
	force_wielded =  DAMAGE_STAFF_WIELD + 7
	max_integrity = INTEGRITY_QUARTERSTAFF * INTEGRITY_MOD_BLOODSTEEL
	smeltresult = null
	melting_material = /datum/material/bloodsteel
	melt_amount = 75
	sellprice = 0

/obj/item/weapon/polearm/woodstaff/quarterstaff/bloodsteel/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/bloodcurse)

/obj/item/weapon/polearm/woodstaff/quarterstaff/bloodsteel/relic
	name = "\proper remorse"
	desc = "An ancient bloodsteel staff once wielded by the first mortal Blood Mage. You will learn remorse, and it will hurt."
	max_integrity = INTEGRITY_QUARTERSTAFF * INTEGRITY_MOD_BLOODSTEEL * INTEGRITY_SPECIAL_BONUS
	examine_highlight_type = /datum/examine_highlight/heresy_alarming/bloodmagic/relic

/obj/item/weapon/polearm/woodstaff/seer
	name = "staff of the rous seer"
	desc = "A staff used by the rousman seers, mainly to protect themselves."
	icon_state = "seerstaff"
	force_wielded =  DAMAGE_STAFF_WIELD + 3
	sellprice = 100
	item_weight = 1.2 KILOGRAMS

//................ Spear ............... //
/obj/item/weapon/polearm/spear
	name = "spear"
	/// Rotation from the resting sprite, which points northeast.
	var/throw_rotation = 0
	desc = "The humble spear. Use the pointy end."
	icon_state = "spear"
	force = DAMAGE_SPEARPLUS
	force_wielded = DAMAGE_SPEAR_WIELD
	throwforce = DAMAGE_SPEAR
	wbalance = GOOD_PARRY
	possible_item_intents = list(SPEAR_THRUST, POLEARM_BASH) //bash is for nonlethal takedowns, only targets limbs
	gripped_intents = list(POLEARM_THRUST, SPEAR_CUT, POLEARM_BASH)
	max_blade_int = 150

	slot_flags = ITEM_SLOT_BACK
	melt_amount = 50
	melting_material = /datum/material/iron
	thrown_bclass = BCLASS_STAB
	sellprice = 22
	item_weight = 1 KILOGRAMS
	max_integrity = INTEGRITY_SPEAR * INTEGRITY_MOD_IRON
	weapon_special = /datum/special_intent/polearm_backstep

/obj/item/weapon/polearm/spear/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/twirlable)
	flags_1 |= NO_SPIN_ON_THROW_1
	RegisterSignal(src, COMSIG_MOVABLE_POST_THROW, PROC_REF(aim_throw))

/obj/item/weapon/polearm/spear/proc/aim_throw(obj/item/source, datum/thrownthing/flight)
	SIGNAL_HANDLER
	if(!flight.starting_turf || !flight.target_turf)
		return
	var/dx = flight.target_turf.x - flight.starting_turf.x
	var/dy = flight.target_turf.y - flight.starting_turf.y
	if(dx || dy)
		throw_rotation = delta_to_angle(dx, dy) - 45
		update_transform()

/obj/item/weapon/polearm/spear/update_transform()
	. = ..()
	if(throw_rotation && isturf(loc))
		var/matrix/rotation = matrix(transform)
		rotation.Turn(throw_rotation)
		transform = rotation

/obj/item/weapon/polearm/spear/pickup(mob/user)
	throw_rotation = 0
	update_transform()
	return ..()

/obj/item/weapon/polearm/spear/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -7,"sy" = 2,"nx" = 7,"ny" = 3,"wx" = -2,"wy" = 1,"ex" = 1,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 30,"eturn" = -30,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.6,"sx" = 5,"sy" = -3,"nx" = -5,"ny" = -2,"wx" = -5,"wy" = -1,"ex" = 3,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -22,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)


/obj/item/weapon/polearm/spear/steel
	name = "steel spear"
	desc = "A spear with a steel head, more durable and effective than a simple iron spear."
	icon_state = "spear_sk"
	force = DAMAGE_SPEARPLUS + 2
	force_wielded = DAMAGE_SPEAR_WIELD + 2
	wbalance = GREAT_PARRY
	max_integrity = INTEGRITY_SPEAR * INTEGRITY_MOD_STEEL
	max_blade_int = 200
	melting_material = /datum/material/steel
	sellprice = 40
	item_weight = 1 KILOGRAMS

/obj/item/weapon/polearm/spear/steel/baotha
	name = "laced swordstaff"
	desc = "Keep the rest at arm's length, lest you're burdened with the pain of remembrance."
	icon_state = "swordstaff"
	gripped_intents = list(POLEARM_THRUST, SPEAR_CUT, POLEARM_CHOP, POLEARM_BASH)
	max_integrity = INTEGRITY_SPEAR * INTEGRITY_MOD_BLACKSTEEL
	melting_material = /datum/material/blacksteel
	examine_highlight_type = /datum/examine_highlight/heresy_alarming/baotha

/obj/item/weapon/polearm/spear/steel/baotha/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/baothagift)

/obj/item/weapon/polearm/spear/steel/partizan
	name = "partizan"
	desc = "A spear with a heavy steel head, designed for stabbing and chopping."
	icon_state = "partizan"
	force = DAMAGE_SPEARPLUS + 3
	force_wielded = DAMAGE_SPEAR_WIELD + 5
	max_blade_int = 300
	max_integrity = INTEGRITY_SPEAR * INTEGRITY_MOD_STEEL * INTEGRITY_SPECIAL_BONUS
	sellprice = 50
	melt_amount = 100

/obj/item/weapon/polearm/spear/silver
	name = "silver spear"
	desc = "A spear with a silver head, more effective against supernatural foes than a steel spear."
	icon_state = "silverspear"
	force = DAMAGE_SPEARPLUS
	force_wielded = DAMAGE_SPEAR_WIELD
	wbalance = GREAT_PARRY
	max_integrity = INTEGRITY_SPEAR * INTEGRITY_MOD_SILVER
	max_blade_int = 200
	melting_material = /datum/material/silver
	sellprice = 60
	item_weight = 1 KILOGRAMS

/obj/item/weapon/polearm/spear/silver/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/silver)

/obj/item/weapon/polearm/spear/bloodsteel
	name = "bloodsteel spear"
	desc = "A spear with a pronged bloodsteel head."
	icon_state = "corruptspear"
	force = DAMAGE_SPEARPLUS + 2
	force_wielded = DAMAGE_SPEAR_WIELD + 2
	wbalance = GREAT_PARRY
	max_integrity = INTEGRITY_SPEAR * INTEGRITY_MOD_BLOODSTEEL
	max_blade_int = 240
	melting_material = /datum/material/bloodsteel
	sellprice = 0
	item_weight = 0.9 KILOGRAMS

/obj/item/weapon/polearm/spear/bloodsteel/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/bloodcurse)

/obj/item/weapon/polearm/spear/abyssor
	name = "depthseeker"
	desc = "An instrument of Abyssor's wrath to punish the ignorant."
	icon = 'icons/roguetown/weapons/64/patron.dmi'
	icon_state = "gsspear"
	force = DAMAGE_SPEARPLUS + 2
	force_wielded = DAMAGE_SPEAR_WIELD + 2
	throwforce = DAMAGE_SPEAR_WIELD
	max_blade_int = 200
	melting_material = /datum/material/steel
	item_weight = 1 KILOGRAMS
	max_integrity = INTEGRITY_SPEAR * INTEGRITY_MOD_STEEL * INTEGRITY_SPECIAL_BONUS
	examine_highlight_type = /datum/examine_highlight/divine_weapon/abyssor

//................ Psydonian Spear ............... //
/obj/item/weapon/polearm/spear/psydon
	name = "psydonian spear"
	desc = "A polearm with a twisting trident head, perfect for mangling the bodies of the impure."
	icon = 'icons/roguetown/weapons/64/psydonite.dmi'
	icon_state = "psyspear"
	drop_sound = 'sound/foley/dropsound/blade_drop.ogg'
	force = DAMAGE_SPEARPLUS + 2
	resistance_flags = FIRE_PROOF
	melt_amount = null
	melting_material = null
	sellprice = 60
	item_weight = 1 KILOGRAMS
	max_integrity = INTEGRITY_SPEAR * INTEGRITY_MOD_SILVER

/obj/item/weapon/polearm/spear/psydon/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/silver)

/obj/item/weapon/polearm/spear/psydon/noblessing
	item_weight = 2.5 KILOGRAMS

//gives this spear the generic blessing the other Psydonic weapons get
/obj/item/weapon/polearm/spear/psydon/noblessing/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/psyblessed, FALSE, 3, FALSE, 50, 1, TRUE)

/obj/item/weapon/polearm/spear/psydon/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -7,"sy" = 2,"nx" = 7,"ny" = 3,"wx" = -2,"wy" = 1,"ex" = 1,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 30,"eturn" = -30,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.6,"sx" = 5,"sy" = -3,"nx" = -5,"ny" = -2,"wx" = -5,"wy" = -1,"ex" = 3,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -22,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)


//................ Billhook ............... //
/obj/item/weapon/polearm/spear/billhook
	name = "billhook"
	desc = "A polearm with a curved krag, a Valorian design for dismounting mounted warriors and to strike down monstrous beasts."
	icon_state = "billhook"
	wbalance = EASY_TO_DODGE
	possible_item_intents = list(POLEARM_THRUST, POLEARM_BASH) //bash is for nonlethal takedowns, only targets limbs
	gripped_intents = list(POLEARM_THRUST, SPEAR_CUT, POLEARM_CHOP, POLEARM_BASH)
	resistance_flags = FIRE_PROOF
	drop_sound = 'sound/foley/dropsound/blade_drop.ogg'
	melting_material = /datum/material/steel
	sellprice = 60
	item_weight = 2 KILOGRAMS
	max_integrity = INTEGRITY_SPEAR * INTEGRITY_MOD_STEEL

/obj/item/weapon/polearm/spear/billhook/ji
	name = "steel dagger-ax"
	desc = "An eastern polearm of ancient design. It's rarely seen on the battlefield these daes."
	icon_state = "ji_steel"
	gripsprite = FALSE
	item_weight = 2 KILOGRAMS

/obj/item/weapon/polearm/spear/billhook/ji/iron
	name = "iron dagger-ax"
	icon_state = "ji_iron"
	force = DAMAGE_SPEAR
	force_wielded = DAMAGE_SPEAR_WIELD - 2
	max_blade_int = 150
	melting_material = /datum/material/iron
	item_weight = 2 KILOGRAMS
	max_integrity = INTEGRITY_SPEAR * INTEGRITY_MOD_IRON

/obj/item/weapon/polearm/spear/billhook/ji/bronze
	name = "bronze dagger-ax"
	icon_state = "ji_bronze"
	force = DAMAGE_SPEAR
	force_wielded = DAMAGE_SPEAR_WIELD - 3
	wdefense = GOOD_PARRY
	max_integrity = INTEGRITY_SPEAR * INTEGRITY_MOD_BRONZE
	max_blade_int = 100
	melting_material = /datum/material/bronze
	item_weight = 2 KILOGRAMS

//................ Stone Short Spear ............... //		- Short spears got shorter reach and worse wield effect, made for one handed and throwing
/obj/item/weapon/polearm/spear/stone
	name = "simple spear"
	desc = "One of the first weapons wielded by humenity, still as versatile now as it was then."
	icon_state = "stonespear"
	force = DAMAGE_SPEAR - 2
	force_wielded = DAMAGE_SPEAR + 2
	throwforce = DAMAGE_SPEAR
	wdefense = AVERAGE_PARRY
	wlength = WLENGTH_LONG
	max_blade_int = 50
	max_integrity = INTEGRITY_SPEAR * INTEGRITY_MOD_IMPROV

	smeltresult = /obj/item/fertilizer/ash
	melting_material = null
	melt_amount = 0
	sellprice = 5
	item_weight = 0.8 KILOGRAMS

//................ Javelin ............... //
/obj/item/weapon/polearm/spear/assegai
	name = "iron assegai"
	desc = "A long throwing spear originating from the east."
	icon = 'icons/roguetown/weapons/64/polearms.dmi'
	icon_state = "assegai_iron"
	force = DAMAGE_SPEAR
	force_wielded = DAMAGE_SPEARPLUS + 2
	throwforce = DAMAGE_SPEAR_WIELD
	wbalance = GOOD_PARRY
	wlength = WLENGTH_LONG

	gripsprite = FALSE
	melting_material = /datum/material/iron
	melt_amount = 100
	melt_amount = null
	melting_material = null
	throw_speed = 2
	embedding = list("embedded_pain_multiplier" = 3, "embed_chance" = 50, "embedded_fall_chance" = 0, "embedded_ignore_throwspeed_threshold" = 1)
	item_weight = 1.5 KILOGRAMS
	melt_amount = null

/obj/item/weapon/polearm/spear/assegai/steel
	name = "steel assegai"
	icon = 'icons/roguetown/weapons/64/polearms.dmi'
	icon_state = "assegai_steel"
	force = DAMAGE_SPEARPLUS
	force_wielded = DAMAGE_SPEAR_WIELD - 3
	wbalance = GREAT_PARRY
	max_blade_int = 200

	gripsprite = FALSE
	melting_material = /datum/material/steel
	item_weight = 1.5 KILOGRAMS
	max_integrity = INTEGRITY_SPEAR * INTEGRITY_MOD_STEEL

/obj/item/weapon/polearm/spear/javelin
	name = "copper javelin"
	desc = "Made for throwing, long out of favor and using inferior metals. It can still kill when your aim is true."
	icon_state = "cspear"
	force = DAMAGE_SPEAR - 2
	force_wielded = DAMAGE_SPEAR + 2
	wdefense = AVERAGE_PARRY
	wlength = WLENGTH_LONG
	max_blade_int = 50
	throwforce = DAMAGE_SPEAR_WIELD
	max_blade_int = 70
	melting_material = /datum/material/copper
	melt_amount = 75
	sellprice = 15
	throw_speed = 3
	embedding = list("embedded_pain_multiplier" = 4, "embed_chance" = 50, "embedded_fall_chance" = 0, "embedded_ignore_throwspeed_threshold" = 1)
	item_weight = 900 GRAMS
	max_integrity = INTEGRITY_JAVELIN * INTEGRITY_MOD_COPPER

/obj/item/weapon/polearm/spear/javelin/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.7,"sx" = -7,"sy" = 2,"nx" = 7,"ny" = 3,"wx" = -2,"wy" = 1,"ex" = 1,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 30,"eturn" = -30,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.7,"sx" = 5,"sy" = -3,"nx" = -5,"ny" = -2,"wx" = -5,"wy" = -1,"ex" = 3,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -22,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)

/obj/item/weapon/polearm/spear/javelin/iron
	name = "iron javelin"
	desc = "Heavier than a copper javelin, best suited for hunting beasts."
	icon = 'icons/roguetown/weapons/ammo.dmi'
	icon_state = "ijavelin"
	gripsprite = FALSE
	force = DAMAGE_SPEAR - 1
	force_wielded = DAMAGE_SPEAR + 3
	melting_material = /datum/material/iron
	melt_amount = 75
	throwforce = DAMAGE_SPEAR_WIELD + 5
	max_blade_int = 80
	throw_speed = 4
	embedding = list("embedded_pain_multiplier" = 5, "embed_chance" = 60, "embedded_fall_chance" = 0, "embedded_ignore_throwspeed_threshold" = 1)
	max_integrity = INTEGRITY_JAVELIN * INTEGRITY_MOD_IRON

/obj/item/weapon/polearm/spear/javelin/steel
	name = "steel javelin"
	desc = "A sturdy javelin made from steel, suitable for hunting knightly foes."
	icon = 'icons/roguetown/weapons/ammo.dmi'
	icon_state = "javelin"
	melting_material = /datum/material/steel
	melt_amount = 75
	throwforce = DAMAGE_SPEAR_WIELD + 10
	gripsprite = FALSE
	force = DAMAGE_SPEAR
	force_wielded = DAMAGE_SPEAR + 3
	max_blade_int = 100
	throw_speed = 4
	embedding = list("embedded_pain_multiplier" = 5, "embed_chance" = 75, "embedded_fall_chance" = 0, "embedded_ignore_throwspeed_threshold" = 1)
	max_integrity = INTEGRITY_JAVELIN * INTEGRITY_MOD_STEEL

/obj/item/weapon/polearm/spear/javelin/silver
	name = "silver javelin"
	desc = "A sturdy javelin made from silver, suitable for hunting supernatural foes."
	icon = 'icons/roguetown/weapons/ammo.dmi'
	icon_state = "sjavelin"
	gripsprite = FALSE
	force = DAMAGE_SPEAR
	force_wielded = DAMAGE_SPEAR + 3
	melting_material = /datum/material/silver
	melt_amount = 75
	throwforce = DAMAGE_SPEAR_WIELD + 8
	max_blade_int = 100
	throw_speed = 4
	embedding = list("embedded_pain_multiplier" = 5, "embed_chance" = 70, "embedded_fall_chance" = 0, "embedded_ignore_throwspeed_threshold" = 1)
	max_integrity = INTEGRITY_JAVELIN * INTEGRITY_MOD_SILVER

/obj/item/weapon/polearm/spear/javelin/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/silver)

/obj/item/weapon/polearm/spear/bone
	name = "bone javelin"
	desc = "Made by the tribes of the wilds for hunting. This spear will eventually kill your prey, if your aim remains true."
	icon_state = "bspear"
	throwforce = DAMAGE_SPEAR_WIELD
	max_blade_int = 60
	anvilrepair = /datum/attribute/skill/craft/crafting
	sellprice = 5
	throw_speed = 4
	embedding = list("embedded_pain_multiplier" = 4, "embed_chance" = 50, "embedded_fall_chance" = 0, "embedded_ignore_throwspeed_threshold" = 1)
	item_weight = 900 GRAMS
	smeltresult = /obj/item/fertilizer/ash
	melting_material = null
	melt_amount = 0
	max_integrity = INTEGRITY_SPEAR * INTEGRITY_MOD_IMPROV

/obj/item/weapon/polearm/spear/bone/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.7,"sx" = -7,"sy" = 2,"nx" = 7,"ny" = 3,"wx" = -2,"wy" = 1,"ex" = 1,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 30,"eturn" = -30,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.7,"sx" = 5,"sy" = -3,"nx" = -5,"ny" = -2,"wx" = -5,"wy" = -1,"ex" = 3,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -22,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)

/obj/item/weapon/polearm/spear/trollbone
	name = "troll-horn bone javelin"
	desc = "Made by the tribes of the wilds for hunting, and strengthened with a troll's horn. This spear will outlast your prey, if your aim remains true."
	icon_state = "bspear"
	throwforce = DAMAGE_SPEAR_WIELD
	max_blade_int = 60
	anvilrepair = /datum/attribute/skill/craft/crafting
	sellprice = 5
	throw_speed = 4
	embedding = list("embedded_pain_multiplier" = 4, "embed_chance" = 50, "embedded_fall_chance" = 0, "embedded_ignore_throwspeed_threshold" = 1)
	item_weight = 900 GRAMS
	smeltresult = /obj/item/fertilizer/ash
	melting_material = null
	melt_amount = 0
	max_integrity = INTEGRITY_SPEAR * INTEGRITY_MOD_IMPROV * INTEGRITY_SPECIAL_BONUS

/obj/item/weapon/polearm/spear/trollbone/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.7,"sx" = -7,"sy" = 2,"nx" = 7,"ny" = 3,"wx" = -2,"wy" = 1,"ex" = 1,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 30,"eturn" = -30,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.7,"sx" = 5,"sy" = -3,"nx" = -5,"ny" = -2,"wx" = -5,"wy" = -1,"ex" = 3,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -22,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)


//................ Halberd ............... //
/obj/item/weapon/polearm/halberd
	name = "halberd"
	desc = "A reinforced polearm for clobbering ordained with a crested axe head, pick, and sharp point. A royal arm for defence and aggression."
	icon = 'icons/roguetown/weapons/64/axes.dmi'
	icon_state = "halberd"
	force = DAMAGE_SPEAR
	force_wielded = DAMAGE_HALBERD_WIELD
	wbalance = EASY_TO_DODGE
	slowdown = 1
	possible_item_intents = list(POLEARM_THRUST, POLEARM_BASH) //bash is for nonlethal takedowns, only targets limbs
	gripped_intents = list(POLEARM_THRUST, SPEAR_CUT, POLEARM_CHOP, POLEARM_BASH)
	max_blade_int = 300

	slot_flags = ITEM_SLOT_BACK
	drop_sound = 'sound/foley/dropsound/blade_drop.ogg'
	melting_material = /datum/material/steel
	melt_amount = 150
	sellprice = 90
	item_weight = 2.3 KILOGRAMS
	max_integrity = INTEGRITY_HALBERD * INTEGRITY_MOD_STEEL
	pickpocket_difficulty = SKILL_RANK_EXPERT
	weapon_special = /datum/special_intent/polearm_backstep

/obj/item/weapon/polearm/halberd/elvenglaive
	name = "elven glaive"
	desc = "A lightweight glaive crafted by elven smiths, designed to favor elegance and dexterity over brute strength."
	icon_state = "glaive"
	item_weight = 2.5 KILOGRAMS
	gripsprite = FALSE

/obj/item/weapon/polearm/halberd/silver
	name = "silver halberd"
	desc = "A halberd forged from silver, laying low the beasts of the nite."
	icon_state = "silverhalberd"
	force = DAMAGE_SPEAR
	force_wielded = DAMAGE_HALBERD_WIELD
	wbalance = EASY_TO_DODGE
	max_blade_int = 300
	melting_material = /datum/material/silver
	sellprice = 120
	max_integrity = INTEGRITY_HALBERD * INTEGRITY_MOD_SILVER

/obj/item/weapon/polearm/halberd/silver/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/silver)

/obj/item/weapon/polearm/halberd/truesilver
	name = "truesilver halberd"
	desc = "A halberd forged from truesilver, a favored weapon of the Lunar Order."
	icon_state = "lunar_halberd"
	force = DAMAGE_SPEAR
	force_wielded = DAMAGE_HALBERD_WIELD
	wbalance = EASY_TO_DODGE
	max_blade_int = 300
	melting_material = /datum/material/truesilver
	sellprice = 140
	max_integrity = INTEGRITY_HALBERD * INTEGRITY_MOD_TRUESILVER

/obj/item/weapon/polearm/halberd/truesilver/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/truesilver)

/obj/item/weapon/polearm/halberd/bloodsteel
	name = "bloodsteel halberd"
	desc = "A halberd forged from bloodsteel. The shimmering red metal makes it difficult to see all the blood..."
	icon_state = "corrupthalberd"
	force = DAMAGE_SPEAR + 2
	force_wielded = DAMAGE_HALBERD_WIELD + 2
	wbalance = EASY_TO_DODGE
	max_integrity = INTEGRITY_HALBERD * INTEGRITY_MOD_BLOODSTEEL
	max_blade_int = 300
	melting_material = /datum/material/bloodsteel
	melt_amount = 200
	sellprice = 0

/obj/item/weapon/polearm/halberd/bloodsteel/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/bloodcurse)

/obj/item/weapon/polearm/halberd/bloodsteel/relic
	name = "\proper vanguard"
	desc = "The forefront of fallen power and knowledge. The dark vanguard is coming..."
	max_integrity = INTEGRITY_HALBERD * INTEGRITY_MOD_BLOODSTEEL * INTEGRITY_SPECIAL_BONUS
	examine_highlight_type = /datum/examine_highlight/heresy_alarming/bloodmagic/relic

/obj/item/weapon/polearm/halberd/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -7,"sy" = 2,"nx" = 7,"ny" = 3,"wx" = -2,"wy" = 1,"ex" = 1,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 30,"eturn" = -30,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.6,"sx" = 5,"sy" = -3,"nx" = -5,"ny" = -2,"wx" = -5,"wy" = -1,"ex" = 3,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -22,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

/obj/item/weapon/polearm/halberd/blacksteel
	name = "blacksteel halberd"
	desc = "A graceful blacksteel weapon, shaped much like the wing of a dragon. May it sweep through your foes with grace, splattering flowing crimson with every blow."
	icon_state = "bs_halberd"
	force = DAMAGE_SPEARPLUS
	force_wielded = DAMAGE_HALBERD_WIELD + 2
	max_blade_int = 450
	melting_material = /datum/material/blacksteel
	melt_amount = 200
	sellprice = 250
	axe_cut = 20
	max_integrity = INTEGRITY_HALBERD * INTEGRITY_MOD_BLACKSTEEL

//................ Psydonian Halberd ............... //
/obj/item/weapon/polearm/halberd/psydon
	name = "psydonian halberd"
	desc = "A mighty halberd capable of cutting down the heretical with remarkable ease, be it effigy, man, or beast."
	icon = 'icons/roguetown/weapons/64/psydonite.dmi'
	icon_state = "psyhalberd"
	swingsound = BLADEWOOSH_MED
	axe_cut = 10
	resistance_flags = FIRE_PROOF
	smeltresult = /obj/item/ingot/silverblessed
	melting_material = /datum/material/silver
	melt_amount = 150
	sellprice = 100
	item_weight = 2.3 KILOGRAMS
	max_integrity = INTEGRITY_HALBERD * INTEGRITY_MOD_SILVER

/obj/item/weapon/polearm/halberd/psydon/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/psyblessed, FALSE, 3, FALSE, 50, 1, TRUE)

/obj/item/weapon/polearm/halberd/psydon/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -7,"sy" = 2,"nx" = 7,"ny" = 3,"wx" = -2,"wy" = 1,"ex" = 1,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 30,"eturn" = -30,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.6,"sx" = 5,"sy" = -3,"nx" = -5,"ny" = -2,"wx" = -5,"wy" = -1,"ex" = 3,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -22,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

/obj/item/weapon/polearm/halberd/psydon/relic
	name = "\proper sanctum"
	desc = "These silver-tipped polearms are the bulwark of the Ordo Venatari, borrowing techniques from the Ordo Benetarus. During the early sieges, the Ordos used these to hold the horrors at bay for forty daes and forty nites. A time always comes to fight - strike true."
	icon_state = "psyhalberd"
	item_weight = 3.5 KILOGRAMS
	max_integrity = INTEGRITY_HALBERD * INTEGRITY_MOD_SILVER * INTEGRITY_SPECIAL_BONUS
	examine_highlight_type = /datum/examine_highlight/psydonite_relic

/obj/item/weapon/polearm/halberd/psydon/relic/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/psyblessed, TRUE, 5, 100, 100, 1, TRUE)

//................ Bardiche ............... //
/obj/item/weapon/polearm/halberd/bardiche
	name = "bardiche"
	desc = "A grand axe of northernly design, renowned for easily chopping off limbs with brutal strength."
	icon_state = "bardiche"
	force = DAMAGE_AXE
	force_wielded = DAMAGE_HEAVYAXE_WIELD
	wdefense = AVERAGE_PARRY
	wbalance = VERY_EASY_TO_DODGE
	possible_item_intents = list(AXE_CUT)
	gripped_intents = list(AXE_CUT, AXE_GRTCHOP, SPEAR_THRUST)
	max_blade_int = 200

	swingsound = BLADEWOOSH_MED
	axe_cut = 10
	melting_material = /datum/material/iron
	melt_amount = 140
	sellprice = 30
	item_weight = 2.8 KILOGRAMS
	max_integrity = INTEGRITY_HALBERD * INTEGRITY_MOD_IRON

//originally in the axes.dm file, moved here because they inherit from the bardiche
//................ Woodcutter Axe ............... //
/obj/item/weapon/polearm/halberd/bardiche/woodcutter
	name = "woodcutter axe"
	desc = "The tool, weapon, and loyal companion of woodcutters. Able to chop mighty trees and repel the threats of the forest."
	icon = 'icons/roguetown/weapons/64/axes.dmi'
	icon_state = "woodcutter"
	force = DAMAGE_AXE
	force_wielded = DAMAGE_HEAVYAXE_WIELD
	gripped_intents = list(AXE_CUT, AXE_GRTCHOP)

	bigboy = TRUE
	parrysound = list('sound/combat/parry/wood/parrywood (1).ogg', 'sound/combat/parry/wood/parrywood (2).ogg', 'sound/combat/parry/wood/parrywood (3).ogg')
	resistance_flags = FLAMMABLE // Weapon made mostly of wood
	associated_skill = /datum/attribute/skill/combat/axesmaces //It's ultimately a massive axe
	axe_cut = 15
	melt_amount = 75
	sellprice = 20
	item_weight = 2 KILOGRAMS

	weapon_special = /datum/special_intent/axe_swing

/obj/item/weapon/woodchopper/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -7,"sy" = 2,"nx" = 7,"ny" = 3,"wx" = -2,"wy" = 1,"ex" = 1,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 30,"eturn" = -30,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.6,"sx" = 9,"sy" = -4,"nx" = -7,"ny" = 1,"wx" = -9,"wy" = 2,"ex" = 10,"ey" = 2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 5,"sturn" = -190,"wturn" = -170,"eturn" = -10,"nflip" = 4,"sflip" = 4,"wflip" = 1,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

/obj/item/weapon/polearm/halberd/bardiche/woodcutter/steel
	name = "felling axe"
	desc = "This is not just a tool, weapon, or loyal companion. It is a true feller of wood, able to drop the mightiest of the trees and beasts."
	icon_state = "swoodcutter"
	force = DAMAGE_AXE + 2
	wlength = WLENGTH_LONG
	max_blade_int = 300
	minstr = 9

	axe_cut = 15
	melting_material = /datum/material/steel
	melt_amount = 75
	sellprice = 50
	item_weight = 2.5 KILOGRAMS

	weapon_special = /datum/special_intent/axe_swing
	max_integrity = INTEGRITY_HALBERD * INTEGRITY_MOD_STEEL

//................ War Axe ............... //
//attempting to fix transformation issues//it worked wohoo, don't touch it.
/obj/item/weapon/polearm/halberd/bardiche/warcutter
	name = "footman war axe"
	desc = "An enormous spiked axe. The ideal choice for a militiaman wanting to cut a fancy noble whoreson down to size."
	icon = 'icons/roguetown/weapons/64/axes.dmi'
	icon_state = "warcutter"
	slot_flags = ITEM_SLOT_BACK
	force = DAMAGE_AXE
	force_wielded = DAMAGE_AXE_WIELD
	wdefense = GOOD_PARRY
	gripped_intents = list(AXE_CUT, AXE_GRTCHOP, AXE_THRUST, PICK_INTENT)

	bigboy = TRUE
	parrysound = list('sound/combat/parry/wood/parrywood (1).ogg', 'sound/combat/parry/wood/parrywood (2).ogg', 'sound/combat/parry/wood/parrywood (3).ogg')
	resistance_flags = FLAMMABLE // Weapon made mostly of wood
	associated_skill = /datum/attribute/skill/combat/axesmaces
	axe_cut = 15
	melt_amount = 150
	sellprice = 20
	item_weight = 2.3 KILOGRAMS

/obj/item/weapon/polearm/halberd/bardiche/warcutter/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -7,"sy" = 2,"nx" = 7,"ny" = 3,"wx" = -2,"wy" = 1,"ex" = 1,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 30,"eturn" = -30,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.7,"sx" = 5,"sy" = -2,"nx" = -5,"ny" = -2,"wx" = -5,"wy" = -2,"ex" = 5,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -22,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

/obj/item/weapon/polearm/halberd/bardiche/ancient
	name = "bardiche"
	desc = "A grand axe of northern design, renowned for easily chopping off limbs with brutal strength."
	icon_state = "ancient_bardiche"

/obj/item/weapon/polearm/halberd/bardiche/dendor
	name = "summer scythe"
	desc = "Summer's verdancy runs through the head of this scythe. All the more to sow."
	icon = 'icons/roguetown/weapons/64/patron.dmi'
	icon_state = "dendorscythe"
	gripped_intents = list(POLEARM_THRUST, SPEAR_CUT, POLEARM_CHOP, POLEARM_BASH)
	item_weight = 2.3 KILOGRAMS
	max_integrity = INTEGRITY_HALBERD * INTEGRITY_MOD_IRON * INTEGRITY_SPECIAL_BONUS
	examine_highlight_type = /datum/examine_highlight/divine_weapon/dendor

/obj/item/weapon/polearm/halberd/bardiche/captain
	name = "\proper deliverance"
	desc = "A glaive decorated with gold, forged for the Captain alongside their armor. To deliver justice with every wide swing."
	sellprice = 200
	icon_state = "capglaive"
	melting_material = /datum/material/steel
	item_weight = 2.3 KILOGRAMS
	max_integrity = INTEGRITY_HALBERD * INTEGRITY_MOD_STEEL * INTEGRITY_SPECIAL_BONUS

/obj/item/weapon/polearm/halberd/bardiche/glaive
	name = "steel glaive"
	desc = "A uniquely designed polearm, modeled after Deliverance. Excellent for chopping down your foes."
	icon_state = "glaive"
	force = DAMAGE_AXE + 2
	max_blade_int = 200
	melting_material = /datum/material/steel
	melt_amount = 150
	max_integrity = INTEGRITY_HALBERD * INTEGRITY_MOD_STEEL

//................ Eagle Beak ............... //
/obj/item/weapon/polearm/eaglebeak
	name = "eagle's beak"
	desc = "A reinforced pole affixed with an ornate steel eagle's head, of which it's beak is intended to pierce with great harm."
	icon_state = "eaglebeak"
	force = DAMAGE_SPEAR
	force_wielded = DAMAGE_HALBERD_WIELD
	wdefense = GOOD_PARRY
	wbalance = EASY_TO_DODGE
	slowdown = 1
	possible_item_intents = list(POLEARM_BASH, POLEARM_CHOP) //bash is for nonlethal takedowns, only targets limbs
	gripped_intents = list(POLEHAMMER_STRIKE, POLEARM_THRUST, MACE_HVYSMASH, DAZE_BASH)
	max_blade_int = 300
	max_integrity = INTEGRITY_HALBERD * INTEGRITY_MOD_STEEL

	slot_flags = ITEM_SLOT_BACK
	melting_material = /datum/material/steel
	melt_amount = 150
	sellprice = 60
	item_weight = 2 KILOGRAMS

	weapon_special = /datum/special_intent/ground_smash
	pickpocket_difficulty = SKILL_RANK_EXPERT

/obj/item/weapon/polearm/eaglebeak/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -8,"sy" = 6,"nx" = 8,"ny" = 6,"wx" = -5,"wy" = 6,"ex" = 0,"ey" = 6,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 32,"eturn" = -32,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.6,"sx" = 5,"sy" = -2,"nx" = -5,"ny" = -2,"wx" = -5,"wy" = -2,"ex" = 5,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -22,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

/obj/item/weapon/polearm/eaglebeak/blacksteel
	name = "blacksteel eagle's beak"
	desc = "A magnificent polehammer of blacksteel. Purpose-made for killing plate-armored opponents, it features a maillebreaker's point and a \
	flared macehead; excellent for piercing and shattering alloys, respectively. Wrap a length of cloth around the shaft to bear your heraldry."
	icon_state = "bs_eaglebeak"
	force = DAMAGE_SPEAR + 2
	force_wielded = DAMAGE_HALBERD_WIELD + 2
	max_integrity = INTEGRITY_HALBERD * INTEGRITY_MOD_BLACKSTEEL
	melting_material = /datum/material/blacksteel
	melt_amount = 150
	sellprice = 90

//................ Lucerne Hammer ............... //
/obj/item/weapon/polearm/eaglebeak/lucerne
	name = "lucerne"
	desc = "A polehammer of simple iron. Fracture bone and dissent with simple brute force."
	icon_state = "polehammer"
	force_wielded = DAMAGE_HALBERD_WIELD -3
	wbalance = VERY_EASY_TO_DODGE
	wdefense = AVERAGE_PARRY
	melting_material = /datum/material/iron
	melt_amount = 150
	sellprice = 40
	item_weight = 2 KILOGRAMS
	max_integrity = INTEGRITY_HALBERD * INTEGRITY_MOD_IRON

//................ Hoplite Spear ............... //
/obj/item/weapon/polearm/spear/hoplite
	name = "ancient spear"
	desc = "A humble spear with a bronze head, a rare survivor from the battles long past that nearly destroyed Psydonia."
	icon_state = "bronzespear"
	max_blade_int = 200
	melting_material = /datum/material/bronze
	sellprice = 120 // A noble collector would love to get his/her hands on one of these spears
	item_weight = 1 KILOGRAMS
	max_integrity = INTEGRITY_SPEAR * INTEGRITY_MOD_BRONZE

/obj/item/weapon/polearm/spear/hoplite/winged // Winged version has +1 weapon defence and sells for a bit more, but is identical otherwise
	name = "ancient winged spear"
	desc = "A spear with a winged bronze head, a rare survivor from the battles long past that nearly destroyed Psydonia."
	icon_state = "bronzespear_winged"
	sellprice = 150 // A noble collector would love to get his/her hands on one of these spears
	item_weight = 1 KILOGRAMS

/obj/item/weapon/polearm/spear/hoplite/abyssal
	name = "abyssal spear"
	desc = "A spear with a toothed end, inspired after the teeth of an abyssal monstrosity."
	icon = 'icons/roguetown/weapons/64/ancient.dmi'
	icon_state = "ancient_spear"
	sellprice = 40
	item_weight = 1 KILOGRAMS

/obj/item/weapon/polearm/spear/bronze
	name = "bronze spear"
	desc = "A spear forged of bronze. Expensive, but more durable than a regular iron one."
	icon_state = "bronzespear"
	max_blade_int = 200
	melting_material = /datum/material/bronze
	item_weight = 1 KILOGRAMS
	max_integrity = INTEGRITY_SPEAR * INTEGRITY_MOD_BRONZE

//scythe
/obj/item/weapon/sickle/scythe //This is supposed to be bad
	name = "scythe"
	desc = "A humble farming tool with long reach, traditionally used to cut grass or wheat."
	icon = 'icons/roguetown/weapons/64/polearms.dmi'
	icon_state = "scythe"
	force = DAMAGE_STAFF
	force_wielded = DAMAGE_SPEARPLUS + 2
	throwforce = DAMAGE_SPEAR_WIELD
	wdefense = AVERAGE_PARRY
	wlength = WLENGTH_GREAT
	possible_item_intents = list(SPEAR_CUT) //truly just a long knife
	gripped_intents = list(SPEAR_CUT)
	max_blade_int = 150
	max_integrity = INTEGRITY_STATIC_300

	SET_BASE_PIXEL(-16, -16)
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	bigboy = TRUE
	gripsprite = TRUE
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK
	resistance_flags = FLAMMABLE // Weapon made mostly of wood
	associated_skill = /datum/attribute/skill/combat/polearms
	drop_sound = 'sound/foley/dropsound/blade_drop.ogg'
	melting_material = /datum/material/iron
	sellprice = 10
	item_weight = 1.1 KILOGRAMS

/obj/item/weapon/sickle/scythe/Initialize()
	. = ..()
	AddElement(/datum/element/walking_stick)

/obj/item/weapon/polearm/spear/bonespear
	name = "bone spear"
	desc = "A spear made of bone."
	// icon_state = "bonespear"
	icon_state = "stonespear_sk"
	force = DAMAGE_SPEARPLUS
	force_wielded = DAMAGE_SPEAR_WIELD - 3
	throwforce = DAMAGE_SPEARPLUS + 2
	anvilrepair = /datum/attribute/skill/craft/crafting
	max_blade_int = 75

	inhand_x_dimension = 64
	inhand_y_dimension = 64
	bigboy = TRUE
	gripsprite = TRUE
	w_class = WEIGHT_CLASS_BULKY
	melting_material = null
	melt_amount = 0
	item_weight = 0.9 KILOGRAMS
	max_integrity = INTEGRITY_SPEAR * INTEGRITY_MOD_IMPROV

/obj/item/weapon/polearm/spear/trollbonespear
	name = "troll-horn bone spear"
	desc = "A spear made of bone, strengthened with a troll's horn."
	// icon_state = "bonespear"
	icon_state = "stonespear_sk"
	force = DAMAGE_SPEARPLUS
	force_wielded = DAMAGE_SPEAR_WIELD - 3
	throwforce = DAMAGE_SPEARPLUS + 2
	anvilrepair = /datum/attribute/skill/craft/crafting
	max_blade_int = 125

	inhand_x_dimension = 64
	inhand_y_dimension = 64
	bigboy = TRUE
	gripsprite = TRUE
	w_class = WEIGHT_CLASS_BULKY
	melting_material = null
	melt_amount = 0
	max_integrity = INTEGRITY_SPEAR * INTEGRITY_MOD_IMPROV * INTEGRITY_SPECIAL_BONUS

/obj/item/weapon/polearm/spear/naginata
	name = "naginata"
	desc = "A traditional eastern polearm, combining the reach of a spear with the cutting power of a curved blade. Due to the brittle nature of certain eastern bladesmithing, weaponsmiths have adapted its blade to be easily replaceable when broken by a peg upon the end of the shaft."
	icon = 'icons/roguetown/weapons/64/polearms.dmi'
	icon_state = "naginata"
	force_wielded = DAMAGE_SPEAR_WIELD + 3
	throwforce = DAMAGE_SPEAR - 3
	possible_item_intents = list(NAGI_CUT, POLEARM_BASH) // no stab for you little chuddy, it's a slashing weapon
	gripped_intents = list(NAGI_REND, NAGI_CUT, POLEARM_BASH)
	max_blade_int = 100 //Nippon suteeru (dogshit)
	item_weight = 2 KILOGRAMS

/obj/item/weapon/polearm/spear/naginata/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -6,"sy" = 2,"nx" = 8,"ny" = 2,"wx" = -4,"wy" = 2,"ex" = 1,"ey" = 2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 300,"wturn" = 32,"eturn" = -23,"nflip" = 0,"sflip" = 100,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.6,"sx" = 4,"sy" = -2,"nx" = -3,"ny" = -2,"wx" = -5,"wy" = -1,"ex" = 3,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -22,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)

/obj/item/weapon/polearm/woodstaff/psydonian
	name = "psydonian warstaff"
	desc = "A staff carrying the black and gold insignia of the war scholars."
	icon_state = "naledistaff"
	force = DAMAGE_SPEARPLUS
	force_wielded = DAMAGE_SPEAR_WIELD
	possible_item_intents = list(POLEARM_BASH)
	gripped_intents = list(POLEARM_BASH, MACE_WOODSMASH)
	item_weight = 1 KILOGRAMS
	max_integrity = INTEGRITY_QUARTERSTAFF * INTEGRITY_MOD_SILVER

/obj/item/weapon/polearm/woodstaff/psydonian/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.8,"sx" = -9,"sy" = 5,"nx" = 9,"ny" = 5,"wx" = -4,"wy" = 4,"ex" = 4,"ey" = 4,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 32,"eturn" = -23,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.8,"sx" = 8,"sy" = 0,"nx" = -1,"ny" = 0,"wx" = -5,"wy" = -1,"ex" = 3,"ey" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -22,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)
