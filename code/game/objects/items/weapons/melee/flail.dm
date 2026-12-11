/* FLAILS - Zero wdefense, can´t parry, best AP
==========================================================*/
/obj/item/weapon/flail
	name = "iron flail"
	desc = "A sturdy handle, affixed to a cruel spiked ball with a harrowing metal chain."
	icon_state = "iflail"
	icon = 'icons/roguetown/weapons/32/whips_flails.dmi'
	force = DAMAGE_NORMAL_FLAIL
	throwforce = DAMAGE_WEAK_FLAIL - 12
	can_parry = FALSE // You can't parry with this, it'd be awkward to tangle chains, use a shield
	wdefense = TERRIBLE_PARRY
	wlength = WLENGTH_NORMAL
	possible_item_intents = list(FLAIL_STRIKE, FLAIL_SMASH)
	max_integrity = INTEGRITY_FLAIL * INTEGRITY_MOD_IRON

	sharpness = IS_BLUNT
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_HIP
	associated_skill = /datum/attribute/skill/combat/whipsflails
	melt_amount = 100
	melting_material = /datum/material/iron
	smeltresult = null
	pickup_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	drop_sound = 'sound/foley/dropsound/chain_drop.ogg'
	equip_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	swingsound = /datum/sound_effect/bluntwooshmed
	sellprice = 20

	grid_width = 32
	grid_height = 96

	weapon_special = /datum/special_intent/flail_sweep
	item_weight = 1.5 KILOGRAMS

/obj/item/weapon/flail/Initialize(mapload)
	. = ..()
	if(icon_state == "iflail")
		icon_state = pick("iflail", "iflailalt")

/obj/item/weapon/flail/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.5,"sx" = -10,"sy" = -3,"nx" = 11,"ny" = -2,"wx" = -7,"wy" = -3,"ex" = 3,"ey" = -3,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 22,"sturn" = -23,"wturn" = -23,"eturn" = 29,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)


//................ Militia Flail ............... //
/obj/item/weapon/flail/militia
	name = "militia flail"
	desc = "A lucky hit from such a flail can squash a cheap helmet, along with the wearer's skull."
	icon_state = "militiaflail"
	item_weight = 1.5 KILOGRAMS

//................ Wooden Flail ............... // Obsolete by the thresher? No smash so its bad
/obj/item/weapon/flail/towner
	name = "wooden flail"
	desc = "During peacetime, these flails are used to thresh wheat. During wartime - to chase off marauders."
	icon_state = "peasantflail"
	force = DAMAGE_WEAK_FLAIL
	possible_item_intents = list(MACE_WDSTRIKE)
	gripped_intents = list(FLAIL_THRESH, MACE_WDSTRIKE)
	max_integrity = INTEGRITY_FLAIL * INTEGRITY_MOD_IMPROV
	smeltresult = /obj/item/fertilizer/ash
	sellprice = 10
	item_weight = 700 GRAMS


//................ Steel Flail ............... //
/obj/item/weapon/flail/sflail
	name = "steel flail"
	desc = "A knightly flail made of worked steel, with a flanged head. An effective and brutal design."
	icon_state = "flail"
	force = DAMAGE_GOOD_FLAIL
	smeltresult = null
	melting_material = /datum/material/steel
	sellprice = 35
	item_weight = 1.4 KILOGRAMS
	max_integrity = INTEGRITY_FLAIL * INTEGRITY_MOD_STEEL

/obj/item/weapon/flail/sflail/ancient
	name = "ancient flail"
	desc = "An ancient knightly flail made of worked steel, with a flanged head. An effective and brutal design."
	icon_state = "aflail"
	item_weight = 1.4 KILOGRAMS
	melting_material = /datum/material/steel

/obj/item/weapon/flail/sflail/necraflail
	name = "swift journey"
	desc = "The striking head resembles Necra's original skull, striking true with a sculpted emblem of love and sacrifice. Perhaps one of the few Psydonic-designed emblems of the Ten left."
	icon = 'icons/roguetown/weapons/32/patron.dmi'
	icon_state = "necraflail"
	item_weight = 1.4 KILOGRAMS
	examine_highlight_type = /datum/examine_highlight/divine_weapon/necra

