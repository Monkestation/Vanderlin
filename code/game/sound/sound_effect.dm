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

/datum/sound_effect/genchop
	file_paths = list(
		'sound/combat/hits/bladed/genchop (1).ogg',
		'sound/combat/hits/bladed/genchop (2).ogg',
		'sound/combat/hits/bladed/genchop (3).ogg',
	)

/datum/sound_effect/genstab
	file_paths = list(
		'sound/combat/hits/bladed/genstab (1).ogg',
		'sound/combat/hits/bladed/genstab (2).ogg',
		'sound/combat/hits/bladed/genstab (3).ogg',
	)

/datum/sound_effect/genpick
	file_paths = list(
		'sound/combat/hits/pick/genpick (1).ogg',
		'sound/combat/hits/pick/genpick (2).ogg',
	)

/datum/sound_effect/genchop_genslash
	file_paths = list(
		'sound/combat/hits/bladed/genchop (1).ogg',
		'sound/combat/hits/bladed/genchop (2).ogg',
		'sound/combat/hits/bladed/genchop (3).ogg',
		'sound/combat/hits/bladed/genslash (1).ogg',
		'sound/combat/hits/bladed/genslash (2).ogg',
		'sound/combat/hits/bladed/genslash (3).ogg',
	)

/datum/sound_effect/bluntsmall
	file_paths = list(
		'sound/combat/hits/blunt/bluntsmall (1).ogg',
		'sound/combat/hits/blunt/bluntsmall (2).ogg',
	)

/datum/sound_effect/metalblunt
	file_paths = list(
		'sound/combat/hits/blunt/metalblunt (1).ogg',
		'sound/combat/hits/blunt/metalblunt (2).ogg',
		'sound/combat/hits/blunt/metalblunt (3).ogg',
	)

/datum/sound_effect/woodblunt
	file_paths = list(
		'sound/combat/hits/blunt/woodblunt (1).ogg',
		'sound/combat/hits/blunt/woodblunt (2).ogg',
	)

/datum/sound_effect/shovelhit
	file_paths = list(
		'sound/combat/hits/blunt/shovel_hit.ogg',
		'sound/combat/hits/blunt/shovel_hit2.ogg',
		'sound/combat/hits/blunt/shovel_hit3.ogg',
	)

/datum/sound_effect/flailhit
	file_paths = list(
		'sound/combat/hits/blunt/flailhit.ogg',
	)

/datum/sound_effect/daze_hit
	file_paths = list(
		'sound/combat/hits/blunt/daze_hit.ogg',
	)

/datum/sound_effect/brick
	file_paths = list(
		'sound/combat/hits/blunt/brick.ogg',
	)

/datum/sound_effect/swing_hit
	file_paths = list(
		"swing_hit",
	)

/datum/sound_effect/shovel_hit
	file_paths = list(
		'sound/combat/hits/blunt/shovel_hit3.ogg',
	)

/datum/sound_effect/shieldbash_wood
	file_paths = list(
		'sound/combat/shieldbash_wood.ogg',
	)

/datum/sound_effect/shieldbash_metal
	file_paths = list(
		'sound/combat/shieldbash_metal.ogg',
	)

/datum/sound_effect/stunmace_hit
	file_paths = list(
		'sound/items/stunmace_hit (1).ogg',
		'sound/items/stunmace_hit (2).ogg',
	)

/datum/sound_effect/beartrap
	file_paths = list(
		'sound/items/beartrap2.ogg',
	)

/datum/sound_effect/chainslash
	file_paths = list(
		'sound/combat/hits/armor/chain_slashed (1).ogg',
		'sound/combat/hits/armor/chain_slashed (2).ogg',
		'sound/combat/hits/armor/chain_slashed (3).ogg',
	)

/datum/sound_effect/metalshield_parry
	file_paths = list(
		'sound/combat/parry/shield/metalshield (1).ogg',
		'sound/combat/parry/shield/metalshield (2).ogg',
		'sound/combat/parry/shield/metalshield (3).ogg',
	)

