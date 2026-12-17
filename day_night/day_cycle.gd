extends Node
class_name DayCycle

var is_day := true

signal day_changed

func get_time_str() -> String:
	return "10:00 AM" if is_day else "10:00 PM"

func toggle_day_night() -> void:
	is_day = !is_day
	day_changed.emit()
