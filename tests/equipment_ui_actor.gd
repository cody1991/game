extends "res://scripts/game.gd"

var save_should_succeed := true
func _load_progress() -> void: pass
func _setup_leaderboard() -> void: pass
func _save_progress() -> bool: return save_should_succeed
