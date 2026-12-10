extends SceneTree

func _initialize() -> void: call_deferred("capture")

func capture() -> void:
	var game = load("res://main.tscn").instantiate()
	root.add_child(game)
	await process_frame
	game.fusion_preview = true
	for i in range(game.FUSION_PREVIEW_ORDER.size()):
		game.set_preview_fusion(i)
		game.spawn_timer = 999
		game.boss_timer = 999
		await create_timer(0.4).timeout
		await process_frame
		await RenderingServer.frame_post_draw
		root.get_texture().get_image().save_png("res://build/fusion-preview/%d.png" % (i + 1))
	quit()
