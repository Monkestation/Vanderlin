/* BLUNT - low-ish damage, limited defense, good AP
==========================================================*/
//................ Mace ............... //
/obj/item/weapon/mace
	name = "iron mace"
	desc = "A heavy iron mace, preferred by those with a grudge against knightly whoresons."
	icon_state = "mace"
	icon = 'icons/roguetown/weapons/32/clubs.dmi'
	force = DAMAGE_MACE
	force_wielded = DAMAGE_MACE_WIELD
	wdefense = AVERAGE_PARRY
	wbalance = EASY_TO_DODGE
	wlength = WLENGTH_NORMAL
	possible_item_intents = list(MACE_STRIKE, DAZE_BASH)
	gripped_intents = list(MACE_STRIKE, MACE_SMASH, DAZE_BASH)
	max_integrity = INTEGRITY_MACE * INTEGRITY_MOD_IRON

	item_state = "mace_greyscale"
	lefthand_file = 'icons/mob/inhands/weapons/melee_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/melee_righthand.dmi'
	equip_sound = "rustle"
	sharpness = IS_BLUNT
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_HIP
	associated_skill = /datum/attribute/skill/combat/axesmaces
	melting_material = /datum/material/iron
	melt_amount = 100
	parrysound = list('sound/combat/parry/parrygen.ogg')
	swingsound = BLUNTWOOSH_MED
	sellprice = 20

	grid_height = 64
	grid_width = 32
	item_weight = 1.5 KILOGRAMS

/obj/item/weapon/mace/getonmobprop(tag)
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.5,"sx" = -12,"sy" = -10,"nx" = 12,"ny" = -10,"wx" = -8,"wy" = -7,"ex" = 3,"ey" = -9,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 90,"sturn" = -90,"wturn" = -90,"eturn" = 90,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.5,"sx" = -12,"sy" = 3,"nx" = 12,"ny" = 2,"wx" = -8,"wy" = 2,"ex" = 4,"ey" = 2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -6,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0)
	return ..()

/obj/item/weapon/mace/rungu
	name = "iron rungu"
	desc = "An iron from the fallen east. Possesses a smoothed-out head."
	icon_state = "rungu_iron"
	icon = 'icons/roguetown/weapons/32/lakkari.dmi'
	item_weight = 1.5 KILOGRAMS

/obj/item/weapon/mace/rungu/getonmobprop(tag)
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.5,"sx" = -12,"sy" = -10,"nx" = 12,"ny" = -10,"wx" = -8,"wy" = -7,"ex" = 3,"ey" = -9,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 90,"sturn" = -90,"wturn" = -90,"eturn" = 90,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.5,"sx" = -12,"sy" = 3,"nx" = 12,"ny" = 2,"wx" = -8,"wy" = 2,"ex" = 4,"ey" = 2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -6,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0)
	return ..()

/obj/item/weapon/mace/shishpar
	name = "iron shishpar"
	desc = "A heavy foreign mace with a sword-like handle. Its weight makes it a little hard to wield, but it's capable of delivering devastating blows."
	icon_state = "shishpar_iron"
	force = DAMAGE_MACE + 1
	force_wielded = DAMAGE_MACE_WIELD + 2
	melt_amount = 150
	sellprice = 35
	item_weight = 1.8 KILOGRAMS

//................  Canes, my beloved. ............... //

/obj/item/weapon/mace/cane
	name = "wooden cane"
	desc = "A simple wooden cane, whittled from wood. Good for supporting your weight."
	icon = 'icons/roguetown/weapons/32/canes.dmi'
	icon_state = "simple_cane"
	force = DAMAGE_MACE - 4
	force_wielded = DAMAGE_MACE - 2
	wdefense = MEDIOCRE_PARRY
	sellprice = 5
	item_weight = 400 GRAMS
	smeltresult = /obj/item/fertilizer/ash
	melting_material = null
	melt_amount = 0
	max_integrity = INTEGRITY_STATIC_200

/obj/item/weapon/mace/cane/noble
	name = "fancy cane"
	desc = "A polished, dark wooden cane, decorated with gold and silver. Often carried by nobility, even those without a limp, simply to flaunt their wealth to the peasantry."
	icon_state = "noble_cane"
	force = DAMAGE_MACE - 3
	force_wielded = DAMAGE_MACE - 1
	sellprice = 200
	item_weight = 500 GRAMS

/obj/item/weapon/mace/cane/courtphysician
	name = "physician's cane"
	desc = "A prized cane. Embellished with a golden serpent, representing the Kingsfield university. The pointy end is quite sharp."
	icon_state = "physician_cane"
	force = DAMAGE_MACE - 3
	force_wielded = DAMAGE_MACE - 1
	possible_item_intents = list(MACE_STRIKE, SWORD_THRUST)
	sellprice = 30
	item_weight = 450 GRAMS

/obj/item/weapon/mace/cane/merchant
	name = "merchant's cane"
	desc = "An expensive cane, decorated with gold and inlaid with a gem. A symbol of great wealth for the owner."
	icon_state = "merchant_cane"
	sellprice = 300
	item_weight = 500 GRAMS

