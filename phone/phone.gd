extends Node2D

@export var hidden_pos: Vector2

const image_rotation := -6.6
const todo_rotation := 16.7
const settings_rotation := 26.0
const rest_rotation := -15.0
var hand_tween: Tween
var left_hand_tween: Tween
var hand_tween_speed := 0.3

var last_tween: Tween
var is_showing := true
@onready var messageText : RichTextLabel = $PhoneBG/MarginContainer3/VBoxContainer/NinePatchRect/Messages/VBoxContainer/MarginContainer/RichTextLabel
@onready var homeButton : TextureButton = $PhoneBG/MarginContainer3/VBoxContainer/MarginContainer2/TextureRect2

func _ready() -> void:
	_on_button_mouse_exited()
	go_to_messages()
	GameManager.game_finished.connect(on_game_finished)
	GameManager.phone_visible.connect(on_phone_visible)

func on_game_finished(game_won):
	if game_won:
		messageText.text = "Congratulations, you fended off the progress of AI love and made one datacenter inactive."
	else:
		messageText.text = "You did not manage to stop the AI love spread, this datacenter can no longer be put out of commission at the moment, try again."
	homeButton.hide()
	change_screen(SCREEN.MESSAGES)

func on_phone_visible() -> void:
	
	if is_showing:
		return
	toggle_phone()

func toggle_phone() -> void:
	GameManager.phone_hide()
	is_showing = !is_showing
	if last_tween != null && last_tween.is_running():
		last_tween.kill()
	
	last_tween = create_tween()
	last_tween.tween_property(self, "position", Vector2.ZERO if is_showing else hidden_pos, 1.0)

func toggle_day() -> void:
	DayCycle.toggle_day_night()

func move_hand(pos: Vector2, desired_rotation: float, speed: float = hand_tween_speed) -> void:
	if hand_tween != null && hand_tween.is_running():
		hand_tween.kill()
	hand_tween = create_tween()
	hand_tween.tween_property($PhoneHandFront, "position", pos, hand_tween_speed)
	hand_tween.parallel().tween_property($PhoneHandFront, "rotation_degrees", desired_rotation, speed)

func _on_text_button_mouse_entered() -> void:
	move_hand($TextPos.position, 0.0)

func _on_todo_button_mouse_entered() -> void:
	move_hand($TodoPos.position, todo_rotation)

func _on_image_button_mouse_entered() -> void:
	move_hand($ImagePos.position, image_rotation)

func _on_settings_button_mouse_entered() -> void:
	move_hand($SettingsPos.position, settings_rotation)

func _on_button_mouse_exited() -> void:
	move_hand($RestPos.position, rest_rotation, 0.5 + hand_tween_speed)

func _on_day_night_button_mouse_entered() -> void:
	if left_hand_tween != null && hand_tween.is_running():
		left_hand_tween.kill()
	left_hand_tween = create_tween()
	left_hand_tween.tween_property($LeftHand, "visible", true, 0.1)
	left_hand_tween.parallel().tween_property($LeftHand, "position", $LeftDayNightPos.position, hand_tween_speed)
	left_hand_tween.parallel().tween_property($LeftHand, "rotation_degrees", rest_rotation, hand_tween_speed)


func _on_left_hand_rest() -> void:
	if left_hand_tween != null && hand_tween.is_running():
		left_hand_tween.kill()
	left_hand_tween = create_tween()
	left_hand_tween.tween_property($LeftHand, "position", $LeftRestPos.position, 0.5 + hand_tween_speed)
	left_hand_tween.parallel().tween_property($LeftHand, "visible", false, 0.6)

enum SCREEN {
	HOME,
	MESSAGES,
	TODO,
	FEED,
	SETTINGS
}
var current_screen := SCREEN.HOME
@export var screens: Dictionary[SCREEN, Control]

func change_screen(screen: SCREEN) -> void:
	current_screen = screen
	update_screens_visibility()

func go_to_messages() -> void:
	change_screen(SCREEN.MESSAGES)

func go_to_home() -> void:
	change_screen(SCREEN.HOME)

func go_to_feed() -> void:
	change_screen(SCREEN.FEED)
	
func todo_press() -> void:
	GameManager.toggle_todo()
	
func update_screens_visibility() -> void:
	for i in screens:
		screens[i].visible = i == current_screen
