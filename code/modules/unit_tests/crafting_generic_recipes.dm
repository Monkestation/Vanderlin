/datum/unit_test/crafting_generic_recipes/Run()
	var/list/fails = list()

	for(var/datum/container_craft/recipe as anything in subtypesof(/datum/container_craft))
		if(recipe::abstract_type)
			continue
		var/datum/container_craft/mommy = recipe::abstract_type
		if(recipe::name == mommy::name)
			fails += "[recipe]"

	for(var/datum/orderless_slapcraft/recipe as anything in subtypesof(/datum/orderless_slapcraft))
		if(recipe::abstract_type)
			continue
		var/datum/orderless_slapcraft/mommy = recipe::abstract_type
		if(recipe::name == mommy::name)
			fails += "[recipe]"

	for(var/datum/repeatable_crafting_recipe/recipe as anything in subtypesof(/datum/repeatable_crafting_recipe))
		if(recipe::abstract_type)
			continue
		var/datum/repeatable_crafting_recipe/mommy = recipe::abstract_type
		if(recipe::name == mommy::name)
			fails += "[recipe]"

	for(var/datum/anvil_recipe/recipe as anything in subtypesof(/datum/anvil_recipe))
		if(recipe::abstract_type)
			continue
		var/datum/anvil_recipe/mommy = recipe::abstract_type
		if(recipe::name == mommy::name)
			fails += "[recipe]"

	for(var/datum/arcyne_crafting_recipe/recipe as anything in subtypesof(/datum/arcyne_crafting_recipe))
		if(recipe::abstract_type)
			continue
		var/datum/arcyne_crafting_recipe/mommy = recipe::abstract_type
		if(recipe::name == mommy::name)
			fails += "[recipe]"



	if(fails.len)
		TEST_FAIL("The following recipes have the same name as their abstract type which is most likely an error: [jointext(fails, ", ")]")
