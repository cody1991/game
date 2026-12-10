extends SceneTree
# Captures the camp header and local records screen for visual review.
func _initialize() -> void: call_deferred("capture")
func capture() -> void:
	var game = load("res://tests/legacy_upgrade_actor.gd").new()
	root.add_child(game)
	await process_frame
	game.save_data = {"records": [{"duration_seconds": 683, "kills": 358, "hero": "芽芽", "date": "2026-12-10"}, {"duration_seconds": 451, "kills": 220, "hero": "森果", "date": "2026-12-09"}]}
	game.queue_redraw()
	await RenderingServer.frame_post_draw
	root.get_texture().get_image().save_png("res://build/camp-demo-preview.png")
	game._open_records()
	game.queue_redraw()
	await process_frame
	await RenderingServer.frame_post_draw
	root.get_texture().get_image().save_png("res://build/records-preview.png")
	quit()
