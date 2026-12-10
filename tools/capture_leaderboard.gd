extends SceneTree
func _initialize() -> void: call_deferred("capture")
func capture() -> void:
	var game = load("res://main.tscn").instantiate()
	root.add_child(game)
	await process_frame
	game._open_leaderboard()
	game.leaderboard_status = "按生存时间排名 · 每位玩家展示最佳成绩"
	game.leaderboard_entries = [{"nickname": "冒险家", "duration_seconds": 683, "kills": 358, "hero": "芽芽"}, {"nickname": "森林旅人", "duration_seconds": 451, "kills": 220, "hero": "森果"}]
	game.queue_redraw()
	await process_frame
	await RenderingServer.frame_post_draw
	root.get_texture().get_image().save_png("res://build/leaderboard-preview.png")
	quit()
