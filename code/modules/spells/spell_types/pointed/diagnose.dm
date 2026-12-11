/datum/action/cooldown/spell/diagnose
	name = "Secular Diagnosis"
	desc = "Check the wounds of the target."
	button_icon_state = "diagnose"
	sound = 'sound/magic/diagnose.ogg'
	has_visual_effects = FALSE

	cast_range = 2
	associated_skill = /datum/attribute/skill/misc/medicine
	charge_required = FALSE
	cooldown_time = 10 SECONDS
	spell_cost = 0
	var/shows_reagents = FALSE

/datum/action/cooldown/spell/diagnose/is_valid_target(atom/cast_on)
	. = ..()
	if(!.)
		return FALSE
	return ishuman(cast_on)

/datum/action/cooldown/spell/diagnose/cast(mob/living/carbon/human/cast_on)
	. = ..()
	cast_on.check_for_injuries(owner, TRUE, FALSE, TRUE, shows_reagents)

/datum/action/cooldown/spell/diagnose/holy
	name = "Diagnosis"

	cast_range = 4
	spell_type = SPELL_DIVINE_MIRACLE
	antimagic_flags = MAGIC_RESISTANCE_HOLY
	associated_skill = /datum/attribute/skill/magic/holy

	cooldown_time = 5 SECONDS
	spell_cost = 5

/datum/action/cooldown/spell/diagnose/holy/pestra
	name = "Pestra's Diagnosis"
	desc = "See and diagnose the wounds of the target."
	shows_reagents = TRUE

/datum/action/cooldown/spell/diagnose/holy/hunt
	name = "Hunter's Mercy"
	spell_type = SPELL_UNHOLY_MIRACLE
	required_items = list(/obj/item/clothing/neck/psycross/great_hunt)
	associated_skill = /datum/attribute/skill/magic/druidic

/datum/action/cooldown/spell/diagnose/blood
	name = "Blood Scan"
	sound = 'sound/magic/PSY.ogg'

	cast_range = 4
	associated_skill = /datum/attribute/skill/magic/blood
	spell_type = SPELL_BLOOD
	required_form = FORM_BLOOD
	heretical_spell = TRUE
	antimagic_flags = MAGIC_RESISTANCE_BLOOD
	check_flags = AB_CHECK_CONSCIOUS

	cooldown_time = 5 SECONDS
	spell_cost = 5
	shows_reagents = TRUE

/datum/action/cooldown/spell/diagnose/life
	name = "Detect Wounds"

	cast_range = 4
	associated_skill = /datum/attribute/skill/magic/arcane/life
	spell_type = SPELL_MANA
	required_form = FORM_LIFE
	antimagic_flags = MAGIC_RESISTANCE

	cooldown_time = 5 SECONDS
	spell_cost = 5
	shows_reagents = TRUE
