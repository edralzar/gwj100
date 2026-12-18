extends Node

signal toggled_todo
signal water_won
signal network_won
signal phone_hidden
signal ai_love_bar_changed
signal game_finished
signal phone_visible

var game_ended = false
var max_ai_love_bar := 1000
var ai_love_bar := max_ai_love_bar - 200

func toggle_todo() -> void:
	toggled_todo.emit()

func water_win() -> void:
	water_won.emit()
	change_bar(-400)

func network_win() -> void:
	network_won.emit()
	change_bar(-400)

func phone_hide() -> void:
	phone_hidden.emit()

func on_phone_visible() -> void:
	phone_visible.emit()

func win() -> void:
	on_phone_visible()
	game_ended = true
	game_finished.emit(true)
	
func loose() -> void:
	on_phone_visible()
	game_ended = true
	game_finished.emit(false)
	
func change_bar(quantity: int) -> void:
	if game_ended:
		return
	ai_love_bar = clampi(ai_love_bar + quantity, 0, max_ai_love_bar)
	ai_love_bar_changed.emit()
	if (ai_love_bar >= max_ai_love_bar):
		loose()
	if (ai_love_bar <= 0):
		win()

func get_bar_percentage() -> float:
	return ai_love_bar * 1.0 / max_ai_love_bar
