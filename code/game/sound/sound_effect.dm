/// An associative list of sound effect paths to instances
GLOBAL_LIST_INIT(sfx_datums_by_paths, init_subtypes_w_path_keys(/datum/sound_effect))

/**
 * The sound effect datum is a helper datum to easily get a sound effect from a group.
 * Simply create a new sub-type, and specify your file_paths list.
 */
/datum/sound_effect
	abstract_type = /datum/sound_effect
	/// list of paths to our files, use the /assoc subtype if your paths are weighted
	var/list/file_paths

/datum/sound_effect/proc/return_sfx()
	return pick(file_paths)

/datum/sound_effect/sparks
	file_paths = list(
		'sound/effects/sparks1.ogg',
		'sound/effects/sparks2.ogg',
		'sound/effects/sparks3.ogg',
		'sound/effects/sparks4.ogg',
	)

/datum/sound_effect/rummaging
	file_paths = list(
		'sound/foley/equip/rummaging-01.ogg',
		'sound/foley/equip/rummaging-02.ogg',
		'sound/foley/equip/rummaging-03.ogg'
	)

/datum/sound_effect/bodyfall
	file_paths = list(
		'sound/foley/bodyfall (1).ogg',
		'sound/foley/bodyfall (2).ogg',
		'sound/foley/bodyfall (3).ogg',
		'sound/foley/bodyfall (4).ogg',
	)

/datum/sound_effect/clothwipe
	file_paths = list(
		'sound/foley/cloth_wipe (1).ogg',
		'sound/foley/cloth_wipe (2).ogg',
		'sound/foley/cloth_wipe (3).ogg',
	)

/datum/sound_effect/glassbreak
	file_paths = list(
		'sound/combat/hits/onglass/glassbreak (1).ogg',
		'sound/combat/hits/onglass/glassbreak (2).ogg',
		'sound/combat/hits/onglass/glassbreak (3).ogg',
	)

/datum/sound_effect/parrywood
	file_paths = list(
		'sound/combat/parry/wood/parrywood (1).ogg',
		'sound/combat/parry/wood/parrywood (2).ogg',
		'sound/combat/parry/wood/parrywood (3).ogg',
	)

/datum/sound_effect/unarmparry
	file_paths = list(
		'sound/combat/parry/pugilism/unarmparry (1).ogg',
		'sound/combat/parry/pugilism/unarmparry (2).ogg',
		'sound/combat/parry/pugilism/unarmparry (3).ogg',
	)

/datum/sound_effect/dagger
	file_paths = list(
		'sound/combat/parry/bladed/bladedsmall (1).ogg',
		'sound/combat/parry/bladed/bladedsmall (2).ogg',
		'sound/combat/parry/bladed/bladedsmall (3).ogg',
	)

/datum/sound_effect/rapier
	file_paths = list(
		'sound/combat/parry/bladed/bladedthin (1).ogg',
		'sound/combat/parry/bladed/bladedthin (2).ogg',
		'sound/combat/parry/bladed/bladedthin (3).ogg',
	)

/datum/sound_effect/sword
	file_paths = list(
		'sound/combat/parry/bladed/bladedmedium (1).ogg',
		'sound/combat/parry/bladed/bladedmedium (2).ogg',
		'sound/combat/parry/bladed/bladedmedium (3).ogg',
	)

/datum/sound_effect/largeblade
	file_paths = list(
		'sound/combat/parry/bladed/bladedlarge (1).ogg',
		'sound/combat/parry/bladed/bladedlarge (2).ogg',
		'sound/combat/parry/bladed/bladedlarge (3).ogg',
	)

/datum/sound_effect/unsheathe_sword
	file_paths = list(
		'sound/foley/equip/swordsmall1.ogg',
		'sound/foley/equip/swordsmall2.ogg',
	)

/datum/sound_effect/brandish_blade
	file_paths = list(
		'sound/foley/equip/swordlarge1.ogg',
		'sound/foley/equip/swordlarge2.ogg',
	)

