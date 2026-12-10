extends SceneTree

func _initialize() -> void: call_deferred("run_tests")

func run_tests() -> void:
	var game = load("res://tests/balance_actor.gd").new()
	root.add_child(game)
	game.set_process(false)
	game.equipment = game.EquipmentModel.new()
	game.start_run()
	game.enemies.clear()
	for sample in [[0.0, 1], [300.0, 7], [600.0, 20]]:
		game.elapsed = sample[0]
		game.spawn_enemy("normal")
		assert(game.enemies.back().hp == sample[1], "normal health progression")
		game.enemies.clear()
	game.elapsed = 89.9
	game.boss_timer = 999.0
	game.spawn_timer = 999.0
	game._process(0.2)
	assert(game.wave_index == 1 and game.notice.contains("第 2 波"), "wave transition notice")
	game.elapsed = 584.9
	game._process(0.2)
	assert(game.challenge_warned and game.notice.contains("远古守卫"), "challenge warning")
	game.elapsed = 599.9
	game.boss_alive = true
	game._process(0.2)
	assert(not game.challenge_spawned, "challenge must wait for an active boss")
	game.boss_alive = false
	game._process(0.1)
	assert(game.challenge_spawned and game.boss_alive, "challenge appears after ten minutes")
	var boss: Dictionary = game.enemies.back()
	assert(boss.kind == "grove" and boss.challenge and boss.hp == boss.max_hp and boss.hp > 200, "challenge health")
	boss.attack_timer = 0
	game.update_enemies(0.1)
	assert(game.enemy_marks.back().damage == 2 and game.enemy_marks.back().delay > 0, "challenge telegraphs heavier damage")
	game.hit_enemy(boss, boss.hp)
	assert(not game.boss_alive and game.boss_timer == 30.0 and game.state == "dungeon", "game continues after challenge")
	assert(game.loot.size() == 25 and game.gear_drops.size() == 1, "challenge rewards")
	game.start_run()
	assert(not game.challenge_warned and not game.challenge_spawned and game.wave_index == 0, "new run resets progression")
	print("PASS: waves, health scaling, challenge warning, combat, rewards and reset")
	game.queue_free()
	await process_frame
	quit()
