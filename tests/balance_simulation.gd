extends SceneTree

const LOADOUTS := ["base5", "base8", "storm", "fire_base5", "fire_fusion"]
const SEEDS := [101, 202, 303, 404, 505, 606, 707, 808, 909, 1010]
const STAGES := [0, 300, 600]
const DURATION := 45.0
const STEP := 0.1

func _initialize() -> void: call_deferred("run_simulation")

func run_simulation() -> void:
	var actor_script = load("res://tests/balance_actor.gd")
	var audio = root.get_node_or_null("GameAudio")
	if audio: audio.muted = true
	print("stage,loadout,seed,survived_seconds,kills,remaining_hp,peak_enemies")
	for stage in STAGES:
		for loadout in LOADOUTS:
			for seed in SEEDS:
				var game = actor_script.new()
				root.add_child(game)
				game.set_process(false)
				game.equipment = game.EquipmentModel.new()
				game.rng.seed = seed
				game.fx_rng.seed = seed + 1000
				game.start_run()
				game.fx_full = false
				game.elapsed = float(stage)
				game.enemies.clear()
				for i in range(5): game.spawn_enemy("normal")
				game.boss_round = int(stage / 60)
				game.boss_timer = 10.0
				for skill in game.SKILLS: game.levels[skill] = 0
				if loadout == "base5" or loadout == "base8":
					var level := 5 if loadout == "base5" else 8
					game.levels.waterwave = level
					game.levels.lightning = level
				elif loadout == "fire_base5":
					game.levels.firefield = 5
					game.levels.tornado = 5
				elif loadout == "storm":
					game.levels.waterwave = -1
					game.levels.lightning = -1
					game.fusions.storm_tide = true
				else:
					game.levels.firefield = -1
					game.levels.tornado = -1
					game.fusions.flame_vortex = true
				var peak := 0
				var steps := 0
				while steps < int(DURATION / STEP) and game.state == "dungeon":
					game._process(STEP)
					steps += 1
					peak = maxi(peak, game.enemies.size())
				print("%d,%s,%d,%.1f,%d,%d,%d" % [stage, loadout, seed, steps * STEP, game.run_kills, game.hp, peak])
				game.queue_free()
				await process_frame
	quit()
