extends SceneTree
func _initialize() -> void: call_deferred("run_tests")
func touch(game, index: int, pos: Vector2, pressed: bool) -> void:
	var event := InputEventScreenTouch.new()
	event.index = index
	event.position = pos
	event.pressed = pressed
	game._input(event)
func drag(game, index: int, pos: Vector2) -> void:
	var event := InputEventScreenDrag.new()
	event.index = index
	event.position = pos
	game._input(event)
func run_tests() -> void:
	var game = load("res://tests/equipment_ui_actor.gd").new()
	root.add_child(game)
	await process_frame
	game.set_process(false)
	game.start_run()
	game.enemies.clear()
	touch(game, 2, Vector2(140, 430), true)
	drag(game, 2, Vector2(210, 430))
	assert(game.touch_id == 2 and game.touch_direction == Vector2.RIGHT)
	var previous: Vector2 = game.player
	game._process(0.1)
	assert(game.player.x > previous.x, "joystick moves the player")
	touch(game, 3, game.touch_pause_rect().get_center(), true)
	assert(game.state == "paused" and game.touch_direction == Vector2.ZERO, "second finger pauses and clears movement")
	game.state = "dungeon"
	touch(game, 4, Vector2(110, 440), true)
	drag(game, 4, Vector2(110, 510))
	touch(game, 4, Vector2(110, 510), false)
	assert(game.touch_id == -1 and game.touch_direction == Vector2.ZERO, "release stops movement")
	touch(game, 5, Vector2(110, 440), true)
	drag(game, 5, Vector2(180, 440))
	game.show_cards()
	assert(game.state == "cards" and game.touch_id == -1, "opening cards releases joystick")
	print("PASS: touch movement, multitouch pause, release and cards")
	game.queue_free()
	await process_frame
	quit()