/datum/sound_effect/towershield_parry

	file_paths = list(
		'sound/combat/parry/shield/towershield (1).ogg',
		'sound/combat/parry/shield/towershield (2).ogg',
		'sound/combat/parry/shield/towershield (3).ogg',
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

/datum/sound_effect/stone_wallhit_short
	file_paths = list(
		'sound/combat/hits/onstone/wallhit.ogg',
		'sound/combat/hits/onstone/wallhit2.ogg'
	)

/datum/sound_effect/metalimpact
	file_paths = list(
		'sound/combat/hits/onmetal/metalimpact (1).ogg',
		'sound/combat/hits/onmetal/metalimpact (2).ogg'
	)

/datum/sound_effect/grille
	file_paths = list(
		'sound/combat/hits/onmetal/grille (1).ogg',
		'sound/combat/hits/onmetal/grille (2).ogg',
		'sound/combat/hits/onmetal/grille (3).ogg'
	)

/datum/sound_effect/fencehit
	file_paths = list(
		'sound/combat/hits/onwood/fence_hit1.ogg',
		'sound/combat/hits/onwood/fence_hit2.ogg',
		'sound/combat/hits/onwood/fence_hit3.ogg'
	)

/datum/sound_effect/rockhit
	file_paths = list(
		'sound/combat/hits/onrock/onrock (1).ogg',
		'sound/combat/hits/onrock/onrock (2).ogg',
		'sound/combat/hits/onrock/onrock (3).ogg',
		'sound/combat/hits/onrock/onrock (4).ogg'
	)

/datum/sound_effect/pipewall
	file_paths = list(
		'sound/combat/hits/onmetal/attackpipewall (1).ogg',
		'sound/combat/hits/onmetal/attackpipewall (2).ogg'
	)

/datum/sound_effect/plantpain
	file_paths = list(
		'sound/vo/mobs/plant/pain (1).ogg',
		'sound/vo/mobs/plant/pain (2).ogg',
		'sound/vo/mobs/plant/pain (3).ogg',
		'sound/vo/mobs/plant/pain (4).ogg'
	)

/datum/sound_effect/sheet
	file_paths = list(
		'sound/combat/hits/onmetal/sheet (1).ogg',
		'sound/combat/hits/onmetal/sheet (2).ogg'
	)

/datum/sound_effect/bigboom
	file_paths = list(
		'sound/misc/explode/explosionclose (1).ogg',
		'sound/misc/explode/explosionclose (2).ogg',
		'sound/misc/explode/explosionclose (3).ogg',
	)

/datum/sound_effect/explosion
	file_paths = list(
		'sound/misc/explode/explosion.ogg',
	)

/datum/sound_effect/meteor
	file_paths = list(
		'sound/misc/explode/meteor.ogg',
	)

/datum/sound_effect/match
	file_paths = list(
		'sound/items/match.ogg',
	)

/datum/sound_effect/pillpop
	file_paths = list(
		'sound/foley/industrial/pneumaticpop.ogg',
		'sound/foley/industrial/pneumaticpop2.ogg',
	)

/datum/sound_effect/pleonexiaphase
	file_paths = list(
		'sound/effects/pleonexiaphase.ogg',
	)

/datum/sound_effect/pageturn
	file_paths = list(
		'sound/items/book_page.ogg',
	)

/datum/sound_effect/disappear_sound
	file_paths = list(
		'sound/effects/vampire/conceal.ogg',
	)

/datum/sound_effect/tableslam
	file_paths = list(
		'sound/combat/hits/onwood/woodimpact (1).ogg',
		'sound/combat/hits/onwood/woodimpact (2).ogg',
	)

/datum/sound_effect/tableheadsmash
	file_paths = list(
		'sound/combat/ground_smash1.ogg',
		'sound/combat/ground_smash2.ogg',
	)

/datum/sound_effect/visor
	file_paths = list(
		'sound/items/visor.ogg',
	)

/datum/sound_effect/cloth_pickup
	file_paths = list(
		'sound/items/cloth/cloth_pickup1.ogg',
		'sound/items/cloth/cloth_pickup2.ogg',
		'sound/items/cloth/cloth_pickup3.ogg',
		'sound/items/cloth/cloth_pickup4.ogg',
	)

/datum/sound_effect/cloth_drop
	file_paths = list(
		'sound/items/cloth/cloth_drop1.ogg',
		'sound/items/cloth/cloth_drop2.ogg',
		'sound/items/cloth/cloth_drop3.ogg',
		'sound/items/cloth/cloth_drop4.ogg',
	)

/datum/sound_effect/cloth_rip
	file_paths = list(
		'sound/items/cloth/rip1.ogg',
		'sound/items/cloth/rip2.ogg',
		'sound/items/cloth/rip3.ogg',
		'sound/items/cloth/rip4.ogg',
	)

/datum/sound_effect/writing_pen
	file_paths = list(
		'sound/effects/writing_pen/writing_pen1.ogg',
		'sound/effects/writing_pen/writing_pen2.ogg',
		'sound/effects/writing_pen/writing_pen3.ogg',
		'sound/effects/writing_pen/writing_pen4.ogg',
		'sound/effects/writing_pen/writing_pen5.ogg',
		'sound/effects/writing_pen/writing_pen6.ogg',
		'sound/effects/writing_pen/writing_pen7.ogg',
	)

/datum/sound_effect/stone_drop
	file_paths = list(
		'sound/items/ore/stone_drop1.ogg',
		'sound/items/ore/stone_drop2.ogg',
		'sound/items/ore/stone_drop3.ogg',
	)

/datum/sound_effect/stone_pickup
	file_paths = list(
		'sound/items/ore/stone_pick_up1.ogg',
		'sound/items/ore/stone_pick_up2.ogg',
	)

/datum/sound_effect/bandage_begin
	file_paths = list(
		'sound/items/bandage/bandage_begin1.ogg',
		'sound/items/bandage/bandage_begin2.ogg',
		'sound/items/bandage/bandage_begin3.ogg',
		'sound/items/bandage/bandage_begin4.ogg',
	)

/datum/sound_effect/bandage_end
	file_paths = list(
		'sound/items/bandage/bandage_end1.ogg',
		'sound/items/bandage/bandage_end2.ogg',
		'sound/items/bandage/bandage_end3.ogg',
		'sound/items/bandage/bandage_end4.ogg',
	)
