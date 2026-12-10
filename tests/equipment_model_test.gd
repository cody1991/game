extends SceneTree

const Model := preload("res://scripts/equipment.gd")

func _initialize() -> void:
	var model := Model.new()
	var rng := RandomNumberGenerator.new()
	rng.seed = 42
	for kind in ["normal", "mini", "boss"]:
		for i in range(40):
			var item: Dictionary = model.generate(rng, 150.0, kind)
			assert(item.level == 3)
			assert(Model.SLOTS.has(item.slot))
			assert(item.stats.has(Model.MAIN_STATS[item.slot]))
			assert(item.stats.size() == int(item.quality) + 1)
			model.inventory.append(item)
	var first: Dictionary = model.inventory[0]
	model.equip("岚灯", first)
	assert(model.equipped_by(first.id) == "岚灯")
	model.equip("森果", first)
	assert(model.equipped_by(first.id) == "森果")
	assert(model.equipped_item("岚灯", first.slot).is_empty())
	var saved: Dictionary = model.serialize().duplicate(true)
	assert(Model.valid_save(saved))
	var restored := Model.new()
	restored.restore(saved)
	assert(restored.inventory.size() == 120)
	assert(restored.equipped_by(first.id) == "森果")
	assert(restored.next_id == model.next_id)
	var corrupted: Dictionary = saved.duplicate(true)
	corrupted.inventory.append(corrupted.inventory[0].duplicate(true))
	assert(not Model.valid_save(corrupted))
	print("PASS: equipment generation, transfer, save validation and restoration")
	quit()
