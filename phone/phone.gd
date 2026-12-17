extends Node2D

@export var hidden_pos: Vector2

var last_tween: Tween
var is_showing := true

func toggle_phone() -> void:
    is_showing = !is_showing
    if last_tween != null && last_tween.is_running():
        last_tween.kill()
    
    last_tween = create_tween()
    last_tween.tween_property(self, "position", Vector2.ZERO if is_showing else hidden_pos, 1.0)

func toggle_day() -> void:
    DayCycle.toggle_day_night()