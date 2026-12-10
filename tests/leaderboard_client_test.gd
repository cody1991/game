extends SceneTree

func _initialize() -> void: call_deferred("run_tests")

func run_tests() -> void:
	var game = load("res://main.tscn").instantiate()
	root.add_child(game)
	await process_frame
	game.set_process(false)
	game._save_nickname("排行榜测试")
	game.start_run()
	game.elapsed = 321.0
	game.run_kills = 15
	game.leaderboard_url = "http://127.0.0.1:55441"
	game.end_run()
	for i in range(20):
		if not game.leaderboard_sending: break
		await create_timer(0.05).timeout
	assert(game._leaderboard_data().pending.size() == 1, "offline score remains queued")
	game.leaderboard_url = "http://127.0.0.1:55440"
	game._send_pending_scores()
	for i in range(100):
		if not game.leaderboard_sending: break
		await create_timer(0.05).timeout
	assert(game._leaderboard_data().pending.is_empty(), "online retry removes committed score")
	game._open_leaderboard()
	for i in range(100):
		if game.leaderboard_entries.any(func(entry): return entry.nickname == "排行榜测试"): break
		await create_timer(0.05).timeout
	assert(game.leaderboard_entries.any(func(entry): return entry.nickname == "排行榜测试" and entry.duration_seconds == 321 and entry.kills == 15), "leaderboard must show submitted score")
	game._save_nickname("测试新昵称")
	for i in range(100):
		if not game.leaderboard_sending: break
		await create_timer(0.05).timeout
	game._refresh_leaderboard()
	for i in range(100):
		if game.leaderboard_entries.any(func(entry): return entry.nickname == "测试新昵称"): break
		await create_timer(0.05).timeout
	assert(game.leaderboard_entries.any(func(entry): return entry.nickname == "测试新昵称"), "nickname change must update the existing entry")
	game._load_progress()
	assert(game._leaderboard_data().pending.is_empty() and game._leaderboard_data().nickname == "测试新昵称", "saved nickname and delivery state survive reload")
	print("PASS: game offline queue, retry, leaderboard and reload")
	game.queue_free()
	await process_frame
	quit()