/datum/sound_effect/burn
	file_paths = list(
		'sound/combat/hits/burn (1).ogg',
		'sound/combat/hits/burn (2).ogg',
	)

/datum/sound_effect/nodmg
	file_paths = list(
		'sound/combat/hits/nodmg (1).ogg',
		'sound/combat/hits/nodmg (2).ogg',
	)

/datum/sound_effect/plantcross
	file_paths = list(
		'sound/foley/plantcross1.ogg',
		'sound/foley/plantcross2.ogg',
		'sound/foley/plantcross3.ogg',
		'sound/foley/plantcross4.ogg',
	)

/datum/sound_effect/smashlimb
	file_paths = list(
		'sound/combat/hits/smashlimb (1).ogg',
		'sound/combat/hits/smashlimb (2).ogg',
		'sound/combat/hits/smashlimb (3).ogg',
	)

/datum/sound_effect/genblunt
	file_paths = list(
		'sound/combat/hits/blunt/genblunt (1).ogg',
		'sound/combat/hits/blunt/genblunt (2).ogg',
		'sound/combat/hits/blunt/genblunt (3).ogg',
	)

/datum/sound_effect/wetbreak
	file_paths = list(
		'sound/combat/fracture/fracturewet (1).ogg',
		'sound/combat/fracture/fracturewet (2).ogg',
		'sound/combat/fracture/fracturewet (3).ogg',
	)

/datum/sound_effect/fracturedry
	file_paths = list(
		'sound/combat/fracture/fracturedry (1).ogg',
		'sound/combat/fracture/fracturedry (2).ogg',
		'sound/combat/fracture/fracturedry (3).ogg',
	)

/datum/sound_effect/headcrush
	file_paths = list(
		'sound/combat/fracture/headcrush (1).ogg',
		'sound/combat/fracture/headcrush (2).ogg',
		'sound/combat/fracture/headcrush (3).ogg',
		'sound/combat/fracture/headcrush (4).ogg',
	)

/datum/sound_effect/punch
	file_paths = list(
		'sound/combat/hits/punch/punch (1).ogg',
		'sound/combat/hits/punch/punch (2).ogg',
		'sound/combat/hits/punch/punch (3).ogg',
	)

/datum/sound_effect/punch_hard
	file_paths = list(
		'sound/combat/hits/punch/punch_hard (1).ogg',
		'sound/combat/hits/punch/punch_hard (2).ogg',
		'sound/combat/hits/punch/punch_hard (3).ogg',
	)

/datum/sound_effect/smallslash
	file_paths = list(
		'sound/combat/hits/bladed/smallslash (1).ogg',
		'sound/combat/hits/bladed/smallslash (2).ogg',
		'sound/combat/hits/bladed/smallslash (3).ogg',
	)

/datum/sound_effect/fart
	file_paths = list(
		'sound/vo/fart1.ogg',
		'sound/vo/fart2.ogg',
		'sound/vo/fart3.ogg',
	)

/datum/sound_effect/woodimpact
	file_paths = list(
		'sound/combat/hits/onwood/woodimpact (1).ogg',
		'sound/combat/hits/onwood/woodimpact (2).ogg',
	)

/datum/sound_effect/bubbles
	file_paths = list(
		'sound/foley/bubb (1).ogg',
		'sound/foley/bubb (2).ogg',
		'sound/foley/bubb (3).ogg',
		'sound/foley/bubb (4).ogg',
		'sound/foley/bubb (5).ogg',
	)

/datum/sound_effect/whiz
	file_paths = list(
		'sound/foley/whiz (1).ogg',
		'sound/foley/whiz (2).ogg',
		'sound/foley/whiz (3).ogg',
		'sound/foley/whiz (4).ogg',
	)

/datum/sound_effect/genslash
	file_paths = list(
		'sound/combat/hits/bladed/genslash (1).ogg',
		'sound/combat/hits/bladed/genslash (2).ogg',
		'sound/combat/hits/bladed/genslash (3).ogg',
	)

