extends Control

@export var is_small := false
@onready var label: Label = %Label
@onready var heart_icon: Sprite2D = %HeartIcon
@onready var barPanel: Panel = %BarPanel
@onready var backPanel: Panel = %BackPanel

func _ready() -> void:
	label.add_theme_font_size_override("font_size", 36 if is_small else 64)
	heart_icon.scale = Vector2.ONE * (0.5 if is_small else 1.0)
	heart_icon.position = Vector2(62, 9) if is_small else Vector2(109, 27)
	GameManager.ai_love_bar_changed.connect(on_ai_love_bar_changed)
	barPanel.custom_minimum_size = self.custom_minimum_size
	backPanel.custom_minimum_size = self.custom_minimum_size
	backPanel.size = self.custom_minimum_size
	GameManager.phone_visible.connect(on_ai_love_bar_changed)
	on_ai_love_bar_changed()

func on_ai_love_bar_changed() -> void:
	barPanel.custom_minimum_size.x = self.custom_minimum_size.x * GameManager.get_bar_percentage()
