extends Node

signal toggled_todo
signal water_won
signal network_won
signal phone_hidden
signal ai_love_bar_changed

var max_ai_love_bar := 1000
var ai_love_bar := max_ai_love_bar

func toggle_todo() -> void:
	toggled_todo.emit()

func water_win() -> void:
	water_won.emit()
	change_bar(-500)

func network_win() -> void:
	network_won.emit()
	change_bar(-500)

func phone_hide() -> void:
	phone_hidden.emit()

func win() -> void:
	pass

func change_bar(quantity: int) -> void:
	ai_love_bar = clampi(ai_love_bar + quantity, 0, max_ai_love_bar)
	ai_love_bar_changed.emit()

func get_bar_percentage() -> float:
	return ai_love_bar * 1.0 / max_ai_love_bar
