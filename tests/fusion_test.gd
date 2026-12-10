extends SceneTree

func enemy_at(pos: Vector2) -> Dictionary:
	return {"kind": "normal", "pos": pos, "hp": 100, "max_hp": 100, "speed": 0.0, "radius": 12.0, "heading": Vector2.RIGHT, "slow_time": 0.0, "armed": false, "attack_timer": 2.0, "charge": 0.0, "dash_time": 0.0, "dash_dir": Vector2.ZERO}

func _initialize() -> void: call_deferred("run_tests")

func run_tests() -> void:
	var game = load("res://main.tscn").instantiate()
	root.add_child(game)
	await process_frame
	game.start_run()
	game.set_process(false)
	for fusion in game.FUSIONS:
		for skill in game.SKILLS: game.levels[skill] = 0
		game.fusions.clear()
		var parts: Array = game.FUSIONS[fusion].parts
		game.levels[parts[0]] = game.FUSION_LEVEL
		game.show_cards()
		assert(not game.choices.has(fusion), "fusion must require both ingredients")
		game.levels[parts[1]] = game.FUSION_LEVEL
		game.show_cards()
		assert(game.choices.has(fusion), "eligible fusion must be offered")
		game.choose_skill(game.choices.find(fusion))
		assert(game.fusions.has(fusion) and game.levels[parts[0]] == -1 and game.levels[parts[1]] == -1, "fusion must replace both ingredients")
		game.show_cards()
		assert(not game.choices.has(parts[0]) and not game.choices.has(parts[1]) and not game.choices.has(fusion), "fusion cannot be reacquired")
	game.start_run()
	assert(game.fusions.is_empty() and game.levels.values().all(func(x): return x >= 0), "new run resets fusion")
	for skill in game.SKILLS: game.levels[skill] = 0
	game.levels.waterwave = game.MAX_LEVEL
	game.levels.lightning = game.FUSION_LEVEL
	game.show_cards()
	assert(game.choices.has("storm_tide"), "fusion remains eligible above the threshold")
	for skill in game.SKILLS: game.levels[skill] = 0
	game.levels.whip = 1
	for i in range(50):
		game.show_cards()
		assert(game.choices.has("whip"), "ordinary cards must offer a learned upgrade")
	game.levels.whip = game.MAX_LEVEL
	game.show_cards()
	assert(not game.choices.has("whip"), "max-level skills must not appear for upgrade")
	game.levels.regen = 8
	game.regen_timer = 0.0
	game.update_skills(0.01)
	assert(is_equal_approx(game.regen_timer, 2.8), "regen should improve beyond level five")
	game.fusion_preview = true
	game.set_preview_fusion(0)
	game.enemies.clear()
	var first := enemy_at(game.player + Vector2(30, 0))
	var second := enemy_at(game.player + Vector2(80, 0))
	game.enemies = [first, second]
	game.update_skills(0.01)
	assert(game.bullets.size() == 6, "storm tide must cover all six directions")
	game.update_bullets(0.05)
	assert(first.hp < 100 and second.hp < 100 and not game.chain_arcs.is_empty(), "storm tide must chain damage")
	game.set_preview_fusion(1)
	game.enemies.clear()
	game.update_skills(0.01)
	assert(game.tornadoes.size() == 3 and game.tornadoes.all(func(t): return t.fusion and t.radius == 86.0), "flame vortex must cast three wide storms")
	game.update_new_skills(0.01)
	assert(not game.fire_fields.is_empty(), "flame vortex must leave fire")
	game.set_preview_fusion(2)
	var blade_enemy := enemy_at(game.orbit_positions()[0])
	game.enemies = [blade_enemy]
	game.update_skills(0.01)
	assert(blade_enemy.hp < 100 and blade_enemy.slow_time > 0, "ice blades must damage and slow")
	game.set_preview_fusion(3)
	game.enemies.clear()
	game.update_skills(0.01)
	assert(game.meteors.size() == 4, "meteor rain must cast a sequence")
	game.update_meteors(1.5)
	assert(game.fire_fields.size() == 4, "meteor rain must leave burning ground")
	game.set_preview_fusion(4)
	var guard_enemy := enemy_at(game.player + Vector2(100, 0))
	game.enemies = [guard_enemy]
	game.update_skills(0.01)
	assert(guard_enemy.hp < 100 and game.pulse_flash > 0, "radiant guard must damage enemies")
	var hp_before: int = game.hp
	game.damage_player()
	assert(game.hp == hp_before and game.shield_recharge > 0, "radiant guard must block")
	game.set_preview_fusion(4)
	game.enemies = [enemy_at(game.player)]
	hp_before = game.hp
	game.update_enemies(0.01)
	assert(game.hp == hp_before and game.shield_recharge > 0, "radiant guard must block contact damage")
	game.set_preview_fusion(4)
	game.enemy_bullets = [{"pos": game.player, "velocity": Vector2.ZERO, "life": 1.0}]
	hp_before = game.hp
	game.update_enemy_bullets(0.01)
	assert(game.hp == hp_before and game.shield_recharge > 0, "radiant guard must block projectiles")
	game.set_preview_fusion(5)
	var scythe_enemy := enemy_at(game.player + Vector2(30, 0))
	var linked_enemy := enemy_at(game.player + Vector2(90, 0))
	game.enemies = [scythe_enemy, linked_enemy]
	game.update_skills(0.01)
	assert(game.bullets.size() == 3, "thunder scythe must fire three blades")
	game.update_bullets(0.05)
	assert(scythe_enemy.hp < 100 and linked_enemy.hp < 100 and not game.chain_arcs.is_empty(), "thunder scythe must chain")
	game.set_preview_fusion(6)
	var arrow_enemy := enemy_at(game.player + Vector2(25, 0))
	game.enemies = [arrow_enemy]
	game.update_skills(0.01)
	assert(game.bullets.size() == 7, "glacier volley must fire seven arrows")
	game.update_bullets(0.05)
	assert(arrow_enemy.hp < 100 and arrow_enemy.slow_time > 0, "glacier arrows must slow and damage")
	game.set_preview_fusion(7)
	var whip_enemy := enemy_at(game.player + Vector2(75, 0))
	game.enemies = [whip_enemy]
	game.update_skills(0.01)
	assert(whip_enemy.hp < 100 and game.whip_flash > 0, "briar lash must attack")
	game.set_preview_fusion(7)
	var contact_enemy := enemy_at(game.player)
	game.enemies = [contact_enemy]
	game.update_enemies(0.01)
	assert(contact_enemy.hp < 100 and game.thorns_flash > 0, "briar lash must retaliate on contact")
	game.set_preview_fusion(8)
	game.enemies.clear()
	game.update_skills(0.01)
	assert(game.bullets.size() == 5 and game.bullets[0].kind == "phoenix_arrow", "phoenix volley must fire five arrows")
	var fire_enemy := enemy_at(game.player + Vector2(25, 0))
	game.enemies = [fire_enemy]
	game.update_bullets(0.05)
	assert(fire_enemy.hp < 100 and not game.explosions.is_empty(), "phoenix arrows must explode")
	game.set_preview_fusion(9)
	game.enemies.clear()
	game.update_skills(0.01)
	assert(game.meteors.size() == 1 and game.meteors[0].ice, "glacial meteor must cast")
	var ice_enemy := enemy_at(game.meteors[0].pos)
	game.enemies = [ice_enemy]
	game.update_meteors(1.0)
	assert(ice_enemy.hp < 100 and ice_enemy.slow_time > 0 and game.explosions[0].ice, "glacial impact must damage and slow")
	print("PASS: fusion eligibility, reset and all ten combat effects")
	game.queue_free()
	await process_frame
	quit()
