extends SceneTree

func enemy_at(kind: String, pos: Vector2) -> Dictionary:
	return {"kind": kind, "pos": pos, "hp": 30, "max_hp": 30, "speed": 0.0, "radius": 12.0, "heading": Vector2.RIGHT, "slow_time": 0.0, "armed": false, "attack_timer": 2.0, "charge": 0.0, "dash_time": 0.0, "dash_dir": Vector2.ZERO}

func _initialize() -> void: call_deferred("run_tests")

func run_tests() -> void:
	var game = load("res://main.tscn").instantiate()
	root.add_child(game)
	await process_frame
	game.start_run()
	game.set_process(false)
	game.hp = 99
	game.enemies.clear()
	for kind in ["bomber", "summoner", "armored", "grove"]:
		game.spawn_enemy(kind)
		assert(game.enemies.back().kind == kind, "spawn failed: " + kind)
	game.enemies.clear()
	var armored := enemy_at("armored", game.player + Vector2(100, 0))
	game.enemies.append(armored)
	game.hit_enemy(armored, 6, armored.pos + Vector2.RIGHT * 20)
	assert(armored.hp == 27, "front armor must reduce damage")
	game.hit_enemy(armored, 6, armored.pos + Vector2.LEFT * 20)
	assert(armored.hp == 21, "rear hit must deal full damage")
	game.enemies.clear()
	var bomber := enemy_at("bomber", game.player + Vector2(60, 0))
	game.enemies.append(bomber)
	game.update_enemies(0.1)
	assert(bomber.armed and bomber.attack_timer > 0, "bomber should telegraph")
	game.update_enemies(1.0)
	assert(game.enemies.is_empty(), "bomber should detonate")
	game.enemies.clear()
	var summoner := enemy_at("summoner", game.player + Vector2(220, 0))
	summoner.attack_timer = 0.0
	game.enemies.append(summoner)
	game.update_enemies(0.1)
	assert(game.enemies.size() == 3, "summoner should spawn two enemies")
	game.enemies.clear()
	var boss := enemy_at("grove", game.player + Vector2(220, 0))
	boss.hp = 10
	boss.attack_timer = 0.0
	game.enemies.append(boss)
	game.update_enemies(0.1)
	assert(game.enemy_marks.size() == 3, "low health grove boss should mark three areas")
	game.boss_alive = true
	game.hit_enemy(boss, 100)
	assert(not game.boss_alive and game.gear_drops.size() == 1 and game.gear_drops[0].boss_reward, "grove boss should end round and drop equipment")
	assert(game.gear_drops[0].item.quality >= 1, "grove boss should use boss rarity")
	game.enemies.clear()
	for skill in game.SKILLS: game.levels[skill] = 0
	for skill in ["tornado", "chain", "scythe", "ice_trap"]: game.levels[skill] = 1
	game.update_skills(0.01)
	assert(game.tornadoes.size() == 1 and game.ice_traps.size() == 1 and game.chain_arcs.size() == 1 and game.bullets.size() == 1, "new skills should cast without enemies")
	game.enemies.clear()
	game.tornadoes.clear()
	var victim := enemy_at("normal", game.ice_traps[0].pos)
	game.enemies.append(victim)
	game.update_new_skills(0.01)
	assert(game.ice_traps.size() == 1 and game.ice_traps[0].has("fuse") and victim.hp == 30, "ice trap warns before detonation")
	game.update_new_skills(0.7)
	assert(victim.slow_time > 0 and victim.hp < 30 and game.ice_traps.is_empty(), "ice trap detonates after warning")
	game.enemies.clear()
	var a := enemy_at("normal", game.player + Vector2(100, 0))
	var b := enemy_at("normal", game.player + Vector2(160, 0))
	game.enemies = [a, b]
	game.cast_chain()
	assert(a.hp < 30 and b.hp < 30, "chain should reach multiple enemies")
	game.enemies.clear()
	var scythe_victim := enemy_at("normal", game.player + Vector2(70, 0))
	game.enemies.append(scythe_victim)
	game.bullets = [{"pos": game.player + Vector2(35, 0), "velocity": Vector2.RIGHT * 260.0, "kind": "scythe", "damage": 2, "life": 2.4, "outbound": true, "travel": 0.0, "hit": []}]
	for i in range(35): game.update_bullets(0.05)
	assert(scythe_victim.hp == 26 and game.bullets.is_empty(), "scythe must hit once each way and return")
	print("PASS: new enemies, armor, boss drops, four skills and idle casting")
	game.queue_free()
	await process_frame
	quit()