/datum/sound_effect/chainslash
	file_paths = list(
		'sound/combat/hits/armor/chain_slashed (1).ogg',
		'sound/combat/hits/armor/chain_slashed (2).ogg',
		'sound/combat/hits/armor/chain_slashed (3).ogg'
	)

/datum/sound_effect/bladewooshsmall
	file_paths = list(
		'sound/combat/wooshes/bladed/wooshsmall (1).ogg',
		'sound/combat/wooshes/bladed/wooshsmall (2).ogg',
		'sound/combat/wooshes/bladed/wooshsmall (3).ogg',
	)

/datum/sound_effect/bladewooshmed
	file_paths = list(
		'sound/combat/wooshes/bladed/wooshmed (1).ogg',
		'sound/combat/wooshes/bladed/wooshmed (2).ogg',
		'sound/combat/wooshes/bladed/wooshmed (3).ogg',
	)

/datum/sound_effect/bladewooshlarge
	file_paths = list(
		'sound/combat/wooshes/bladed/wooshlarge (1).ogg',
		'sound/combat/wooshes/bladed/wooshlarge (2).ogg',
		'sound/combat/wooshes/bladed/wooshlarge (3).ogg',
	)

/datum/sound_effect/bladewooshhuge
	file_paths = list(
		'sound/combat/wooshes/bladed/wooshhuge (1).ogg',
		'sound/combat/wooshes/bladed/wooshhuge (2).ogg',
		'sound/combat/wooshes/bladed/wooshhuge (3).ogg',
	)

/datum/sound_effect/bluntwooshmed
	file_paths = list(
		'sound/combat/wooshes/blunt/wooshmed (1).ogg',
		'sound/combat/wooshes/blunt/wooshmed (2).ogg',
		'sound/combat/wooshes/blunt/wooshmed (3).ogg',
	)

/datum/sound_effect/bluntwooshlarge
	file_paths = list(
		'sound/combat/wooshes/blunt/wooshlarge (1).ogg',
		'sound/combat/wooshes/blunt/wooshlarge (2).ogg',
		'sound/combat/wooshes/blunt/wooshlarge (3).ogg',
	)

/datum/sound_effect/bluntwooshhuge
	file_paths = list(
		'sound/combat/wooshes/blunt/wooshhuge (1).ogg',
		'sound/combat/wooshes/blunt/wooshhuge (2).ogg',
		'sound/combat/wooshes/blunt/wooshhuge (3).ogg',
	)

/datum/sound_effect/whipwhoosh
	file_paths = list(
		'sound/combat/wooshes/whip_crack1.ogg',
		'sound/combat/wooshes/whip_crack2.ogg',
		'sound/combat/wooshes/whip_crack3.ogg',
	)

/datum/sound_effect/punchwoosh
	file_paths = list(
		'sound/combat/wooshes/punch/punchwoosh (1).ogg',
		'sound/combat/wooshes/punch/punchwoosh (2).ogg',
		'sound/combat/wooshes/punch/punchwoosh (3).ogg',
	)

/datum/sound_effect/changeling_absorb
	file_paths = list(
		'sound/surgery/changeling_absorb/changeling_absorb1.ogg',
		'sound/surgery/changeling_absorb/changeling_absorb2.ogg',
		'sound/surgery/changeling_absorb/changeling_absorb3.ogg',
		'sound/surgery/changeling_absorb/changeling_absorb4.ogg',
		'sound/surgery/changeling_absorb/changeling_absorb5.ogg',
	)

/datum/sound_effect/chain_step
	file_paths = list(
		'sound/foley/footsteps/armor/chain (1).ogg',
		'sound/foley/footsteps/armor/chain (2).ogg',
		'sound/foley/footsteps/armor/chain (3).ogg',
	)

