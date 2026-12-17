extends Node

var time = 0.0
var total_time := 1440.0

func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time += (delta * 30)
	time = fmod(time, total_time)

func get_time_str() -> String:
	return "%02d:%02d" % [floorf(time / 60.0), fmod(time, 60.0)]

func get_time() -> float:
	return time

func get_time_percentage() -> float:
	return time / total_time