/obj/item/weapon/mace/cane/natural
	name = "natural wooden cane"
	desc = "A primitive cane, crudely carved from a thick tree branch. It still has a leaf on it."
	icon_state = "natural_cane"
	force = DAMAGE_MACE - 5
	force_wielded = DAMAGE_MACE - 3
	sellprice = 3
	item_weight = 350 GRAMS

/obj/item/weapon/mace/cane/bronze
	name = "bronze cane"
	desc = "A walking stick made from bronze and copper. The light on the top is entirely contained within, serving no functional purpose."
	icon_state = "artificer_cane"
	force = DAMAGE_MACE - 3
	force_wielded = DAMAGE_MACE - 1
	sellprice = 35
	item_weight = 600 GRAMS
	melting_material = /datum/material/bronze
	smeltresult = null
	melt_amount = 30

/obj/item/weapon/mace/cane/necran
	name = "necran rod"
	desc = "Carved from dark stone, engraved with gold. Often carried by elderly Necrans."
	icon_state = "necran_cane"
	force = DAMAGE_MACE - 3
	force_wielded = DAMAGE_MACE - 1
	sellprice = 40
	item_weight = 550 GRAMS

/obj/item/weapon/mace/cane/Initialize()
	. = ..()
	AddElement(/datum/element/walking_stick)

/obj/item/weapon/mace/cane/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list(
					"shrink" = 0.5,
					"sx" = -6,
					"sy" = -6,
					"nx" = 6,
					"ny" = -5,
					"wx" = -1,
					"wy" = -5,
					"ex" = -1,
					"ey" = -5,
					"nturn" = -45,
					"sturn" = -45,
					"wturn" = -45,
					"eturn" = -45,
					"nflip" = 0,
					"sflip" = 0,
					"wflip" = 0,
					"eflip" = 0,
					"northabove" = FALSE,
					"southabove" = TRUE,
					"eastabove" = TRUE,
					"westabove" = FALSE
				)
			if("wielded")
				return list(
					"shrink" = 0.5,
					"sx" = 0,
					"sy" = 0,
					"nx" = 0,
					"ny" = 0,
					"wx" = -3,
					"wy" = 0,
					"ex" = 3,
					"ey" = 0,
					"nturn" = -90,
					"sturn" = 0,
					"wturn" = -90,
					"eturn" = 0,
					"nflip" = 0,
					"sflip" = 0,
					"wflip" = 0,
					"eflip" = 0,
					"northabove" = FALSE,
					"southabove" = TRUE,
					"eastabove" = TRUE,
					"westabove" = TRUE
				)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)


//................ Bell ringer ............... //
/obj/item/weapon/mace/church
	name = "bell ringer"
	desc = "Faith is sometimes best administered with steel and blood."
	icon_state = "churchmace"
	force = DAMAGE_MACE + 3
	force_wielded = DAMAGE_MACE_WIELD + 3
	wdefense = GOOD_PARRY
	melting_material = /datum/material/steel
	sellprice = 100
	item_weight = 1.8 KILOGRAMS
	max_integrity = INTEGRITY_MACE * INTEGRITY_MOD_STEEL

//................ Steel mace ............... //	Better wbalance and wdefense
/obj/item/weapon/mace/steel
	name = "steel mace"
	desc = "A well-crafted mace with a steel head. Easier to control and hits just as hard."
	icon_state = "smace"
	force = DAMAGE_MACE + 2
	force_wielded = DAMAGE_MACE_WIELD
	wdefense = GOOD_PARRY
	wbalance = DODGE_CHANCE_NORMAL
	max_integrity = INTEGRITY_MACE * INTEGRITY_MOD_STEEL
	melting_material = /datum/material/steel
	melt_amount = 150
	sellprice = 60
	item_weight = 1.6 KILOGRAMS

/obj/item/weapon/mace/steel/flanged
	name = "steel flanged mace"
	icon_state = "flangedmace"

/obj/item/weapon/mace/steel/rungu
	name = "steel rungu"
	desc = "A steel mace from the fallen east. Possesses a smoothed-out head."
	icon_state = "rungu_steel"
	icon = 'icons/roguetown/weapons/32/lakkari.dmi'
	wdefense = AVERAGE_PARRY //Due to costing less bars
	max_integrity = INTEGRITY_MACE * INTEGRITY_MOD_STEEL * INTEGRITY_SPECIAL_MALUS
	melt_amount = 100
	sellprice = 30
	item_weight = 1.4 KILOGRAMS

/obj/item/weapon/mace/steel/shishpar //More damage, but less versatile with bonuses
	name = "steel shishpar"
	desc = "A heavy foreign mace with a sword-like handle. Its weight makes it a little hard to wield, but it's capable of delivering devastating blows."
	icon_state = "shishpar_steel"
	force_wielded = DAMAGE_MACE_WIELD + 3
	wdefense = AVERAGE_PARRY
	wbalance = EASY_TO_DODGE
	sellprice = 75
	item_weight = 1.9 KILOGRAMS

