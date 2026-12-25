/// Crafting recipes that should be viewable at anything. The bare necessities for wilderness survival

/datum/repeatable_crafting_recipe/survival
	abstract_type = /datum/repeatable_crafting_recipe/survival
	category = "Survival"
	subtypes_allowed = TRUE
	craftdiff = 0

/datum/repeatable_crafting_recipe/survival/cloth
	name = "cloth"
	requirements = list(
		/obj/item/natural/fibers = 2
	)
	tool_usage = list(
		/obj/item/needle = list("starts to sew", "start to sew")
	)

	starting_atom = /obj/item/needle
	attacked_atom = /obj/item/natural/fibers
	skillcraft = /datum/attribute/skill/misc/sewing
	output = /obj/item/natural/cloth

/datum/repeatable_crafting_recipe/survival/splint
	name = "improvised splint"
	requirements = list(
		/obj/item/natural/cloth = 2,
		/obj/item/grown/log/tree/stick = 1,
	)

	starting_atom = /obj/item/natural/cloth
	attacked_atom = /obj/item/grown/log/tree/stick
	allow_inverse_start = TRUE
	output = /obj/item/splint

/datum/repeatable_crafting_recipe/survival/tourniquet
	name = "improvised tourniquet"
	requirements = list(
		/obj/item/natural/cloth = 1,
		/obj/item/grown/log/tree/stick = 1,
	)

	starting_atom = /obj/item/natural/cloth
	attacked_atom = /obj/item/grown/log/tree/stick
	allow_inverse_start = TRUE
	output = /obj/item/tourniquet

/datum/repeatable_crafting_recipe/survival/thorn_needle
	name = "thorn needle"
	requirements = list(
		/obj/item/natural/fibers = 1,
		/obj/item/natural/thorn = 1,
	)

	starting_atom = /obj/item/natural/fibers
	attacked_atom = /obj/item/natural/thorn
	allow_inverse_start = TRUE
	output = /obj/item/needle/thorn

/datum/repeatable_crafting_recipe/survival/rope
	name = "rope"
	requirements = list(
		/obj/item/natural/fibers = 3
	)

	starting_atom = /obj/item/natural/fibers
	attacked_atom = /obj/item/natural/fibers
	output = /obj/item/rope
	crafting_message = "starts to braid some fibers"

/datum/repeatable_crafting_recipe/survival/net
	name = "rope net"
	requirements = list(
		/obj/item/rope = 2
	)

	starting_atom = /obj/item/rope
	attacked_atom = /obj/item/rope
	output = /obj/item/rope/net
	crafting_message = "starts to braid some rope"
	skillcraft = /datum/attribute/skill/craft/traps
	craftdiff = 1
	subtypes_allowed = FALSE

/datum/repeatable_crafting_recipe/survival/woodenbucket
	name = "wooden bucket"
	requirements = list(
		/obj/item/grown/log/tree/small = 1,
	)
	tool_usage = list(
		/obj/item/weapon/knife = list(span_notice("starts to whittle"), span_notice("start to whittle"), 'sound/items/wood_sharpen.ogg'),
	)
	attacked_atom = /obj/item/grown/log/tree/small
	starting_atom = /obj/item/weapon/knife
	output = /obj/item/reagent_containers/glass/bucket/wooden
	craft_time = 5 SECONDS

/datum/repeatable_crafting_recipe/survival/torch
	name = "torch"
	requirements = list(
		/obj/item/natural/fibers = 1,
		/obj/item/grown/log/tree/stick = 1,
	)

	starting_atom = /obj/item/natural/fibers
	attacked_atom = /obj/item/grown/log/tree/stick
	allow_inverse_start = TRUE
	output = /obj/item/flashlight/flare/torch

/datum/repeatable_crafting_recipe/survival/stake
	name = "wooden stake"
	requirements = list(
		/obj/item/grown/log/tree/stick= 1,
	)
	tool_usage = list(
		/obj/item/weapon/knife = list(span_notice("starts to whittle"), span_notice("start to whittle"), 'sound/items/wood_sharpen.ogg'),
	)
	attacked_atom = /obj/item/grown/log/tree/stick
	starting_atom = /obj/item/weapon/knife
	output = /obj/item/grown/log/tree/stake

