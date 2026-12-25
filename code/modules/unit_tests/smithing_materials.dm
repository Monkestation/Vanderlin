/// Check if smelting material matches input ingot for items
/datum/unit_test/smithing_materials/Run()
	for(var/datum/anvil_recipe/recipe as anything in subtypesof(/datum/anvil_recipe))
		var/obj/item/ingot/bar_type = recipe::required_material
		if(!ispath(bar_type))
			continue
		var/obj/item/created_item = recipe::created_item
		if(created_item::misc_flags & SMELTING_TEST_EXCLUDE)
			continue
		var/datum/material/item_material = created_item::melting_material
		var/obj/item/ingot/smelt_result = created_item::smeltresult
		if(recipe::output_amount > 1 && ispath(bar_type, /obj/item/ingot))
			var/yield_per_item = item_material ? created_item::melt_amount : 0
			if(ispath(smelt_result, /obj/item/ingot))
				yield_per_item = max(yield_per_item, smelt_result::melt_amount)
			var/batch_yield = yield_per_item * recipe::output_amount
			var/datum/anvil_recipe/instance = new recipe()
			var/input_amount = bar_type::melt_amount * (1 + instance.additional_items?[bar_type])
			qdel(instance)
			if(batch_yield > input_amount)
				TEST_FAIL("[recipe] returns [batch_yield] units from [input_amount] units of [bar_type].")
		if(!item_material)
			// This is because some things like spears don't give anything back intentionally
			continue
		var/datum/material/bar_material = bar_type::melting_material
		if(!ispath(item_material, bar_material))
			TEST_FAIL("[created_item] melting material [item_material] does not match input ingot material [bar_material].")
		if(!ispath(smelt_result))
			continue
		if(!ispath(smelt_result, bar_type))
			TEST_FAIL("[created_item] melting ingot [smelt_result] does not match input ingot [bar_type].")