/datum/sound_effect/plate_step
	file_paths = list(
		'sound/foley/footsteps/armor/plate (1).ogg',
		'sound/foley/footsteps/armor/plate (2).ogg',
		'sound/foley/footsteps/armor/plate (3).ogg',
	)

/datum/sound_effect/plate_coat_step
	file_paths = list(
		'sound/foley/footsteps/armor/coatplates (1).ogg',
		'sound/foley/footsteps/armor/coatplates (2).ogg',
		'sound/foley/footsteps/armor/coatplates (3).ogg',
	)

/datum/sound_effect/jingle_bells
	file_paths = list(
		'sound/items/jinglebell (1).ogg',
		'sound/items/jinglebell (2).ogg',
		'sound/items/jinglebell (3).ogg',
		'sound/items/jinglebell (4).ogg',
	)

/datum/sound_effect/inquis_boot_step
	file_paths = list(
		'sound/foley/footsteps/armor/inquisitorboot (1).ogg',
		'sound/foley/footsteps/armor/inquisitorboot (2).ogg',
		'sound/foley/footsteps/armor/inquisitorboot (3).ogg',
		'sound/foley/footsteps/armor/inquisitorboot (4).ogg',
	)

/datum/sound_effect/power_armor_step
	file_paths = list(
		'sound/foley/footsteps/armor/powerarmor (1).ogg',
		'sound/foley/footsteps/armor/powerarmor (2).ogg',
		'sound/foley/footsteps/armor/powerarmor (3).ogg',
	)

/datum/sound_effect/watch_boot_step
	file_paths = list(
		'sound/foley/footsteps/armor/heavy-footstep (1).ogg',
		'sound/foley/footsteps/armor/heavy-footstep (2).ogg',
		'sound/foley/footsteps/armor/heavy-footstep (3).ogg',
		'sound/foley/footsteps/armor/heavy-footstep (4).ogg',
		'sound/foley/footsteps/armor/heavy-footstep (5).ogg',
	)

/datum/sound_effect/evil_boot_step
	file_paths = list(
		'sound/foley/footsteps/armor/evilassfootstep1.ogg',
		'sound/foley/footsteps/armor/evilassfootstep2.ogg',
		'sound/foley/footsteps/armor/evilassfootstep3.ogg',
		'sound/foley/footsteps/armor/evilassfootstep4.ogg',
		'sound/foley/footsteps/armor/evilassfootstep5.ogg',
		'sound/foley/footsteps/armor/evilassfootstep6.ogg',
	)
/datum/sound_effect/cat_purr
	file_paths = list(
		'sound/vo/cat/cat_purr1.ogg',
		'sound/vo/cat/cat_purr2.ogg',
		'sound/vo/cat/cat_purr3.ogg',
		'sound/vo/cat/cat_purr4.ogg',
	)

/datum/sound_effect/egg_hatching
	file_paths = list(
		'sound/foley/egg_hatching/egghatching1.ogg',
		'sound/foley/egg_hatching/egghatching2.ogg',
		'sound/foley/egg_hatching/egghatching3.ogg',
	)

/datum/sound_effect/default_fish_slap
	file_paths = list(
		'sound/mobs/non-humanoids/fish/fish_slap1.ogg',
	)

/datum/sound_effect/alt_fish_slap
	file_paths = list(
		'sound/mobs/non-humanoids/fish/fish_slap2.ogg',
	)

/datum/sound_effect/reel
	file_paths = list(
		'sound/items/reel/reel1.ogg',
		'sound/items/reel/reel2.ogg',
		'sound/items/reel/reel3.ogg',
		'sound/items/reel/reel4.ogg',
		'sound/items/reel/reel5.ogg',
	)

/datum/sound_effect/stone_wallhit
	file_paths = list(
		'sound/combat/hits/onstone/wallhit.ogg',
		'sound/combat/hits/onstone/wallhit2.ogg',
		'sound/combat/hits/onstone/wallhit3.ogg'
	)
