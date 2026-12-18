extends Node

signal toggled_todo
signal water_won
signal network_won
signal phone_hidden

func toggle_todo() -> void:
	toggled_todo.emit()

func water_win() -> void:
	water_won.emit()

func network_win() -> void:
	network_won.emit()

func phone_hide() -> void:
	phone_hidden.emit()

func win() -> void:
	pass