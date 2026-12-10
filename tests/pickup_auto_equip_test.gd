extends SceneTree
func _initialize() -> void: call_deferred("run_tests")
func item(id: String, slot: String, stats: Dictionary) -> Dictionary:
	return {"id": id, "name": id, "slot": slot, "level": 1, "quality": 0, "stats": stats, "upgrade": 0}
func run_tests() -> void:
	var game = load("res://tests/equipment_ui_actor.gd").new()
	root.add_child(game)
	await process_frame
	game.set_process(false)
	game.start_run()
	game.equipment = game.EquipmentModel.new()
	var other := item("other", "head", {"health": 9})
	game.equipment.inventory.append(other)
	game.equipment.equip(game.HEROES[1].name, other)
	var picked := item("new", "head", {"health": 2})
	game.gear_drops = [{"pos": game.player, "item": picked}]
	game.hp = 4
	game.save_should_succeed = false
	game.collect_equipment()
	assert(game.gear_drops.size() == 1 and game.equipment.inventory.size() == 1 and game.hp == 4, "failed save rolls back pickup and equipment")
	game.save_should_succeed = true
	game.collect_equipment()
	assert(game.gear_drops.is_empty() and game.equipment.equipped_item(game.HEROES[0].name, "head").id == "new")
	assert(game.hp == 6 and game.equipment.equipped_by("other") == game.HEROES[1].name, "health adjusts and other hero keeps gear")
	var weaker := item("weak", "head", {"health": 1})
	game.gear_drops = [{"pos": game.player, "item": weaker}]
	game.collect_equipment()
	assert(game.equipment.equipped_item(game.HEROES[0].name, "head").id == "new", "weaker drop is kept but does not replace equipment")
	print("PASS: pickup auto-equip, rollback and character isolation")
	game.queue_free()
	await process_frame
	quit()