/datum/repeatable_crafting_recipe/survival/wood_hammer
	name = "wooden hammer"
	requirements = list(
		/obj/item/grown/log/tree/small= 1,
	)
	tool_usage = list(
		/obj/item/weapon/knife = list(span_notice("starts to whittle"), span_notice("start to whittle"), 'sound/items/wood_sharpen.ogg'),
	)
	attacked_atom = /obj/item/grown/log/tree/small
	starting_atom = /obj/item/weapon/knife
	output = /obj/item/weapon/hammer/wood
	craft_time = 5 SECONDS

/datum/repeatable_crafting_recipe/survival/fiber_fuse
	name = "fiber fuse"
	requirements = list(
		/obj/item/natural/fibers = 2,
	)
	tool_usage = list(
		/obj/item/weapon/knife = list(span_notice("starts to cut"), span_notice("start to cut"), 'sound/items/sharpen_long1.ogg'),
	)
	attacked_atom = /obj/item/natural/fibers
	starting_atom = /obj/item/weapon/knife
	output = /obj/item/fuse/fiber
	craft_time = 2 SECONDS

/datum/repeatable_crafting_recipe/survival/woodclub
	name = "wood club"
	requirements = list(
		/obj/item/grown/log/tree/small= 1,
		/obj/item/natural/fibers= 1,
	)
	starting_atom = /obj/item/grown/log/tree/small
	attacked_atom = /obj/item/natural/fibers
	allow_inverse_start = TRUE
	output = /obj/item/weapon/mace/woodclub

/datum/repeatable_crafting_recipe/survival/woodstaff
	name = "wood staff"
	requirements = list(
		/obj/item/grown/log/tree/small= 1,
	)
	tool_usage = list(
		/obj/item/weapon/knife = list(span_notice("starts to whittle"), span_notice("start to whittle"), 'sound/items/wood_sharpen.ogg'),
	)
	attacked_atom = /obj/item/grown/log/tree/small
	starting_atom = /obj/item/weapon/knife
	output = /obj/item/weapon/polearm/woodstaff
	output_amount = 2
	required_intent = /datum/intent/dagger/cut
	craft_time = 5 SECONDS

/datum/repeatable_crafting_recipe/survival/stone_axe
	name = "stone axe"
	requirements = list(
		/obj/item/natural/stone = 1,
		/obj/item/grown/log/tree/small = 1,
	)

	attacked_atom = /obj/item/natural/stone
	starting_atom = /obj/item/grown/log/tree/small
	allow_inverse_start = TRUE
	output = /obj/item/weapon/axe/stone

/datum/repeatable_crafting_recipe/survival/stone_knife
	name = "stone knife"
	requirements = list(
		/obj/item/natural/stone = 1,
		/obj/item/grown/log/tree/stick = 1,
	)

	attacked_atom = /obj/item/natural/stone
	starting_atom = /obj/item/grown/log/tree/stick
	allow_inverse_start = TRUE
	output = /obj/item/weapon/knife/stone

/datum/repeatable_crafting_recipe/survival/stone_sword
	name = "stone sword"
	requirements = list (
		/obj/item/natural/rock = 1,
		/obj/item/grown/log/tree/stick = 1,
	)

	starting_atom = /obj/item/weapon/knife
	attacked_atom = /obj/item/natural/rock
	output = /obj/item/weapon/sword/stone

/datum/repeatable_crafting_recipe/survival/stone_hoe
	name = "stone hoe"
	requirements = list(
		/obj/item/natural/stone = 2,
		/obj/item/natural/fibers = 1,
		/obj/item/grown/log/tree/stick = 1,
	)

	attacked_atom = /obj/item/natural/stone
	starting_atom = /obj/item/grown/log/tree/stick
	allow_inverse_start = TRUE
	output = /obj/item/weapon/hoe/stone

/datum/repeatable_crafting_recipe/survival/stone_pick
	name = "stone pick"
	requirements = list(
		/obj/item/natural/stone = 2,
		/obj/item/grown/log/tree/stick = 1,
	)

	attacked_atom = /obj/item/natural/stone
	starting_atom = /obj/item/grown/log/tree/stick
	allow_inverse_start = TRUE
	output = /obj/item/weapon/pick/stone