/obj/item/weapon/mace/steel/barmace
	name = "steel bar mace"
	desc = "A long, flanged mace of solid steel, perfect for crushing goblins into pulp."
	icon_state = "barmace"
	force = DAMAGE_MACE + 3
	force_wielded = DAMAGE_MACE_WIELD + 3
	max_integrity = INTEGRITY_BARMACE * INTEGRITY_MOD_STEEL

//................ Spiked club ............... //
/obj/item/weapon/mace/spiked
	name = "spiked mace"
	icon_state = "spikedmace"
	force = DAMAGE_MACE + 1
	force_wielded = DAMAGE_MACE_WIELD + 1
	melt_amount = 150
	item_weight = 1.7 KILOGRAMS

//................ Morningstar ............... //
/obj/item/weapon/mace/steel/morningstar
	name = "morningstar"
	icon_state = "spiked_club_old"
	force = DAMAGE_MACE + 2
	force_wielded = DAMAGE_MACE_WIELD + 3
	item_weight = 1.8 KILOGRAMS


//................ Blacksteel mace ............... //
/obj/item/weapon/mace/blacksteel
	name = "blacksteel mace"
	desc = "A well-crafted mace with a blacksteel head. Easier to control and hits just as hard."
	icon_state = "bs_mace"
	force = DAMAGE_MACE + 4
	force_wielded = DAMAGE_MACE_WIELD + 2
	max_integrity = INTEGRITY_MACE * INTEGRITY_MOD_BLACKSTEEL
	melting_material = /datum/material/blacksteel
	melt_amount = 150
	sellprice = 120
	item_weight = 1.3 KILOGRAMS

/obj/item/weapon/mace/blacksteel/barmace
	name = "blacksteel bar mace"
	desc = "A long flanged mace of almost pure blacksteel, a beautiful symbol of death and power."
	icon_state = "bs_barmace"
	force = DAMAGE_MACE + 6
	force_wielded = DAMAGE_MACE_WIELD + 4
	max_integrity = INTEGRITY_BARMACE * INTEGRITY_MOD_BLACKSTEEL

//................ Bloodsteel mace ............... //
/obj/item/weapon/mace/bloodsteel
	name = "bloodsteel mace"
	desc = "A well-crafted mace with a bloodsteel head. Easier to control and hits just as hard."
	icon_state = "corruptmace"
	force = DAMAGE_MACE + 4
	force_wielded = DAMAGE_MACE_WIELD + 2
	max_integrity = INTEGRITY_MACE * INTEGRITY_MOD_BLOODSTEEL
	melting_material = /datum/material/bloodsteel
	melt_amount = 150
	sellprice = 120
	item_weight = 1.3 KILOGRAMS

/obj/item/weapon/mace/bloodsteel/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/bloodcurse)

/obj/item/weapon/mace/bloodsteel/barmace
	name = "bloodsteel bar mace"
	desc = "A long flanged mace of bloodsteel, a symbol of corruption and chaos."
	icon_state = "corruptbarmace"
	force = DAMAGE_MACE + 6
	force_wielded = DAMAGE_MACE_WIELD + 4
	max_integrity = INTEGRITY_BARMACE * INTEGRITY_MOD_BLOODSTEEL

//................ Iron Bludgeon ............... // Less damage, more accurate, similar to a cudgel
/obj/item/weapon/mace/bludgeon
	name = "iron bludgeon"
	desc = "An iron-headed club, useful for beating the dregs back into their gutters."
	icon_state = "ibludgeon"
	force = DAMAGE_CLUB + 3
	force_wielded = DAMAGE_CLUB_WIELD + 2
	wbalance = VERY_HARD_TO_DODGE
	wlength = WLENGTH_SHORT
	item_weight = 1.2 KILOGRAMS

/obj/item/weapon/mace/bludgeon/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -11,"sy" = -8,"nx" = 10,"ny" = -6,"wx" = -1,"wy" = -8,"ex" = 3,"ey" = -8,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 91,"sturn" = -90,"wturn" = -90,"eturn" = 90,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.6,"sx" = -11,"sy" = 2,"nx" = 12,"ny" = 2,"wx" = -8,"wy" = 2,"ex" = 4,"ey" = 2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.4,"sx" = -5,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = -15,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 1,"eflip" = 0)


//................ Copper bludgeon ............... //
/obj/item/weapon/mace/bludgeon/copper
	name = "copper bludgeon"
	desc = "An extremely crude weapon for cruder bastards."
	icon_state = "cbludgeon"
	force = DAMAGE_CLUB + 1
	force_wielded = DAMAGE_CLUB_WIELD + 1
	wdefense = MEDIOCRE_PARRY
	max_integrity = INTEGRITY_MACE * INTEGRITY_MOD_COPPER
	melting_material = /datum/material/copper
	sellprice = 10
	item_weight = 900 GRAMS