//................ Silver Flail ............... //
/obj/item/weapon/flail/silver
	name = "silver flail"
	desc = "A shining silver flail, bane of all who lurk in the night. Crush the skull of the nitebeast."
	icon_state = "silverflail"
	force = DAMAGE_GOOD_FLAIL - 1
	max_integrity = INTEGRITY_FLAIL * INTEGRITY_MOD_SILVER
	minstr = 4
	melting_material = /datum/material/silver
	sellprice = 90
	item_weight = 1 KILOGRAMS

/obj/item/weapon/flail/silver/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/silver)

/obj/item/weapon/flail/noc
	name = "lunar flail"
	desc = "A shining truesilver flail, bane of all who lurk in the night and mounted with a crescent moon. Slice the nitebeasts apart."
	icon = 'icons/roguetown/weapons/32/patron.dmi'
	icon_state = "moonflail"
	sharpness = IS_SHARP
	max_blade_int = 160
	possible_item_intents = list(FLAIL_LNGSTRIKE, FLAIL_LNGSMASH, FLAIL_LNGCUT)
	wlength = WLENGTH_GREAT
	examine_highlight_type = /datum/examine_highlight/divine_weapon/noc
	melting_material = /datum/material/truesilver
	force = DAMAGE_GOOD_FLAIL - 1
	max_integrity = INTEGRITY_FLAIL * INTEGRITY_MOD_TRUESILVER

/obj/item/weapon/flail/noc/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/truesilver)

//................ Psydon Flail ............... //
/obj/item/weapon/flail/psydon
	name = "psydonian flail"
	desc = "A flail fashioned with the iconography of Psydon, crafted entirely out of silver."
	icon = 'icons/roguetown/weapons/32/psydonite.dmi'
	icon_state = "psyflail"
	force = DAMAGE_GOOD_FLAIL
	max_integrity = INTEGRITY_FLAIL * INTEGRITY_MOD_SILVER
	smeltresult = /obj/item/ingot/silverblessed
	sellprice = 50
	last_used = 0
	item_weight = 1.4 KILOGRAMS

/obj/item/weapon/flail/psydon/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/psyblessed, FALSE, 3, FALSE, 50, 1, TRUE)

/obj/item/weapon/flail/psydon/relic
	name = "\proper consecratia"
	desc = "The weight of His anguish, His pain, His hope and His love for humenkind - all hanging on this ornamental silver-steel head chained to this arm. A declaration of love for all that Psydon lives for, and a crushing reminder that the Ordo Benetarus will endure anything to defend it."
	icon_state = "psymorningstar"
	item_weight = 1.5 KILOGRAMS
	max_integrity = INTEGRITY_FLAIL * INTEGRITY_MOD_SILVER * INTEGRITY_SPECIAL_BONUS
	examine_highlight_type = /datum/examine_highlight/psydonite_relic

/obj/item/weapon/flail/psydon/relic/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/psyblessed, TRUE, 5, FALSE, 100, 1, TRUE)

//................ Blacksteel Flail ............... //
/obj/item/weapon/flail/blacksteel
	name = "blacksteel flail"
	desc = "An elegant flail of blacksteel. The hefty weight makes it unmatched for driving back plate-armored opponents, so long as one \
	has the stamina to swing its alloyed chains around."
	icon_state = "bs_flail"
	force = DAMAGE_GOOD_FLAIL + 2
	max_integrity = INTEGRITY_FLAIL * INTEGRITY_MOD_BLACKSTEEL
	minstr = 4
	melting_material = /datum/material/blacksteel
	sellprice = 120
	item_weight = 1 KILOGRAMS

//................ Bloodsteel Flail ............... //
/obj/item/weapon/flail/bloodsteel
	name = "bloodsteel flail"
	desc = "A heavy, carved bloodstone attached to a chain of red bloodsteel, built to crush even the strongest of armor."
	icon_state = "bs_flail"
	force = DAMAGE_GOOD_FLAIL + 3
	max_integrity = INTEGRITY_FLAIL * INTEGRITY_MOD_BLOODSTEEL
	minstr = 5
	melting_material = /datum/material/bloodsteel
	sellprice = 0
	item_weight = 1.2 KILOGRAMS

