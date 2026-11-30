/**
 * The mob, usually meant to be a creature of some type
 *
 * Has a client attached that is a living person (most of the time), although I have to admit
 * sometimes it's hard to tell they're sentient
 *
 * Has a lot of the creature game world logic, such as health etc
 */
/mob
	datum_flags = DF_USE_TAG
	density = TRUE
	layer = MOB_LAYER
	animate_movement = SLIDE_STEPS
	hud_possible = list(ANTAG_HUD)
	mouse_drag_pointer = MOUSE_ACTIVE_POINTER
	throwforce = 10
	vis_flags = VIS_INHERIT_PLANE
	pass_flags_self = PASSMOB
	blocks_emissive = EMISSIVE_BLOCK_GENERIC

	//FOV STUFF
	plane = GAME_PLANE_FOV_HIDDEN

	var/lighting_alpha = LIGHTING_PLANE_ALPHA_VISIBLE
	var/datum/mind/mind
	var/static/next_mob_id = 0

	/// List of action speed modifiers applying to this mob
	var/list/actionspeed_modification //Lazy list, see mob_movespeed.dm
	/// List of action speed modifiers ignored by this mob. List -> List (id) -> List (sources)
	var/list/actionspeed_mod_immunities //Lazy list, see mob_movespeed.dm
	/// The calculated mob action speed slowdown based on the modifiers list
	var/cached_multiplicative_actions_slowdown

	///Cursor icon used when holding shift over things
	var/examine_cursor_icon = 'icons/effects/mousemice/human_looking.dmi'

	/// List of movement speed modifiers applying to this mob
	var/list/movespeed_modification				//Lazy list, see mob_movespeed.dm
	/// The calculated mob speed slowdown based on the modifiers list
	var/cached_multiplicative_slowdown
	/// List of action hud items the user has
	var/list/datum/action/actions = list()
	/// A special action? No idea why this lives here
	var/list/datum/action/chameleon_item_actions

	/// Whether a mob is alive or dead. TODO: Move this to living - Nodrak (2019, still here)
	var/stat = CONSCIOUS

	/* A bunch of this stuff really needs to go under their own defines instead of being globally attached to mob.
	A variable should only be globally attached to turfs/objects/whatever, when it is in fact needed as such.
	The current method unnecessarily clusters up the variable list, especially for humans (although rearranging won't really clean it up a lot but the difference will be noticable for other mobs).
	I'll make some notes on where certain variable defines should probably go.
	Changing this around would probably require a good look-over the pre-existing code.
	*/

	/// The zone this mob is currently targeting
	var/zone_selected = BODY_ZONE_CHEST
	/// This is stupid but for the sake of surgery, mobs can target organ slots
	var/organ_slot_selected = ORGAN_SLOT_HEART

	var/computer_id = null
	var/list/logging = list()

	/// The machine the mob is interacting with (this is very bad old code btw)
	var/obj/machinery/machine = null

	/// Tick time the mob can next move
	var/next_move = null
	var/next_rmove = null
	var/next_lmove = null
	var/used_hand = 1

	/// What is the mobs real name (name is overridden for disguises etc)
	var/real_name = null

	/// can this mob move freely in space (should be a trait)
	var/spacewalk = FALSE

	/**
	 * back up of the real name during admin possession
	 *
	 * If an admin possesses an object it's real name is set to the admin name and this
	 * stores whatever the real name was previously. When possession ends, the real name
	 * is reset to this value
	 */
	var/name_archive //For admin things like possession

	/// Default body temperature
	var/bodytemperature = BODYTEMP_NORMAL	//310.15K / 98.6F
	/// Hunger level of the mob
	var/nutrition = NUTRITION_LEVEL_START_MIN // randomised in Initialize
	var/hydration = HYDRATION_LEVEL_START_MIN
	/// Satiation level of the mob
	var/satiety = 0//Carbon

	/// How many ticks this mob has been over reating
	var/overeatduration = 0		// How long this guy is overeating //Carbon

	var/uses_random_stats = FALSE
	/// Skill holder
	var/datum/attribute_holder/attributes = /datum/attribute_holder
	/// Extra effort that can be spent on efforts
	var/extra_effort = 0

	/// The current intent of the mob
	var/uses_intents = TRUE
	var/datum/intent/a_intent = INTENT_HELP//Living
	var/datum/intent/o_intent = INTENT_HELP
	var/datum/rmb_intent/rmb_intent //Living
	var/datum/intent/used_intent
	var/datum/intent/mmb_intent
	var/datum/intent/used_rmb_intent
	/// List of possible intents a mob can have
	var/list/possible_mmb_intents = list()
	var/list/possible_spell_intents = list()
	var/list/possible_a_intents = list()//Living
	var/list/possible_offhand_intents = list()//Living
	var/list/possible_rmb_intents = list()
	var/list/base_intents = list(INTENT_HARM) //bare hand intents
	var/l_index = 1
	var/r_index = 1
	var/r_ua_index = 1
	var/l_ua_index = 1

	/// The movement intent of the mob (run/wal)
	var/m_intent = MOVE_INTENT_WALK//Living

	/// The last known IP of the client who was in this mob
	var/lastKnownIP = null

	/// movable atom we are buckled to
	var/atom/movable/buckled = null//Living

	//Hands
	///What hand is the active hand
	var/active_hand_index = 2
	/**
	 * list of items held in hands
	 *
	 * len = number of hands, eg: 2 nulls is 2 empty hands, 1 item and 1 null is 1 full hand
	 * and 1 empty hand.
	 *
	 * NB: contains nulls!
	 *
	 * held_items[active_hand_index] is the actively held item, but please use
	 * get_active_held_item() instead, because OOP
	 */
	var/list/held_items = list()

	//HUD things

	/// Storage component (for mob inventory)
	var/datum/component/storage/active_storage
	/// Active hud
	var/datum/hud/hud_used = null
	/// I have no idea tbh
	var/research_scanner = FALSE

	/// Is the mob throw intent on
	var/in_throw_mode = 0

	/// What job does this mob have
	var/job = null//Living
	var/datum/job/job_type

	faction = list(FACTION_NEUTRAL)

	///The last mob/living/carbon to push/drag/grab this mob (exclusively used by slimes friend recognition)
	var/mob/living/carbon/LAssailant = null

	/// bitflags defining which status effects can be inflicted (replaces canknockdown, canstun, etc)
	var/status_flags = CANSTUN|CANKNOCKDOWN|CANUNCONSCIOUS|CANPUSH|CANSLOWDOWN

	/// Can they interact with station electronics
	var/has_unlimited_silicon_privilege = 0

	///Used by admins to possess objects. All mobs should have this var
	var/obj/control_object

	///Calls relay_move() to whatever this is set to when the mob tries to move
	var/atom/movable/remote_control

	/**
	 * The sound made on death
	 *
	 * leave null for no sound. used for *deathgasp
	 */
	var/deathsound

	///the current turf being examined in the stat panel
	var/turf/listed_turf = null

	///The list of people observing this mob.
	var/list/observers = null

	///List of progress bars this mob is currently seeing for actions
	var/list/progressbars = null

	///For storing what do_after's someone has, key = string, value = amount of interactions of that type happening.
	var/list/do_afters

	///Allows a datum to intercept all click calls this mob is the source of
	var/datum/click_intercept

	///THe z level this mob is currently registered in
	var/registered_z = null

	var/memory_throttle_time = 0

	var/list/alerts = list() // contains /atom/movable/screen/alert only // On /mob so clientless mobs will throw alerts properly
	var/list/screens = list()
	var/list/client_colours = list()
	var/hud_type = /datum/hud

	var/datum/hSB/sandbox = null

	var/bloody_hands = 0

	var/datum/focus //What receives our keyboard inputs. src by default

	/// Used for tracking last uses of emotes for cooldown purposes
	var/list/emotes_used

	//Whether the mob is updating glide size when movespeed updates or not
	var/updating_glide_size = TRUE

	var/atkreleasing = 0
	var/atkswinging = 0

	//target goes here
	var/mob/targetting = null
	var/temptarget = FALSE
	var/fixedeye = FALSE
	var/tempfixeye = FALSE //targetting
	var/image/targeti
	var/image/swingi
	var/rautoaiming = FALSE //targets any mob on a turf with rmb or lmb
	var/lautoaiming = FALSE
	var/unarmed_delay = 8 //delay before an unarmed attack goes off
	var/boxaim = FALSE
	var/mob/swingtarget = null

	var/list/attack_grunts = null
	var/list/takedamage_grunts = null

	/// ONLY USED FOR INITIALIZING, DO NOT CHECK OR MODIFY DIRECTLY. USE TRAIT_UNPARRYING
	var/canparry = FALSE
	/// ONLY USED FOR INITIALIZING, DO NOT CHECK OR MODIFY DIRECTLY. USE TRAIT_UNDODGING
	var/candodge = FALSE

	var/dodge_sound = 'sound/combat/dodge.ogg'
	var/parry_sound = /datum/sound_effect/unarmparry

	var/dodgecd = FALSE

	var/setparrytime = 12
	var/dodgetime = 12

	var/last_dodge = 0
	var/last_parry = 0
	var/lastpoint = 0

	var/mobid = 0 //incremented on spawn

	/// Combat Mode
	var/cmode = FALSE
	var/d_intent = INTENT_DODGE
	var/islatejoin = FALSE

	var/list/mob_timers = list()

	var/music_playing = FALSE
	/// Tracker for amount of turfs we sprinted over, for things like bumping and charging
	var/sprinted_tiles = 0
	///how many tiles we can move while casting
	var/cast_move = 0

	/// pronouns of the mob, set in the character sheet.
	var/pronouns = null

	/// Weakref to the item we are offering
	var/datum/weakref/offered_item_ref

	/// A ref of the area we're taking our ambient loop from.
	var/area/ambience_tracked_area

	var/obj/effect/spell_rune/spell_rune
	var/datum/intent/curplaying
	var/accent = ACCENT_DEFAULT
	var/cmode_timer
	var/monitor_key

	var/last_aimhchange = 0
	var/aimheight = 11
	var/cmode_music = 'sound/music/cmode/combat.ogg'

	/// new title given by an admin.
	var/admin_title = null
	///if true we spawn this mob and look for data for guidebooks
	var/indexed = FALSE

	VAR_PROTECTED/base_strength = 10
	VAR_PROTECTED/base_perception = 10
	VAR_PROTECTED/base_endurance = 10
	VAR_PROTECTED/base_constitution = 10
	VAR_PROTECTED/base_intelligence = 10
	VAR_PROTECTED/base_speed = 10
	VAR_PROTECTED/base_fortune = 10