//................ Club ............... //
/obj/item/weapon/mace/woodclub
	name = "club"
	desc = "A weapon older than recorded time itself."
	icon_state = "club1"
	force = DAMAGE_CLUB
	force_wielded = DAMAGE_CLUB_WIELD
	wdefense = MEDIOCRE_PARRY
	possible_item_intents = list(MACE_WDSTRIKE)
	gripped_intents = list(MACE_WDSTRIKE, MACE_WOODSMASH)
	max_integrity = INTEGRITY_MACE * INTEGRITY_MOD_IMPROV

	resistance_flags = FLAMMABLE // Weapon made mostly of wood
	smeltresult = /obj/item/fertilizer/ash
	melting_material = null
	melt_amount = 0
	sellprice = 5
	item_weight = 700 GRAMS

/obj/item/weapon/mace/woodclub/Initialize(mapload)
	. = ..()
	if(icon_state == "club1")
		icon_state = "club[rand(1,2)]"


//................ Cudgel ............... //
/obj/item/weapon/mace/cudgel
	name = "cudgel"
	icon_state = "cudgel"
	desc = "A stubby little club favored for thwacking thieves and smart-mouthed peasant folk."
	force = DAMAGE_CLUB
	force_wielded = DAMAGE_CLUB_WIELD
	wdefense = MEDIOCRE_PARRY
	wbalance = HARD_TO_DODGE
	wlength = WLENGTH_SHORT
	max_integrity = INTEGRITY_MACE * INTEGRITY_MOD_IMPROV * INTEGRITY_SPECIAL_BONUS

	resistance_flags = FLAMMABLE // Weapon made mostly of wood
	smeltresult = /obj/item/fertilizer/ash
	melting_material = null
	melt_amount = 0
	w_class = WEIGHT_CLASS_NORMAL
	sellprice = 15
	item_weight = 500 GRAMS

/obj/item/weapon/mace/cudgel/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.5,"sx" = -8,"sy" = -7,"nx" = 10,"ny" = -7,"wx" = -1,"wy" = -8,"ex" = 1,"ey" = -7,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 91,"sturn" = -90,"wturn" = -90,"eturn" = 90,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.4,"sx" = -3,"sy" = -4,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = 70,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 1,"wflip" = 0,"eflip" = 0)

/obj/item/weapon/mace/cudgel/psy
	name = "psydonian handmace"
	desc = "A shorthanded mace, a convenient sleeping aid, or a means to root out heresy. It's all in the wrist."
	icon = 'icons/roguetown/weapons/32/psydonite.dmi'
	icon_state = "psyflangedmace"
	wdefense = AVERAGE_PARRY
	max_integrity = INTEGRITY_MACE * INTEGRITY_MOD_SILVER
	resistance_flags = FIRE_PROOF
	smeltresult = /obj/item/ingot/silverblessed
	melting_material = /datum/material/silver
	item_weight = 600 GRAMS

/obj/item/weapon/mace/cudgel/psy/Initialize(mapload)
	. = ..()
	// +3 force, +100 blade int, +50 int, +1 def, make silver
	AddComponent(/datum/component/psyblessed, FALSE, 3, 100, 50, 1, TRUE)

/obj/item/weapon/mace/cudgel/shellrungu
	name = "shell rungu"
	desc = "A ceremonial rungu carved out of a clam shell. Not intended for combat. It's used in various Sea and Coastal Elven rituals and ceremonies."
	icon = 'icons/roguetown/gems/gem_shell.dmi'
	icon_state = "rungu_shell"
	max_integrity = INTEGRITY_MACE * INTEGRITY_MOD_IMPROV
	sellprice = 35
	item_weight = 300 GRAMS
	smeltresult = null
	melting_material = null
	melt_amount = 0

//................ Alt cudgel ............... //
/obj/item/weapon/mace/cudgel/carpenter
	name = "peasant cudgel"
	icon_state = "carpentercudgel"
	desc = "A stubby club reinforced with iron bits, popular among village watchmen and peasant militias. Despite being reinforced and hard-hitting, it still cannot compare to a proper mace."
	item_weight = 600 GRAMS
	smeltresult = /obj/item/fertilizer/ash
	melting_material = null
	melt_amount = 0

//................ Wooden sword ............... //
/obj/item/weapon/mace/woodclub/train_sword
	name = "wooden sword"
	desc = "Crude wood assembled into the shape of a sword, a terrible weapon to be on the receiving end of during a training spat."
	icon = 'icons/roguetown/weapons/32/swords.dmi'
	icon_state = "wsword"
	force = DAMAGE_CLUB - 10
	force_wielded = DAMAGE_CLUB - 7
	wdefense = ULTMATE_PARRY
	wbalance = DODGE_CHANCE_NORMAL
	associated_skill = /datum/attribute/skill/combat/swords
	metalizer_result = /obj/item/weapon/sword/iron
	item_weight = 400 GRAMS
	smeltresult = /obj/item/fertilizer/ash
	melting_material = null
	melt_amount = 0

/obj/item/weapon/mace/woodclub/train_sword/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -10,"sy" = -8,"nx" = 13,"ny" = -8,"wx" = -8,"wy" = -7,"ex" = 7,"ey" = -8,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 90,"sturn" = -90,"wturn" = -80,"eturn" = 81,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.6,"sx" = 3,"sy" = 4,"nx" = -1,"ny" = 4,"wx" = -8,"wy" = 3,"ex" = 7,"ey" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 15,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.5,"sx" = -4,"sy" = -6,"nx" = 5,"ny" = -6,"wx" = 0,"wy" = -6,"ex" = -1,"ey" = -6,"nturn" = 100,"sturn" = 156,"wturn" = 90,"eturn" = 180,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)


