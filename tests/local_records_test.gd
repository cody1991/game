extends SceneTree

# Uses the legacy actor so the player's real save file is never touched.
func _initialize() -> void: call_deferred("run_tests")

func finish_run(game, seconds: float, kills: int) -> void:
	game.start_run()
	game.set_process(false)
	game.elapsed = seconds
	game.run_kills = kills
	game.end_run()

func run_tests() -> void:
	var game = load("res://tests/legacy_upgrade_actor.gd").new()
	root.add_child(game)
	await process_frame
	game.set_process(false)
	game.save_data = {"leaderboard": {"nickname": "old", "pending": [{"run_id": "x"}]}}
	finish_run(game, 120.0, 30)
	assert(game.state == "shop", "finished run returns to camp")
	assert(game.run_records().size() == 1 and game.run_records()[0].duration_seconds == 120, "run is recorded locally")
	assert(not game.saved_snapshot.has("leaderboard"), "old online leaderboard data is dropped on save")
	assert(game.saved_snapshot.records.size() == 1, "records are written to the save")
	finish_run(game, 0.5, 0)
	assert(game.run_records().size() == 1, "runs shorter than one second are ignored")
	for i in range(10):
		finish_run(game, 10.0 + i * 20.0, i)
	var records: Array = game.run_records()
	assert(records.size() == game.MAX_RECORDS, "only the best runs are kept")
	for i in range(records.size() - 1):
		assert(records[i].duration_seconds >= records[i + 1].duration_seconds, "records are sorted by survival time")
	assert(records[0].duration_seconds == 190 and records.any(func(entry): return entry.duration_seconds == 120), "best runs survive trimming")
	game.save_should_succeed = false
	var before: Array = game.run_records().duplicate(true)
	finish_run(game, 999.0, 1)
	assert(game.run_records() == before, "failed save rolls back the new record")
	game.save_should_succeed = true
	game.state = "shop"
	game.shop_screen = "roster"
	var event := InputEventKey.new()
	event.keycode = KEY_L
	event.pressed = true
	game._input(event)
	assert(game.shop_screen == "records", "L opens local records")
	game.queue_redraw()
	await process_frame
	print("PASS: local records, trimming, rollback and legacy leaderboard cleanup")
	game.queue_free()
	await process_frame
	quit()
