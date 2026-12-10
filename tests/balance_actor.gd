extends "res://scripts/game.gd"

# The simulation never touches the player's save, inventory, or leaderboard.
func end_run(_quit_early := false) -> void:
	state = "simulation_dead"

func collect_equipment() -> void:
	gear_drops.clear()

func collect_coins() -> void:
	loot.clear()