//................ Goedendag ............... //
/obj/item/weapon/mace/goden
	name = "warclub"
	desc = "A two-handed club, decorated with a spiked cap crown. A perfect way to say Good Morning to any would-be noble-knight."
	icon = 'icons/roguetown/weapons/64/maces.dmi'
	icon_state = "goedendag"
	force = DAMAGE_CLUB
	force_wielded = DAMAGE_HEAVYCLUB_WIELD
	wdefense = GOOD_PARRY
	wbalance = EASY_TO_DODGE
	wlength = WLENGTH_LONG
	possible_item_intents = list(MACE_HVYSTRIKE)
	gripped_intents = list(MACE_HVYSMASH, MACE_THRUST)
	sharpness = IS_SHARP
	max_blade_int = 300
	max_integrity = INTEGRITY_MACE * INTEGRITY_MOD_IRON

	SET_BASE_PIXEL(-16, -16)
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	bigboy = TRUE
	gripsprite = TRUE
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK
	resistance_flags = FLAMMABLE // Weapon made mostly of wood
	parrysound = "parrywood"
	sellprice = 35

	weapon_special = /datum/special_intent/ground_smash
	item_weight = 3 KILOGRAMS

/obj/item/weapon/mace/goden/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -7,"sy" = 2,"nx" = 7,"ny" = 3,"wx" = -2,"wy" = 1,"ex" = 1,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 30,"eturn" = -30,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.6,"sx" = 5,"sy" = -3,"nx" = -5,"ny" = -2,"wx" = -5,"wy" = -1,"ex" = 3,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -22,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

/obj/item/weapon/mace/goden/deepduke //Boss loot
	name = "deep duke's staff"
	desc = "A staff made of seaglass and sturdy but unusual metal, holding no power after its misled owner's death. More useful as a bashing tool than a magic focus."
	icon = 'icons/roguetown/mob/monster/pufferboss.dmi'
	icon_state = "pufferprod"
	force = DAMAGE_MACE - 5
	force_wielded = DAMAGE_HEAVYCLUB_WIELD + 5
	gripped_intents = list(MACE_HVYSMASH, MACE_HVYSTRIKE)
	max_integrity = INTEGRITY_MACE * INTEGRITY_MOD_KETRYL * INTEGRITY_SPECIAL_BONUS
	item_weight = 2.5 KILOGRAMS

//................ Grand mace ............... //
/obj/item/weapon/mace/goden/steel
	name = "grand mace"
	desc = "A cast polearm, rumored to be the weapon-design used by Psydon himself."
	icon_state = "polemace"
	gripped_intents = list(MACE_HVYSMASH) // It's a 2h flanged mace, not a goedendag.
	wbalance = DODGE_CHANCE_NORMAL
	sharpness = IS_BLUNT
	max_integrity = INTEGRITY_BARMACE * INTEGRITY_MOD_STEEL

	resistance_flags = FIRE_PROOF
	melting_material = /datum/material/steel
	melt_amount = 100
	sellprice = 60
	item_weight = 3.5 KILOGRAMS

/obj/item/weapon/mace/goden/steel/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.7,"sx" = -8,"sy" = 6,"nx" = 8,"ny" = 6,"wx" = -5,"wy" = 6,"ex" = 0,"ey" = 6,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 32,"eturn" = -32,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.7,"sx" = 5,"sy" = -2,"nx" = -5,"ny" = -2,"wx" = -5,"wy" = -2,"ex" = 5,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -24,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0)

/obj/item/weapon/mace/goden/steel/truesilver
	name = "truesilver grand mace"
	desc = "A long pole of blued steel with a truesilver head. Built to crush nite creachers."
	icon_state = "lunar_gmace"
	melting_material = /datum/material/truesilver
	max_integrity = INTEGRITY_BARMACE * INTEGRITY_MOD_TRUESILVER

/obj/item/weapon/mace/goden/steel/truesilver/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/truesilver)

//................ Psydonian Grand Mace ............... //
/obj/item/weapon/mace/goden/psydon
	name = "psydonian grand mace"
	desc = "A mighty mace which seems to be a large psycross with a handle, though no less effective at crushing the spirit and bones of the inhumen."
	icon = 'icons/roguetown/weapons/64/psydonite.dmi'
	icon_state = "psymace"
	wbalance = DODGE_CHANCE_NORMAL
	max_integrity = INTEGRITY_BARMACE * INTEGRITY_MOD_SILVER

	resistance_flags = FIRE_PROOF
	smeltresult = /obj/item/ingot/silverblessed
	melting_material = /datum/material/silver
	melt_amount = 150
	sellprice = 100
	item_weight = 3.8 KILOGRAMS

/obj/item/weapon/mace/goden/psydon/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/silver)

