
/obj/item/clothing/armor/regenerating
	name = "regenerating armour"
	desc = "Abstract parent. Contact developer if you see this."
	icon_state = null
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR

	/// Feedback messages
	var/repairmsg_continue = "My armour mends some of its abuse.."
	var/repairmsg_stop = "My armour stops mending from the onslaught!"
	var/repairmsg_end = "My armour has become taut with newfound vigor!"

	/// Percentage of max_integrity repaired per armour_regen()
	var/repair_percentage = 0.2
	/// Time taken for regeneration
	var/repair_time
	/// Holder for timer
	var/reptimer

	/// Regen interrupt vars
	var/interrupt_damount
	var/interrupt_dtype
	var/interrupt_dflag
	var/interrupt_ddir

/obj/item/clothing/armor/regenerating/take_damage(damage_amount, damage_type, damage_flag, sound_effect, attack_dir, armor_penetration)
	..()
	if(reptimer)
		if(!regen_interrupt(damage_amount, damage_type, damage_flag, attack_dir))
			return
		to_chat(loc, span_notice(repairmsg_stop))
		deltimer(reptimer)

	reptimer = addtimer(CALLBACK(src, PROC_REF(armour_regen)), repair_time, TIMER_OVERRIDE|TIMER_UNIQUE|TIMER_STOPPABLE)

/obj/item/clothing/armor/regenerating/proc/armour_regen(repair_percent = repair_percentage * max_integrity)
	if(atom_integrity >= max_integrity)
		to_chat(loc, span_notice(repairmsg_end))
		if(reptimer)
			deltimer(reptimer)
		return

	to_chat(loc, span_notice(repairmsg_continue))
	update_integrity(min(atom_integrity + repair_percent, max_integrity))
	reptimer = addtimer(CALLBACK(src, PROC_REF(armour_regen)), repair_time, TIMER_OVERRIDE|TIMER_UNIQUE|TIMER_STOPPABLE)

/obj/item/clothing/armor/regenerating/proc/regen_interrupt(damage_amount, damage_type, damage_flag, attack_dir)
	if(interrupt_damount && interrupt_damount > damage_amount)
		return FALSE
	if(interrupt_dtype && interrupt_dtype != damage_type)
		return FALSE
	if(interrupt_dflag && interrupt_dflag != damage_flag)
		return FALSE
	if(interrupt_ddir && interrupt_ddir != attack_dir)
		return FALSE
	return TRUE


// SKIN ARMOUR

/obj/item/clothing/armor/regenerating/skin
	name = "regenerating skin"
	icon = 'icons/effects/effects.dmi'
	icon_state = "barriershimmer"
	color = "#ada588"
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'

	resistance_flags = FIRE_PROOF
	body_parts_covered = COVERAGE_FULL
	body_parts_access_allowed = COVERAGE_FULL
	flags_inv = null //Exposes the chest and-or breasts.
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	armor_class = AC_LIGHT
	blocksound = SOFTUNDERHIT
	blade_dulling = DULLING_BASHCHOP
	armor_type = /datum/armor/padded
	surgery_cover = FALSE
	clothing_flags = NONE

	repairmsg_continue = "My skin mends some of its abuse.."
	repairmsg_stop = "My skin stops mending from the onslaught!"
	repairmsg_end = "My skin has become taut with newfound vigor!"
	item_weight = 0 KILOGRAMS

/obj/item/clothing/armor/regenerating/skin/Initialize(mapload)
	. = ..()
	ADD_TRAIT(src, TRAIT_NODROP, CURSED_ITEM_TRAIT)

/obj/item/clothing/armor/regenerating/skin/dropped(mob/living/carbon/human/user)
	..()
	if(QDELETED(src))
		return
	qdel(src)


/obj/item/clothing/armor/regenerating/skin/disciple
	name = "disciple's skin"
	desc = "It's far more than just an oath. Mercurial circles of silver are etched into the skin of this person, engraved with fanatic zeal and faithful reverence. May it ward the darkness. It seems to be written in red ink."
	armor_type = /datum/armor/skin/disciple
	prevent_crits = list(BCLASS_CUT, BCLASS_BLUNT)
	max_integrity = 300
	repair_time = 20 SECONDS

/obj/item/clothing/armor/regenerating/skin/absolver
	name = "Absolver Skin"
	desc = "Your devotion to Psydon have not gone unrewarded. Silver sigils of the All-Father mark your body, may you ENDURE for those who cannot."
	color = "#C4C4C4"
	armor_type = /datum/armor/skin/absolver
	prevent_crits = list(BCLASS_CUT, BCLASS_BLUNT,)
	max_integrity = 300
	repair_time = 20 SECONDS


/obj/item/clothing/armor/regenerating/skin/easttats
	name = "bouhoi bujeog tattoos"
	desc = "A mystic style of tattoos used to honor the kin that fell generations ago, a sign of companionship and secretive brotherhood. These are styled into the shape of clouds, created by a mystical ink which shifts and moves in ripples like a pond to harden where your skin is struck. Its movement causes you to shudder."
	color = "#383837"
	armor_type = /datum/armor/skin/easttats
	prevent_crits = list(BCLASS_CUT, BCLASS_BLUNT)
	max_integrity = 300
	repair_time = 20 SECONDS

/obj/item/clothing/armor/regenerating/skin/disciple/sunlord
	name = "The golden tan"
	desc = "The sun's powerful light has infused my skin with an armor-like denseness."
	color = "#e4c145"

/obj/item/clothing/armor/regenerating/skin/easttats/tribal
	name = "Tribal Tattoos"
	desc = "Detailed tribal tattoos carved upon half-orc warriors to inspire courage within those who bear them, always on proud display to the world."
	color = "#3d583d"

/obj/item/clothing/armor/regenerating/skin/infernal
	name = "Infernal Sigils"
	desc = "Sigils of the infernal, drawn in cursed blood. Only the greatest servants of the Archdevils bear such marks."
	color = COLOR_BLOOD_MAGIC
	armor_type = /datum/armor/skin/infernal
	prevent_crits = list(BCLASS_CUT, BCLASS_BLUNT)
	max_integrity = 300
	repair_time = 20 SECONDS

/obj/item/clothing/armor/regenerating/skin/infernal/greater
	name = "Greater Infernal Sigils"
	armor_type = /datum/armor/skin/infernal/greater
