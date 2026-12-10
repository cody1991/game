extends SceneTree
func _initialize() -> void: call_deferred("run_tests")
func run_tests() -> void:
	var game = load("res://tests/equipment_ui_actor.gd").new()
	root.add_child(game)
	await process_frame
	game.set_process(false)
	game.start_run()
	assert(game.can_occupy(game.player, 11.0), "starting location must remain clear")
	var kinds := {}
	for x in range(-12, 13):
		for y in range(-12, 13):
			var obstacle: Dictionary = game.terrain_at(Vector2i(x, y))
			if obstacle.is_empty(): continue
			assert(obstacle == game.terrain_at(Vector2i(x, y)), "terrain must be stable when revisited")
			kinds[obstacle.kind] = true
			assert(not game.can_occupy(obstacle.pos, 11.0), "visual obstacles must still block movement")
	assert(kinds.has("tree") and kinds.has("rock") and kinds.has("lake"), "all terrain types must exist")
	for skill in game.SKILLS:
		assert(game.STARTING_SKILL_INDEX.has(skill) or game.ADVANCED_SKILL_INDEX.has(skill), "missing skill artwork: " + skill)
	print("PASS: stable terrain, clear start, collisions and skill art coverage")
	game.queue_free()
	await process_frame
	quit()