/obj/item/weapon/mace/goden/psydon/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.7,"sx" = -8,"sy" = 6,"nx" = 8,"ny" = 6,"wx" = -5,"wy" = 6,"ex" = 0,"ey" = 6,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 32,"eturn" = -32,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.7,"sx" = 5,"sy" = -2,"nx" = -5,"ny" = -2,"wx" = -5,"wy" = -2,"ex" = 5,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -24,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0)


//................ Shillelagh ............... //
/obj/item/weapon/mace/goden/shillelagh		// The Briar signature weapon. Sturdy oak war club.
	name = "shillelagh"
	desc = "A nice old oak branch, carved into a deadly weapon."
	icon = 'icons/roguetown/weapons/32/clubs.dmi'
	icon_state = "shillelagh"
	gripped_intents = list(MACE_WOODSMASH)
	max_integrity = INTEGRITY_STATIC_200

	SET_BASE_PIXEL(0, 0)
	bigboy = FALSE
	gripsprite = TRUE
	slot_flags = ITEM_SLOT_BACK
	sellprice = 5
	item_weight = 1.5 KILOGRAMS

/obj/item/weapon/mace/goden/shillelagh/Initialize()
	. = ..()
	AddElement(/datum/element/walking_stick)

/obj/item/weapon/mace/goden/shillelagh/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.7,"sx" = -10,"sy" = 0,"nx" = 11,"ny" = 0,"wx" = -5,"wy" = -1,"ex" = 6,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -15,"sturn" = 12,"wturn" = 0,"eturn" = 354,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.7,"sx" = 6,"sy" = -6,"nx" = -5,"ny" = -6,"wx" = 2,"wy" = -6,"ex" = 6,"ey" = -4,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 1,"nturn" = 0,"sturn" = 0,"wturn" = 20,"eturn" = -20,"nflip" = 8,"sflip" = 0,"wflip" = 0,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.7,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 2,"wy" = -5,"ex" = 8,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)


//................ Dwarf Warhammer ............... // - Unique Langobardo weapon
/obj/item/weapon/mace/goden/steel/warhammer
	name = "dwarven warhammer"
	desc = "A great dwarven warhammer made of stern steel, engraved with oaths of battle and time."
	icon_state = "warhammer"
	wlength = WLENGTH_GREAT
	swingsound = BLUNTWOOSH_HUGE
	item_weight = 4 KILOGRAMS
	max_integrity = INTEGRITY_WARHAMMER * INTEGRITY_MOD_KETRYL
	sharpness = IS_SHARP
	max_blade_int = 300
/obj/item/weapon/mace/goden/steel/warhammer/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -7,"sy" = 2,"nx" = 7,"ny" = 3,"wx" = -2,"wy" = 1,"ex" = 1,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 30,"eturn" = -30,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.6,"sx" = 5,"sy" = -3,"nx" = -5,"ny" = -2,"wx" = -5,"wy" = -1,"ex" = 3,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -22,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)


//................ Copper goden ............... //
/obj/item/weapon/mace/goden/copper
	name = "copper warclub"
	desc = "A two-handed club, decorated with a crown of spikes. A barbaric design, good enough to be used as a weapon."
	icon_state = "cwarclub"
	force = DAMAGE_CLUB - 5
	force_wielded = DAMAGE_CLUB_WIELD
	slowdown = 1
	max_integrity = INTEGRITY_MACE * INTEGRITY_MOD_COPPER

	resistance_flags = FLAMMABLE // Weapon made mostly of wood
	melting_material = /datum/material/copper
	parrysound = "parrywood"
	sellprice = 35
	item_weight = 2.5 KILOGRAMS

//................ Warhammers ............... //
/obj/item/weapon/mace/warhammer
	name = "iron warhammer"
	desc = "Made to punch through armor and skull alike."
	icon_state = "iwarhammer"
	force = DAMAGE_MACE + 2
	possible_item_intents = list(MACE_STRIKE, MACE_SMASH, WARHM_IMPALE, WARHM_THRUST)
	gripped_intents = null
	force_wielded = null
	item_weight = 2 KILOGRAMS
	max_integrity = INTEGRITY_WARHAMMER * INTEGRITY_MOD_IRON
	sharpness = IS_SHARP
	max_blade_int = 300
/obj/item/weapon/mace/warhammer/getonmobprop(tag)
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.5,"sx" = -9,"sy" = -8,"nx" = 9,"ny" = -7,"wx" = -7,"wy" = -8,"ex" = 3,"ey" = -8,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 90,"sturn" = -90,"wturn" = -90,"eturn" = 90,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.55,"sx" = 3,"sy" = -3,"nx" = -3,"ny" = -3,"wx" = 0,"wy" = -4,"ex" = 3,"ey" = -3,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 1,"nturn" = -44,"sturn" = 45,"wturn" = 60,"eturn" = 33,"nflip" = 8,"sflip" = 0,"wflip" = 0,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.4,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)
	return ..()

