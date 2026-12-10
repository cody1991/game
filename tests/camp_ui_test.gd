extends SceneTree
func _initialize() -> void: call_deferred("run_tests")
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
	for i in range(game.HEROES_PER_PAGE):
		var rect: Rect2 = game.hero_rect(i)
		assert(not rect.intersects(game.equipment_entry_rect()) and not rect.intersects(game.lore_entry_rect()), "hero and actions must not overlap")
		click(game, rect.get_center())
		assert(game.hero_index == i, "character selection")
		var story: String = game.HEROES[i].get("story", "")
		assert(not story.is_empty(), "each hero must have a story")
		var line := ""
		var lines := 1
		for character in story:
			if character == "\n":
				lines += 1
				line = ""
				continue
			var next: String = line + character
			if game.font.get_string_size(next, HORIZONTAL_ALIGNMENT_LEFT, -1, 14).x > 320 and not line.is_empty():
				lines += 1
				line = character
			else:
				line = next
		assert(lines <= 3, "hero story must fit above start button")
	assert(game.start_button_rect().position.y >= 431 and game.start_button_rect().end.y < game.hero_rect(0).position.y, "story, button and roster must not overlap")
	click(game, game.equipment_entry_rect().get_center())
	assert(game.state == "equipment", "equipment entry")
	game.close_equipment()
	click(game, game.lore_entry_rect().get_center())
	assert(game.shop_screen == "lore", "lore entry")
	game.shop_screen = "roster"
	click(game, game.start_button_rect().get_center())
	assert(game.state == "dungeon" and game.levels[game.HEROES[7].skill] > 0, "start with chosen character")
	print("PASS: camp selection, actions and start")
	game.queue_free()
	await process_frame
	quit()