/obj/item/weapon/flail/bloodsteel/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/bloodcurse)

/obj/item/weapon/flail/bloodsteel/relic
	name = "\proper heart of Mephistopheles"
	desc = "The heart of darkness, empowered by the progenitor of Kaine."
	max_integrity = INTEGRITY_FLAIL * INTEGRITY_MOD_BLOODSTEEL * INTEGRITY_SPECIAL_BONUS
	examine_highlight_type = /datum/examine_highlight/heresy_alarming/bloodmagic/relic

/obj/item/weapon/flail/bloodsteel/relic/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/vampiric)

//................ Peasant Flail ............... // A little confusing still
/obj/item/weapon/flail/peasant
	name = "peasant flail"
	desc = "What used to be a humble thresher by design, has become a deadly flail with extended range and punch. Favored by the peasantry militia or knight errants."
	icon = 'icons/roguetown/weapons/64/flails.dmi'
	icon_state = "bigflail"
	force = DAMAGE_NORMAL_FLAIL
	force_wielded = DAMAGE_GOOD_FLAIL
	wbalance = DODGE_CHANCE_NORMAL
	wlength = WLENGTH_LONG
	possible_item_intents = list(FLAIL_LNGSTRIKE)
	gripped_intents = list(FLAIL_LNGSTRIKE, FLAIL_LNGSMASH)

	bigboy = TRUE
	gripsprite = TRUE
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK
	sellprice = 20
	item_weight = 2.5 KILOGRAMS

/obj/item/weapon/flail/peasant/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -7,"sy" = 2,"nx" = 7,"ny" = 3,"wx" = -2,"wy" = 1,"ex" = 1,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 30,"eturn" = -30,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.6,"sx" = 5,"sy" = -3,"nx" = -5,"ny" = -2,"wx" = -5,"wy" = -1,"ex" = 3,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -22,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)


/obj/item/weapon/flail/peasantwarflail //Unattainable
	name = "militia thresher"
	desc = "Just like how a sling's bullet can fell a giant, so too does this great flail follow the principle of converting 'momentum' into 'plate-rupturing force'."
	icon = 'icons/roguetown/weapons/64/flails.dmi'
	icon_state = "peasantwarflail"
	force = DAMAGE_WEAK_FLAIL - 7
	force_wielded = DAMAGE_GOOD_FLAIL + 2
	wbalance = VERY_HARD_TO_DODGE
	wlength = WLENGTH_GREAT
	possible_item_intents = list(FLAIL_STRIKE)
	gripped_intents = list(FLAIL_LNGSTRIKE, FLAIL_LNGSMASH)
	smeltresult = /obj/item/fertilizer/ash
	pixel_y = -16
	pixel_x = -16
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	bigboy = TRUE
	gripsprite = TRUE
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = null
	anvilrepair = /datum/attribute/skill/craft/carpentry
	resistance_flags = FLAMMABLE
	item_weight = 3.5 KILOGRAMS

/obj/item/weapon/flail/peasantwarflail/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -7,"sy" = 2,"nx" = 7,"ny" = 3,"wx" = -2,"wy" = 1,"ex" = 1,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 30,"eturn" = -30,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.6,"sx" = 5,"sy" = -3,"nx" = -5,"ny" = -2,"wx" = -5,"wy" = -1,"ex" = 3,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -22,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)


/obj/item/weapon/flail/peasantwarflail/matthios
	name = "\proper gilded flail"
	desc = "Weight of wealth in a deadly striking end."
	icon = 'icons/roguetown/weapons/64/patron.dmi'
	icon_state = "matthiosflail"
	force_wielded = DAMAGE_GOOD_FLAIL + 7
	possible_item_intents = list(MATTHIOS_STRIKE)
	gripped_intents = list(MATTHIOS_STRIKE, MATTHIOS_SMASH)
	max_integrity = INTEGRITY_FLAIL * INTEGRITY_MOD_STEEL
	slot_flags = ITEM_SLOT_BACK
	anvilrepair = /datum/attribute/skill/craft/weapon_repair
	melting_material = /datum/material/steel
	melt_amount = 150
	sellprice = 250
	item_weight = 4 KILOGRAMS
	examine_highlight_type = /datum/examine_highlight/heresy_alarming/matthios
