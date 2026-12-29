/datum/unit_test/environmental_group/Run()
	var/turf/open/origin = run_loc_floor_bottom_left
	var/turf/open/east = get_step(origin, EAST)
	var/obj/effect/abstract/liquid_turf/source = origin.add_liquid(/datum/reagent/water, 100)
	TEST_ASSERT_NOTNULL(source, "Could not create pool")
	source.send_wave(east, 20)
	TEST_ASSERT_NOTNULL(east.liquids, "Wave did not reach the adjacent tile")
	TEST_ASSERT_EQUAL(source.reagents.total_volume, 80, "Wave must debit the source")
	TEST_ASSERT_EQUAL(east.liquids.reagents.total_volume, 20, "Wave must credit the receiver")
	TEST_ASSERT_EQUAL(source.group, east.liquids.group, "Connected pools should share a scheduler")
	TEST_ASSERT_NOTEQUAL(source.reagents, east.liquids.reagents, "Connected pools must retain local chemistry")
	var/datum/environmental_group/pools = source.group
	qdel(source)
	qdel(east.liquids)
	TEST_ASSERT(QDELETED(pools), "The empty pool group should retire")

	origin.pollute_turf(/datum/pollutant/smoke, 20)
	east.pollute_turf(/datum/pollutant/fragrance/rose, 20)
	var/obj/effect/abstract/pollution/haze = origin.pollution.managed_overlay
	TEST_ASSERT_NOTNULL(haze, "Low-density smoke should be visible")
	origin.pollution.process_cell()
	TEST_ASSERT_EQUAL(origin.pollution.managed_overlay, haze, "Density changes should animate the existing haze")
	TEST_ASSERT_EQUAL(east.pollution.pollutants[/datum/pollutant/smoke], 10, "Equal-density clouds should exchange species")
	TEST_ASSERT_EQUAL(origin.pollution.pollutants[/datum/pollutant/fragrance/rose], 10, "Mixing should conserve each species")
	qdel(origin.pollution)
	qdel(east.pollution)

/datum/unit_test/environmental_group/spread/Run()
	var/turf/open/origin = run_loc_floor_bottom_left
	var/turf/open/east = get_step(origin, EAST)
	var/turf/open/beyond = get_step(east, EAST)
	// Simulate an unvisited tile with only the reverse link from its neighbor.
	east.atmos_adjacent_turfs = list()
	origin.ImmediateCalculateAdjacentTurfs()
	var/obj/effect/abstract/liquid_turf/pool = origin.add_liquid(/datum/reagent/water, 1200)
	pool.group.process(0.2)
	TEST_ASSERT_NOTNULL(east.liquids, "First flow pass should reach the neighboring floor")
	TEST_ASSERT(east.atmos_adjacent_turfs[beyond], "The new pool must discover the next floor")
	east.liquids.received_wave = -1
	east.liquids.group.process(0.2)
	TEST_ASSERT_NOTNULL(beyond.liquids, "Water should flow past the first ring")
	for(var/turf/open/tile in range(2, origin))
		if(tile.liquids)
			qdel(tile.liquids)
