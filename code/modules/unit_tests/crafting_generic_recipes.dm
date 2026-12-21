/datum/unit_test/crafting_generic_recipes/Run()
	var/list/fails = list()
	for(var/datum/container_craft/recipe as anything in subtypesof(/datum/container_craft))
		if(recipe::abstract_type)
			continue
		if(recipe::name == recipe::abstract_type::name)
			fails += "[recipe]"

	for(var/datum/orderless_slapcraft/recipe as anything in subtypesof(/datum/orderless_slapcraft))
		if(recipe.abstract_type)
			continue
		if(recipe::name == recipe::abstract_type::name)
			fails += "[recipe]"

	for(var/datum/repeatable_crafting_recipe/recipe as anything in subtypesof(/datum/repeatable_crafting_recipe))
		if(recipe::abstract_type)
			continue
		if(recipe::name == recipe::abstract_type::name)
			fails += "[recipe]"

	if(fails.len)
		TEST_FAIL("The following recipes have the same name as their abstract type which is most likely an error: [jointext(fails, ", ")]")
