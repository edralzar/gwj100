extends Node2D

@export var mini_games: Dictionary[MINI_GAMES, Node2D]
@onready var pc: Sprite2D = $PcSprite2d

enum MINI_GAMES {
	NONE,
	WATER,
	ENERGY,
	NETWORK
}

func _ready() -> void:
	$PcSprite2d/NetworkMinigame.mini_game_over.connect(on_minigame_over)
	$PcSprite2d/WaterMinigame.mini_game_over.connect(on_minigame_over)

var current_mini_game: MINI_GAMES = MINI_GAMES.NONE

func on_minigame_over() -> void:
	hide_pc()

func hide_pc() -> void:
	create_tween().tween_property(pc, "position", Vector2(960, 1620.0), 1.0)

func show_pc(chosen_mini_game: MINI_GAMES) -> void:
	current_mini_game = chosen_mini_game
	update_mini_games_visibility()
	create_tween().tween_property(pc, "position", Vector2(960, 540), 1.0)

func water_selected() -> void:
	show_pc(MINI_GAMES.WATER)

func network_selected() -> void:
	show_pc(MINI_GAMES.NETWORK)

func update_mini_games_visibility() -> void:
	for i in mini_games:
		mini_games[i].visible = i == current_mini_game