/obj/item/weapon/mace/warhammer/steel
	name = "steel warhammer"
	desc = "A fine steel warhammer. Makes a satisfying sound when paired with a knight's helm."
	icon_state = "swarhammer"
	force = DAMAGE_MACE_WIELD - 1
	wdefense = GOOD_PARRY
	possible_item_intents = list(MACE_STRIKE, MACE_SMASH, WARHM_IMPALE, WARHM_THRUST)
	melting_material = /datum/material/steel
	melt_amount = 150
	item_weight = 2.2 KILOGRAMS
	max_integrity = INTEGRITY_WARHAMMER * INTEGRITY_MOD_STEEL
	sharpness = IS_SHARP
	max_blade_int = 300

/obj/item/weapon/mace/warhammer/silver
	name = "silver warhammer"
	desc = "A silver warhammer, made to fight nite-creachers. It makes a satisfying sound when paired with a skeleton's skull."
	icon_state = "silverhammer"
	force = DAMAGE_MACE_WIELD - 1
	wdefense = GOOD_PARRY
	possible_item_intents = list(MACE_STRIKE, MACE_SMASH, WARHM_IMPALE, WARHM_THRUST)
	max_integrity = INTEGRITY_WARHAMMER * INTEGRITY_MOD_SILVER
	sharpness = IS_SHARP
	max_blade_int = 300
	melting_material = /datum/material/silver
	melt_amount = 150
	sellprice = 90
	item_weight = 2.1 KILOGRAMS

/obj/item/weapon/mace/warhammer/silver/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/silver)

/obj/item/weapon/mace/warhammer/truesilver
	name = "truesilver warhammer"
	desc = "A warhammer forged from truesilver, made to fight nite-creachers in the Moon Prince's name. Living or dead, none that walk the nite to prey on the innocent can withstand it."
	icon_state = "lunar_hammer"
	sellprice = 120
	melting_material = /datum/material/truesilver
	max_integrity = INTEGRITY_WARHAMMER * INTEGRITY_MOD_TRUESILVER
	sharpness = IS_SHARP
	max_blade_int = 300

/obj/item/weapon/mace/warhammer/truesilver/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/truesilver)

/obj/item/weapon/mace/warhammer/blacksteel
	name = "blacksteel warhammer"
	desc = "A magnificent warhammer of blacksteel. Ornamental, resplendant, and - above all else - lethal; the ideal sidearm for a knight."
	icon_state = "bs_hammer"
	force = DAMAGE_MACE_WIELD + 6
	max_integrity = INTEGRITY_WARHAMMER * INTEGRITY_MOD_BLACKSTEEL
	sharpness = IS_SHARP
	max_blade_int = 300
	melting_material = /datum/material/blacksteel
	melt_amount = 200
	item_weight = 1.9 KILOGRAMS

/obj/item/weapon/mace/warhammer/bloodsteel
	name = "bloodsteel warhammer"
	desc = "A magnificent warhammer of bloodsteel. Let none forget whom you serve."
	icon_state = "corruptwarhammer"
	force = DAMAGE_MACE_WIELD + 6
	max_integrity = INTEGRITY_WARHAMMER * INTEGRITY_MOD_BLOODSTEEL
	sharpness = IS_SHARP
	max_blade_int = 300
	melting_material = /datum/material/bloodsteel
	melt_amount = 200
	item_weight = 1.9 KILOGRAMS
	sellprice = 0

/obj/item/weapon/mace/warhammer/bloodsteel/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/bloodcurse)

//................ Elven Club  ............... //

/obj/item/weapon/mace/elvenclub
	name = "elven war club"
	desc = "A one-handed war club with a sharp end."
	icon_state = "elvenclub"
	force = DAMAGE_MACE - 1
	force_wielded = DAMAGE_MACE_WIELD - 1
	possible_item_intents = list(MACE_STRIKE, AXE_CUT)
	gripped_intents = list(MACE_STRIKE, AXE_CUT, AXE_CHOP) //can't smash with this weapon.
	max_blade_int = 150
	sharpness = IS_SHARP
	item_weight = 1.3 KILOGRAMS
	max_integrity = INTEGRITY_BARMACE * INTEGRITY_MOD_IRON

/obj/item/weapon/mace/elvenclub/steel
	name = "steel elven war club"
	desc = "A sleek, one-handed war club, reforged from captured Grenzel steel. Its elegant bead designs channel elven grace - it is capable of delivering swift, painful blows."
	icon_state = "elvenclubsteel"
	force = DAMAGE_MACE
	force_wielded = DAMAGE_MACE_WIELD
	wdefense = GOOD_PARRY
	wbalance = DODGE_CHANCE_NORMAL
	max_blade_int = 250
	melting_material = /datum/material/steel
	melt_amount = 150
	sellprice = 60
	item_weight = 1.5 KILOGRAMS
	max_integrity = INTEGRITY_BARMACE * INTEGRITY_MOD_STEEL

/obj/item/weapon/mace/elvenclub/bronze
	name = "bronze elven war club"
	desc = "A bronze one-handed war club with a sharp end. It has been long favoured by the Elves of Heartfelt, despite its foreign origins."
	icon_state = "elvenclub_bronze"
	melting_material = /datum/material/bronze
	melt_amount = 100
	item_weight = 1.4 KILOGRAMS
	max_integrity = INTEGRITY_BARMACE * INTEGRITY_MOD_BRONZE