/datum/repeatable_crafting_recipe/survival/stone_spear
	name = "stone spear"
	requirements = list(
		/obj/item/natural/stone = 1,
		/obj/item/weapon/polearm/woodstaff = 1,
	)

	starting_atom = /obj/item/weapon/polearm/woodstaff
	attacked_atom = /obj/item/natural/stone
	output = /obj/item/weapon/polearm/spear/stone

/datum/repeatable_crafting_recipe/survival/stone_pot
	name = "stone pot"
	requirements = list(
		/obj/item/natural/stone = 2,
	)

	starting_atom = /obj/item/natural/stone
	attacked_atom = /obj/item/natural/stone
	output = /obj/item/reagent_containers/glass/bucket/pot

/datum/repeatable_crafting_recipe/survival/stone_hammer
	name = "stone hammer"
	requirements = list(
		/obj/item/natural/stone = 2,
		/obj/item/grown/log/tree/stick = 1,
	)

	starting_atom = /obj/item/natural/stone
	attacked_atom = /obj/item/grown/log/tree/stick
	output = /obj/item/weapon/hammer/stone

/datum/repeatable_crafting_recipe/survival/stone_hammer/rock
	name = "hammerstone"
	requirements = list(
		/obj/item/natural/stone = 2,
	)

	starting_atom = /obj/item/natural/stone
	attacked_atom = /obj/item/natural/stone
	output = /obj/item/weapon/hammer/stone/rock

/datum/repeatable_crafting_recipe/survival/stone_chisel
	name = "flint chisel"
	requirements = list(
		/obj/item/natural/stone = 2,
	)

	starting_atom = /obj/item/natural/stone
	attacked_atom = /obj/item/natural/stone
	output = /obj/item/weapon/chisel/stone

/datum/repeatable_crafting_recipe/survival/flint
	name = "flint"
	requirements = list(
		/obj/item/natural/stone = 1,
		/obj/item/ingot/iron = 1,
	)
	attacked_atom = /obj/item/natural/stone
	starting_atom  = /obj/item/ingot/iron
	allow_inverse_start = TRUE
	output = /obj/item/flint
	skillcraft = /datum/attribute/skill/craft/engineering

/datum/repeatable_crafting_recipe/survival/bag
	name = "sack"
	requirements = list(
		/obj/item/natural/cloth = 1,
		/obj/item/natural/fibers = 1,
	)
	tool_usage = list(
		/obj/item/needle = list("starts to sew", "start to sew")
	)
	starting_atom = /obj/item/needle
	attacked_atom = /obj/item/natural/cloth
	output = /obj/item/storage/sack
	skillcraft = /datum/attribute/skill/misc/sewing

/datum/repeatable_crafting_recipe/survival/sack_clothing
	name = "head sack"
	requirements = list(
		/obj/item/natural/cloth = 2,
		/obj/item/natural/fibers = 1,
	)
	tool_usage = list(
		/obj/item/needle = list("starts to sew", "start to sew")
	)
	starting_atom = /obj/item/needle
	attacked_atom = /obj/item/natural/cloth
	output = /obj/item/clothing/head/inqarticles/blackbag/civilian
	craftdiff = 1
	skillcraft = /datum/attribute/skill/misc/sewing
	subtypes_allowed = TRUE

/datum/repeatable_crafting_recipe/survival/clay
	name = "clay lump"
	requirements = list(
		/obj/item/natural/clod/dirt= 3,
	)
	reagent_requirements = list(
		/datum/reagent/water = 10
	)
	attacked_atom = /obj/item/natural/clod/dirt
	starting_atom = /obj/item/natural/clod/dirt
	output = /obj/item/natural/clay

/datum/repeatable_crafting_recipe/survival/wicker_basket
	name = "wicker basket"
	requirements = list(
		/obj/item/natural/fibers = 6,
	)
	attacked_atom = /obj/item/natural/fibers
	starting_atom  = /obj/item/natural/fibers
	output = /obj/structure/closet/crate/chest/wicker
	craftdiff = 1

