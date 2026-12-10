extends SceneTree
func _initialize() -> void: call_deferred("run_tests")
func run_tests() -> void:
	var game = load("res://tests/legacy_upgrade_actor.gd").new()
	root.add_child(game)
	await process_frame
	game.set_process(false)
	game.save_data = {"gold": 100, "damage": 4, "other": "kept"}
	game.start_run()
	for i in range(5): game.loot.append(game.player)
	game.collect_coins()
	assert(game.run_coins == 5 and game.state == "cards", "coins trigger a skill choice")
	game.choose_skill(0)
	assert(game.card_progress == 0 and game.card_goal == 8)
	game.end_run()
	assert(game.state == "shop" and game.saved_snapshot.gold == 100 and game.saved_snapshot.damage == 4, "legacy data remains unchanged")
	game.start_run()
	assert(game.run_coins == 0 and game.card_progress == 0 and game.card_goal == 5, "new run resets coins and card progress")
	assert(game.combat_damage() == 1, "legacy upgrade does not grant attack")
	print("PASS: run-only coins, skill cards and preserved legacy data")
	game.queue_free()
	await process_frame
	quit()
