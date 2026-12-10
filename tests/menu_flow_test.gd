extends SceneTree
func _initialize() -> void: call_deferred("run_tests")
func click(game, pos):
	var event := InputEventMouseButton.new()
	event.button_index = MOUSE_BUTTON_LEFT
	event.pressed = true
	event.position = pos
	game._input(event)
func key(game, code):
	var event := InputEventKey.new()
	event.keycode = code
	event.pressed = true
	game._input(event)
func run_tests() -> void:
	var game = load("res://tests/equipment_ui_actor.gd").new()
	root.add_child(game)
	await process_frame
	game.set_process(false)
	game.start_run()
	game.choices = ["spread", "tornado", "frost"]
	game.state = "cards"
	var before: int = game.levels.tornado
	var elapsed: float = game.elapsed
	game._process(1.0)
	assert(game.elapsed == elapsed, "selection must pause time")
	click(game, game.card_rect(1).get_center())
	assert(game.state == "dungeon" and game.levels.tornado == before + 1, "mouse choice grants selected skill")
	key(game, KEY_ESCAPE)
	assert(game.state == "paused", "escape opens pause")
	click(game, game.pause_button_rect(1).get_center())
	assert(game.state == "equipment", "pause opens equipment")
	click(game, Vector2(60, 40))
	assert(game.state == "paused", "equipment returns to pause")
	click(game, game.pause_button_rect(0).get_center())
	assert(game.state == "dungeon", "resume returns to fight")
	print("PASS: skill choice, pause, equipment and resume")
	game.queue_free()
	await process_frame
	quit()
