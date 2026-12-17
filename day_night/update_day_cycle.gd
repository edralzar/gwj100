extends Sprite2D

@export var update_alpha := false
@export var update_position := false
@export var is_night := false

@export var extra := 0
@export var initial_pos := Vector2.ZERO
@export var final_pos := Vector2.ZERO

@export var day_cycle: DayCycle

func _ready() -> void:
	day_cycle.day_changed.connect(on_day_changed)
	on_day_changed()

func on_day_changed() -> void:
	if update_alpha:
		var tween := create_tween()
		tween.tween_property(self, "modulate:a", 1 if should_show() else 0, 1.0)
	
	if update_position:
		var tween := create_tween()
		tween.tween_property(self, "position", initial_pos if should_show() else final_pos, 1.0)

func should_show() -> bool:
	return (day_cycle.is_day && !is_night) || (!day_cycle.is_day && is_night)
