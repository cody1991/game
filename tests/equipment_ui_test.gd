extends SceneTree

func _initialize() -> void: call_deferred("run_tests")
func mouse(game, button, pos):
	var event := InputEventMouseButton.new()
	event.button_index = button
	event.pressed = true
	event.position = pos
	game._input(event)
func run_tests() -> void:
	var game = load("res://tests/equipment_ui_actor.gd").new()
	root.add_child(game)
	await process_frame
	game.set_process(false)
	game.equipment = game.EquipmentModel.new()
	var weapon = {"id":"one", "name":"短杖", "slot":"weapon", "level":1, "quality":0, "stats":{"attack":1}}
	var helm = {"id":"two", "name":"旅人帽", "slot":"head", "level":1, "quality":1, "stats":{"health":2, "attack":1}}
	game.equipment.inventory = [weapon, helm]
	game.open_equipment("shop")
	mouse(game, MOUSE_BUTTON_LEFT, Vector2(450, 120))
	assert(game.equipment_filter_open, "filter opens")
	mouse(game, MOUSE_BUTTON_LEFT, game.equipment_filter_option_rect(2).get_center())
	assert(game.equipment_filter == 1 and game.equipment_visible_indices().size() == 1, "head filter")
	mouse(game, MOUSE_BUTTON_RIGHT, game.inventory_cell_rect(0).get_center())
	assert(game.equipment.equipped_item(game.HEROES[0].name, "head").id == "two", "right click equips filtered item")
	game.hero_index = 1
	mouse(game, MOUSE_BUTTON_RIGHT, game.inventory_cell_rect(0).get_center())
	assert(game.equipment.equipped_by("two") == game.HEROES[0].name and game.transfer_pending == "two", "transfer requires confirmation")
	mouse(game, MOUSE_BUTTON_RIGHT, game.inventory_cell_rect(0).get_center())
	assert(game.equipment.equipped_by("two") == game.HEROES[1].name, "second right click transfers")
	game.equipment_filter = -1
	mouse(game, MOUSE_BUTTON_RIGHT, game.inventory_cell_rect(1).get_center())
	assert(game.equipment.equipped_item(game.HEROES[1].name, "weapon").id == "one", "right click equips correct visible item")
	game.equipment_filter_open = true
	game.close_equipment()
	game.open_equipment("shop")
	assert(not game.equipment_filter_open, "dropdown resets on reopen")
	print("PASS: equipment filter, right click equip and transfer confirmation")
	game.queue_free()
	await process_frame
	quit()
