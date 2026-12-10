extends SceneTree
func _initialize() -> void: call_deferred("run_tests")
func click(game, rect: Rect2) -> void:
	var event := InputEventMouseButton.new()
	event.button_index = MOUSE_BUTTON_LEFT
	event.pressed = true
	event.position = rect.get_center()
	game._input(event)
func key(game, code: Key) -> void:
	var event := InputEventKey.new()
	event.pressed = true
	event.keycode = code
	game._input(event)
func run_tests() -> void:
	var game = load("res://tests/equipment_ui_actor.gd").new()
	root.add_child(game)
	await process_frame
	game.set_process(false)
	game.hero_index = 3
	assert(not game.lore_entry_rect().intersects(game.equipment_entry_rect()))
	click(game, game.lore_entry_rect())
	assert(game.shop_screen == "lore" and game.lore_page == 0)
	for part in [game.WORLD_LORE.slice(0, 2), game.WORLD_LORE.slice(2, 4)]:
		var y := 246.0
		for paragraph in part:
			y += 23.0 * game.lore_lines(paragraph, 510, 15).size() + 12.0
		assert(y < 503.0, "world story must fit above navigation")
	click(game, game.lore_next_rect())
	assert(game.lore_page == 1)
	assert(game.HERO_BIOGRAPHIES.size() == game.HEROES.size())
	for i in range(game.HEROES.size()):
		click(game, game.lore_next_rect())
		assert(game.lore_page == i + 2)
		assert(not game.HERO_BIOGRAPHIES[i].is_empty())
		assert(246 + 23 * game.lore_lines(game.HERO_BIOGRAPHIES[i], 510, 15).size() < 503)
	click(game, game.lore_next_rect())
	assert(game.lore_page == game.HEROES.size() + 1)
	key(game, KEY_LEFT)
	assert(game.lore_page == game.HEROES.size())
	key(game, KEY_RIGHT)
	assert(game.lore_page == game.HEROES.size() + 1)
	key(game, KEY_ESCAPE)
	assert(game.shop_screen == "roster" and game.hero_index == 3)
	print("PASS: lore entry, content, pagination and return")
	game.queue_free()
	await process_frame
	quit()