/datum/repeatable_crafting_recipe/survival/wicker_handbasket
	name = "wicker handbasket"
	requirements = list(
		/obj/item/natural/fibers = 3,
	)
	attacked_atom = /obj/item/natural/fibers
	starting_atom  = /obj/item/natural/fibers
	output = /obj/item/storage/handbasket
	craftdiff = 1

/datum/repeatable_crafting_recipe/survival/bone_spear
	name = "bone spear"
	requirements = list(
		/obj/item/weapon/polearm/woodstaff = 1,
		/obj/item/alch/bone= 2,
		/obj/item/natural/fibers/sinew = 1,
	)
	attacked_atom = /obj/item/weapon/polearm/woodstaff
	starting_atom = /obj/item/natural/fibers/sinew
	output = /obj/item/weapon/polearm/spear/bonespear
	craftdiff = 2

/datum/repeatable_crafting_recipe/survival/tbone_spear
	name = "troll-horn bone spear"
	requirements = list(
		/obj/item/weapon/polearm/spear/bonespear = 1,
		/obj/item/alch/horn = 1,
		/obj/item/natural/fibers/sinew = 1,
	)
	attacked_atom = /obj/item/weapon/polearm/spear/bonespear
	starting_atom = /obj/item/natural/fibers/sinew
	output = /obj/item/weapon/polearm/spear/trollbonespear
	craftdiff = 2

/datum/repeatable_crafting_recipe/survival/bone_axe
	name = "bone axe"
	requirements = list(
		/obj/item/grown/log/tree/small = 1,
		/obj/item/alch/bone= 2,
		/obj/item/natural/fibers/sinew = 1,
	)
	attacked_atom = /obj/item/grown/log/tree/small
	starting_atom= /obj/item/natural/fibers/sinew
	allow_inverse_start = TRUE
	output = /obj/item/weapon/axe/boneaxe
	craftdiff = 2

/datum/repeatable_crafting_recipe/survival/tbone_axe
	name = "troll-horn bone axe"
	requirements = list(
		/obj/item/weapon/axe/boneaxe = 1,
		/obj/item/alch/horn = 1,
		/obj/item/natural/fibers/sinew = 1,
	)
	attacked_atom = /obj/item/weapon/axe/boneaxe
	starting_atom= /obj/item/natural/fibers/sinew
	allow_inverse_start = TRUE
	output = /obj/item/weapon/axe/trollboneaxe
	craftdiff = 2

/datum/repeatable_crafting_recipe/bspear
	name = "2x Bone Javelins"
	requirements = list(
		/obj/item/alch/bone = 1,
		/obj/item/grown/log/tree/small = 1,
		/obj/item/natural/fibers/sinew =1,
	)
	attacked_atom = /obj/item/grown/log/tree/small
	starting_atom = /obj/item/alch/bone
	allow_inverse_start = TRUE
	output = /obj/item/weapon/polearm/spear/bone
	output_amount = 2
	craftdiff = 2

/datum/repeatable_crafting_recipe/tbspear
	name = "2x troll-horn Bone Javelins"
	requirements = list(
		/obj/item/weapon/polearm/spear/bone = 1,
		/obj/item/alch/horn = 1,
		/obj/item/natural/fibers/sinew =1,
	)
	attacked_atom = /obj/item/weapon/polearm/spear/bone
	starting_atom = /obj/item/natural/fibers/sinew
	allow_inverse_start = TRUE
	output = /obj/item/weapon/polearm/spear/trollbone
	output_amount = 2
	craftdiff = 2

/datum/repeatable_crafting_recipe/survival/claybrick
	name = "raw claybrick"
	requirements = list(
		/obj/item/natural/clay = 1
	)
	tool_usage = list(
		/obj/item/grown/log = list("starts to mold", "start to mold")
	)

	starting_atom = /obj/item/grown/log
	attacked_atom = /obj/item/natural/clay
	skillcraft = /datum/attribute/skill/craft/masonry
	output = /obj/item/natural/raw_brick

/datum/repeatable_crafting_recipe/survival/mushmound
	name = "mushroom mound"
	requirements = list(
		/obj/item/natural/chaff = 2,
		/obj/item/natural/poo = 2,
	)
	attacked_atom = /obj/item/natural/poo
	starting_atom = /obj/item/natural/chaff
	output = /obj/structure/soil/mushmound
	craftdiff = 0
