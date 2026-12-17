extends Sprite2D

@export var extra := 0
@export var initial_pos := Vector2.ZERO
@export var delta_final_pos := Vector2.ZERO

func _process(_delta: float) -> void:
	var time_percentage := DayCycle.get_time_percentage()
	self.position = initial_pos + delta_final_pos * time_percentage