/obj/item/weapon/mace/elvenclub/silver
	name = "regal elven war club"
	desc = "A fashionable silver war club of elvish design, beautifully decorated with golden filigree."
	icon_state = "regalelvenclub"
	force = DAMAGE_MACE
	force_wielded = DAMAGE_MACE_WIELD
	wdefense = GOOD_PARRY
	wbalance = DODGE_CHANCE_NORMAL
	max_blade_int = 200
	item_weight = 1.4 KILOGRAMS
	melting_material = /datum/material/silver
	melt_amount = 150
	sellprice = 150
	max_integrity = INTEGRITY_BARMACE * INTEGRITY_MOD_SILVER

/obj/item/weapon/mace/elvenclub/silver/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/silver)

//................ Silver ............... //
/obj/item/weapon/mace/silver
	name = "silver mace"
	desc = "A flanged silver mace, used to ward away creachers of the nite."
	icon_state = "silvermace"
	force = DAMAGE_MACE + 1
	force_wielded = DAMAGE_MACE_WIELD
	wdefense = GOOD_PARRY
	wbalance = DODGE_CHANCE_NORMAL
	max_integrity = INTEGRITY_MACE * INTEGRITY_MOD_SILVER
	melting_material = /datum/material/silver
	melt_amount = 150
	sellprice = 80
	item_weight = 1.4 KILOGRAMS

/obj/item/weapon/mace/silver/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/silver)

/obj/item/weapon/mace/silver/barmace
	name = "silver bar mace"
	desc = "A long flanged mace of pure silver, a flashing symbol of purity and the bane of countless nite-creachers."
	icon_state = "silverbarmace"
	force = DAMAGE_MACE + 2
	force_wielded = DAMAGE_MACE_WIELD + 2
	max_integrity = INTEGRITY_BARMACE * INTEGRITY_MOD_SILVER

/obj/item/weapon/mace/truesilver_barmace
	name = "truesilver bar mace"
	desc = "A long flanged mace of pure truesilver, a flashing symbol of the Moon Prince's will."
	icon_state = "lunar_barmace"
	melting_material = /datum/material/truesilver
	force = DAMAGE_MACE + 2
	force_wielded = DAMAGE_MACE_WIELD + 2
	wdefense = GOOD_PARRY
	wbalance = DODGE_CHANCE_NORMAL
	max_integrity = INTEGRITY_BARMACE * INTEGRITY_MOD_TRUESILVER

/obj/item/weapon/mace/truesilver_barmace/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/truesilver)

/obj/item/weapon/mace/rungu/silver
	name = "silver rungu"
	desc = "A silver mace from the fallen east. Made to fight nite-creachers."
	icon_state = "rungu_silver"
	icon = 'icons/roguetown/weapons/32/lakkari.dmi'
	wdefense = GOOD_PARRY
	wbalance = DODGE_CHANCE_NORMAL
	max_integrity = INTEGRITY_MACE * INTEGRITY_MOD_SILVER
	melting_material = /datum/material/silver
	melt_amount = 150
	sellprice = 45
	item_weight = 1.4 KILOGRAMS

/obj/item/weapon/mace/rungu/silver/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/silver)

/obj/item/weapon/mace/gada
	name = "regal gada"
	icon_state = "gada"
	desc = "A luxurious silver mace that's been reinforced and embellished with gold. It's considerably heavier compared to other maces."
	force = DAMAGE_MACE + 2
	wbalance = DODGE_CHANCE_NORMAL
	max_integrity = INTEGRITY_MACE * INTEGRITY_MOD_STEEL
	melting_material = /datum/material/silver
	sellprice = 150 // It's silver and gold.
	item_weight = 1.8 KILOGRAMS

/obj/item/weapon/mace/gada/Initialize(mapload)
	. = ..()
	enchant(/datum/enchantment/on_hit/silver)

//................ BRONZE ............... //

/obj/item/weapon/mace/bronze
	name = "bronze mace"
	icon_state = "mace_bronze"
	desc = "A spiked bronze mace. A weapon that's seen a revival in use amidst the cataclysm in Heartfelt."
	force = DAMAGE_MACE + 1
	force_wielded = DAMAGE_MACE_WIELD + 1 //Spiked
	max_integrity = INTEGRITY_MACE * INTEGRITY_MOD_BRONZE
	sellprice = 25
	item_weight = 1.5 KILOGRAMS
	melting_material = /datum/material/bronze

/obj/item/weapon/mace/bronze/shishpar
	name = "bronze shishpar"
	desc = "A heavy foreign mace with a sword-like handle. Its weight makes it a little hard to wield, but it's capable of delivering devastating blows."
	icon_state = "shishpar_bronze"
	force = DAMAGE_MACE_WIELD + 2
	force_wielded = DAMAGE_MACE_WIELD + 3
	wbalance = EASY_TO_DODGE
	item_weight = 1.8 KILOGRAMS
