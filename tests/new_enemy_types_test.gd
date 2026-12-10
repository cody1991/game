extends SceneTree
func _initialize() -> void: call_deferred("run_tests")
func run_tests() -> void:
	var game = load("res://tests/equipment_ui_actor.gd").new()
	root.add_child(game)
	await process_frame
	game.set_process(false)
	game.start_run()
	game.enemies.clear()
	game.spawn_enemy("wisp")
	game.spawn_enemy("splitter")
	assert(game.enemies.size() == 2 and game.enemies[0].kind == "wisp" and game.enemies[1].kind == "splitter")
	var splitter: Dictionary = game.enemies[1]
	game.hit_enemy(splitter, 999)
	var bats := 0
	for enemy in game.enemies:
		if enemy.kind == "bat": bats += 1
	assert(bats == 2, "splitter creates two bats on defeat")
	print("PASS: wisp spawn and splitter creates two bats")
	game.queue_free()
	await process_frame
	quit()
