extends Node2D

@onready var pc: Sprite2D = $PcSprite2d

func hide_pc() -> void:
	create_tween().tween_property(pc, "position", Vector2(960, 1620.0), 1.0)

func show_pc() -> void:
	create_tween().tween_property(pc, "position", Vector2(960, 540), 1.0)
