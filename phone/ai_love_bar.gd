@tool
extends Control

@export var is_small := false
@onready var label: Label = %Label
@onready var heartIcon: Sprite2D = %HeartIcon

func _ready() -> void:
	if !is_small:
		label.add_theme_font_size_override("font_size", 64)
	heartIcon.scale = Vector2.ONE * (0.5 if is_small else 1.0)
	heartIcon.position = Vector2(62, 9) if is_small else Vector2(109, 27)
