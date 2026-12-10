extends SceneTree
func _initialize() -> void: call_deferred("run_tests")
func item(id: String, slot: String, stats: Dictionary, quality := 0, level := 1) -> Dictionary:
	return {"id":id, "name":id, "slot":slot, "level":level, "quality":quality, "stats":stats, "upgrade":0, "locked":false}
func click(game, pos):
	var event := InputEventMouseButton.new()
	event.button_index = MOUSE_BUTTON_LEFT
	event.pressed = true
	event.position = pos
	game._input(event)
func run_tests() -> void:
	var game = load("res://tests/equipment_ui_actor.gd").new()
	root.add_child(game)
	await process_frame
	game.set_process(false)
	game.equipment = game.EquipmentModel.new()
	var weak = item("weak", "weapon", {"attack":1}, 2, 10)
	var strong = item("strong", "weapon", {"attack":3}, 0, 1)
	var other = item("other", "weapon", {"attack":99})
	var hat = item("hat", "head", {"health":2})
	var boots = item("boots", "feet", {"pickup":8})
	game.equipment.inventory = [weak, strong, other, hat, boots]
	var hero: String = game.HEROES[0].name
	var other_hero: String = game.HEROES[1].name
	game.equipment.equip(hero, weak)
	game.equipment.equip(other_hero, other)
	game.open_equipment("paused")
	game.hp = 4
	game.save_should_succeed = false
	click(game, game.auto_equip_rect().get_center())
	assert(game.equipment.equipped_item(hero, "weapon").id == "weak" and game.equipment.equipped_item(hero, "head").is_empty(), "failed save rolls back all slots")
	assert(game.hp == 4 and game.equipment.equipped_by("other") == other_hero, "failed save preserves hp and other character")
	game.save_should_succeed = true
	click(game, game.auto_equip_rect().get_center())
	assert(game.equipment.equipped_item(hero, "weapon").id == "strong", "attributes outrank quality and level")
	assert(game.equipment.equipped_item(hero, "head").id == "hat" and game.equipment.equipped_item(hero, "feet").id == "boots", "recommend across slots")
	assert(game.equipment.equipped_by("other") == other_hero, "other hero equipment is excluded")
	assert(game.hp == 6 and game.max_health() == 8, "health adjusts with maximum while paused")
	click(game, game.auto_equip_rect().get_center())
	assert(game.notice == "已穿戴推荐装备", "second click does not reshuffle")
	var tied = item("tie", "weapon", {"attack":3}, 2, 10)
	game.equipment.inventory.append(tied)
	assert(game.equipment.recommend_items(hero).weapon.id == "strong", "equal scores keep worn item")
	print("PASS: recommended equipment, isolation, rollback and paused health")
	game.queue_free()
	await process_frame
	quit()
