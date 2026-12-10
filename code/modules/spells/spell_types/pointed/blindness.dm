/datum/action/cooldown/spell/blindness
	name = "Blindness"
	desc = "Point at a target to blind them for few seconds."
	button_icon_state = "blindness"
	sound = 'sound/magic/churn.ogg'

	required_form = FORM_ARCANE
	associated_skill = /datum/attribute/skill/magic/arcane
	required_technique = TECHNIQUE_ILLUSION

	invocation = "darkness envelop them."
	invocation_type = INVOCATION_WHISPER

	spell_flags = SPELL_RITUOS
	charge_required = FALSE
	cooldown_time = 2 MINUTES
	spell_cost = 30

/datum/action/cooldown/spell/blindness/is_valid_target(atom/cast_on)
	. = ..()
	if(!.)
		return
	return isliving(cast_on)

/datum/action/cooldown/spell/blindness/cast(mob/living/cast_on)
	. = ..()
	cast_on.adjust_temp_blindness(6 SECONDS)
	cast_on.visible_message(span_warning("[owner] points at [cast_on]'s eyes!"), span_warning("My eyes are covered in darkness!"))

/datum/action/cooldown/spell/blindness/miracle
	name = "Noc's Blindness"
	desc = "Point at a target to blind them for few seconds."
	charge_sound = 'sound/magic/holycharging.ogg'
	required_form = null

	spell_type = SPELL_DIVINE_MIRACLE
	antimagic_flags = MAGIC_RESISTANCE_HOLY
	associated_skill = /datum/attribute/skill/magic/holy
	required_items = list(/obj/item/clothing/neck/psycross/silver/divine/noc)

	invocation = "Noc blinds thee of thy sins!"
	invocation_type = INVOCATION_SHOUT

