extends "res://tests/equipment_ui_actor.gd"
var saved_snapshot: Dictionary = {}
func _save_progress() -> bool:
	if not save_should_succeed: return false
	saved_snapshot = save_data.duplicate(true)
	saved_snapshot["equipment"] = equipment.serialize()
	return true
