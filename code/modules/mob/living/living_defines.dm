/mob/living
	see_invisible = SEE_INVISIBLE_LIVING
	sight = 0
	see_in_dark = SEE_IN_DARK_DEFAULT_EYES
	hud_possible = list(ANTAG_HUD)

	///Tracks the scale of the mob transformation matrix in relation to its identity. Use update_transform(resize) to change it.
	var/current_size = RESIZE_DEFAULT_SIZE
	///How the mob transformation matrix is scaled on init.
	var/initial_size = RESIZE_DEFAULT_SIZE

	var/job_title_override
	var/job_honorary_override

	var/lastattacker = null
	var/lastattackerckey = null
	var/datum/weakref/lastattacker_weakref = null

	//Health and life related vars
	/// Maximum health that should be possible.
	var/maxHealth = MAX_LIVING_HEALTH
	/// The mob's current health.
	var/health = MAX_LIVING_HEALTH

	//Damage related vars, NOTE: THESE SHOULD ONLY BE MODIFIED BY PROCS
	var/bruteloss = 0	//Brutal damage caused by brute force (punching, being clubbed by a toolbox ect... this also accounts for pressure damage)
	var/oxyloss = 0		//Oxygen depravation damage (no air in lungs)
	var/toxloss = 0		//Toxic damage caused by being poisoned or radiated
	var/fireloss = 0	//Burn damage caused by being way too hot, too cold or burnt.
	var/cloneloss = 0	//Damage caused by being cloned or ejected from the cloner early. slimes also deal cloneloss damage to victims
	/// when the mob goes from "normal" to crit
	var/crit_threshold = HEALTH_THRESHOLD_CRIT
	///When the mob enters hard critical state and is fully incapacitated.
	var/hardcrit_threshold = HEALTH_THRESHOLD_FULLCRIT

	/// Generic bitflags for boolean conditions at the [/mob/living] level. Keep this for inherent traits of living types, instead of runtime-changeable ones.
	var/living_flags = NONE

	/// Flags that determine the potential of a mob to perform certain actions. Do not change this directly.
	var/mobility_flags = MOBILITY_FLAGS_DEFAULT

	var/resting = FALSE
	var/wallpressed = FALSE

	var/pixelshifted = FALSE
	var/pixelshift_x = 0
	var/pixelshift_y = 0

	/// Variable to track the body position of a mob, regardgless of the actual angle of rotation (usually matching it, but not necessarily).
	var/body_position = STANDING_UP
	/// Number of degrees of rotation of a mob. 0 means no rotation, up-side facing NORTH. 90 means up-side rotated to face EAST, and so on.
	VAR_PROTECTED/lying_angle = 0
	/// Value of lying lying_angle before last change. TODO: Remove the need for this.
	var/lying_prev = 0
	/// Does the mob rotate when lying
	var/rotate_on_lying = FALSE

	var/last_special = 0 //Used by the resist verb, likely used to prevent players from bypassing next_move by logging in/out.
	var/timeofdeath = 0

	//Allows mobs to move through dense areas without restriction. For instance, in space or out of holder objects.
	var/incorporeal_move = FALSE //FALSE is off, INCORPOREAL_MOVE_BASIC is normal, INCORPOREAL_MOVE_SHADOW is for ninjas
								//and INCORPOREAL_MOVE_JAUNT is blocked by holy water/salt

	var/now_pushing = null //used by living/Bump() and living/PushAM() to prevent potential infinite loop.

	var/cameraFollow = null

	var/tod = null // Time of death

	var/on_fire = 0 //The "Are we on fire?" var
	var/fire_stacks = 0 //Tracks how many stacks of fire we have on, max is usually 20
	var/divine_fire_stacks = 0 //Identical to fire stacks but has less properties like spreading. Should never be negative.

	var/bloodcrawl = 0 //0 No blood crawling, BLOODCRAWL for bloodcrawling, BLOODCRAWL_EAT for crawling+mob devour
	var/holder = null //The holder for blood crawling
	var/ventcrawler = 0 //0 No vent crawling, 1 vent crawling in the nude, 2 vent crawling always
	var/limb_destroyer = 0 //1 Sets AI behavior that allows mobs to target and dismember limbs with their basic attack.

	var/mob_size = MOB_SIZE_HUMAN
	var/mob_biotypes = MOB_ORGANIC
	/// more or less efficiency to metabolize helpful/harmful reagents and regulate body temperature..
	var/metabolism_efficiency = 1
	var/has_limbs = 0 //does the mob have distinct limbs?(arms,legs, chest,head)

	/// Chem effects
	var/list/chem_effects
	///How many legs does this mob have by default. This shouldn't change at runtime.
	var/default_num_legs = 2
	///How many legs does this mob currently have. Should only be changed through set_num_legs()
	var/num_legs = 2
	///How many usable legs this mob currently has. Should only be changed through set_usable_legs()
	var/usable_legs = 2

	///How many hands does this mob have by default. This shouldn't change at runtime.
	var/default_num_hands = 2
	///How many hands hands does this mob currently have. Should only be changed through set_num_hands()
	var/num_hands = 2
	///How many usable hands does this mob currently have. Should only be changed through set_usable_hands()
	var/usable_hands = 2

	var/list/pipes_shown = list()
	var/last_played_vent

	var/smoke_delay = 0 //used to prevent spam with smoke reagent reaction on mob.

	var/bubble_icon = "default" //what icon the mob uses for speechbubbles

	var/unique_name = 0 //if a mob's name should be appended with an id when created e.g. Mob (666)

	var/list/butcher_results = null //these will be yielded from butchering with a probability chance equal to the butcher item's effectiveness
	var/list/guaranteed_butcher_results = null //these will always be yielded from butchering
	var/butcher_difficulty = 0 //effectiveness prob. is modified negatively by this amount; positive numbers make it more difficult, negative ones make it easier

	var/hellbound = 0 //People who've signed infernal contracts are unrevivable.

	var/stun_absorption = null //converted to a list of stun absorption sources this mob has when one is added

	/// How much blood the mob currently has.
	/// Don't read directly, use get_blood_volume() and get_blood_volume(apply_modifiers = TRUE).
	/// Don't write directly either, use set_blood_volume() and adjust_blood_volume().
	/// Also don't initialize this. Initialize default_blood_volume instead.
	var/blood_volume = 0
	/// The default blood volume of the mob. Used primarily for healing bloodloss.
	var/default_blood_volume = BLOOD_VOLUME_NORMAL

	var/see_override = 0 //0 for no override, sets see_invisible = see_override in silicon & carbon life process via update_sight()

	var/list/status_effects //a list of all status effects the mob has
	var/druggy = 0

	var/parrying_penalty = 0
	var/parrying_penalty_timer = null
	var/dodging_penalty = 0
	var/dodging_penalty_timer = null

	//Speech
	var/stuttering = 0
	var/slurring = 0
	var/cultslurring = 0
	var/derpspeech = 0

	var/list/implants = null

	var/datum/language/selected_default_language

	var/last_words	//used for database logging

	var/can_be_held = FALSE	//whether this can be picked up and held.

	var/ventcrawl_layer = 2
	var/losebreath = 0

	var/slowed_by_drag = TRUE //Whether the mob is slowed down when dragging another prone mob

	/// Is this mob allowed to be buckled/unbuckled to/from things?
	var/can_buckle_to = TRUE

	///The height offset of a mob's maptext due to their current size.
	var/body_maptext_height_offset = 0

	var/list/ownedSoullinks //soullinks we are the owner of
	var/list/sharedSoullinks //soullinks we are a/the sharer of

	/// List of fatigue modifiers applying to this mob
	var/list/fatigue_modification //Lazy list, see fatigue_modifier.dm
	/// List of fatigue modifiers ignored by this mob. List -> List (id) -> List (sources)
	var/list/fatigue_mod_immunities //Lazy list, see fatigue_modifier.dm

	/// List of stamina modifiers applying to this mob
	var/list/stamina_modification //Lazy list, see stamina_modifier.dm
	/// List of stamina modifiers ignored by this mob. List -> List (id) -> List (sources)
	var/list/stamina_mod_immunities //Lazy list, see stamina_modifier.dm

	// ~WEIGHT SYSTEM
	/// Maximum weight we can carry, this point and beyond means maximum encumbrance
	var/maximum_carry_weight = 72
	/// Weight we are currently carrying
	var/carry_weight = 0
	/// State of encumbrance we are in, cheaper to store this than keeping calling update_carry_weight()
	var/encumbrance = ENCUMBRANCE_NONE

	var/max_energy = 1000
	var/energy = 1000
	var/base_max_energy = 1000

	var/maximum_stamina = 100
	var/stamina = 0
	var/base_max_stamina = 100

	var/last_fatigued = 0
	var/last_ps = 0

	/// ONLY TO BE USED TO CONTROL INITIALIZING WITH AMBUSHABLE TRAIT
	var/ambushable = FALSE

	var/surrendering = 0

	/// Combat bonuses for Simple Mobs
	var/simpmob_attack = 0
	var/simpmob_defend = 0

	var/defprob = 50 //base chance to defend against this mob's attacks, for simple mob combat
	var/defdrain = 5

	/// If the mob's eyes are closed, blinded
	var/eyesclosed = FALSE
	var/fallingas = 0

	var/bleed_rate = 0 //how much are we bleeding
	var/bleedsuppress = 0 //for stopping bloodloss, eventually this will be limb-based like bleeding

	var/list/next_attack_msg = list()

	var/obj/item/grabbing/r_grab = null
	var/obj/item/grabbing/l_grab = null

	var/slowdown

	var/last_dir_change = 0

	var/list/death_trackers = list()

	var/rot_type = /datum/component/rot/simple

	var/list/mob_descriptors
	var/list/custom_descriptors

	var/rogue_sneaking = FALSE

	var/rogue_sneaking_light_threshold = 0.15

	var/voice_pitch = 1

	var/domhand = 0

	///our blood drain for meathook, the less bloody the more we get
	var/blood_drained = 0
	///are we skinned?
	var/skinned = FALSE

	///our reflection child
	var/has_reflection = TRUE

	var/mutable_appearance/reflective_icon

	/// Lazylists of pixel offsets this mob is currently using
	/// Modify this via add_offsets and .remove_offsets(,
	/// NOT directly (and definitely avoid modifying offsets directly)
	VAR_PRIVATE/list/offsets

	var/last_deadlife

	var/datum/worker_mind/controller_mind

	var/tempatarget = null
	var/pegleg = 0			//Handles check & slowdown for peglegs. Fuckin' bootleg, literally, but hey it at least works.
	var/pet_passive = FALSE

	var/list/summoned_minions
	var/attack_relay_refs = 0
	var/attack_relay_self_added = FALSE

	/// Whether we are in a swingdelay, used to check for disrupted swingdelays.
	var/swing_state = FALSE

	var/list/affixes = list()
	var/delve_level = 0

	var/list/status_modifiers

	var/datum/blood_type/animal_type

	/// Pain (pain not taking other damage types into account) damage, generally a side effect of other types of damage
	var/painloss = 0
	/// Shock (pain taking into account other types of damage) damage
	var/traumatic_shock = 0
	/// Shock stage, as in how much our crit has progressed
	var/shock_stage = 0
	/// Next time we are able to trigger custom_pain()
	var/next_pain_time = 0
	/// Next time we are able to send a custom_pain() chat message
	var/next_pain_message_time = 0
	/// Next time we are able to emote from pain
	var/next_pain_emote_time = 0

	/// cooldown for the next time this person can offer
	COOLDOWN_DECLARE(offer_cooldown)

	/// Direction that this mob is looking at, used for the look_up and look_down procs
	var/looking_vertically = NONE
	///looking holder we use for look_up and look_down. we use this over resetting to the turf because we want to glide
	var/atom/movable/looking_holder/looking_holder
	var/scoping = FALSE
	var/scope_enabled_look_lock = FALSE
	var/scope_direction = NONE
	///The NAME (not the reference) of the mob's summoner and probable master.
	var/summoner = null

	//Used in sneaking against npcs
	var/detection_meter = 0
	var/image/detection_indicator
