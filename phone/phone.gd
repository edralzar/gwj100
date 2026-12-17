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

func _ready() -> void:
	_on_button_mouse_exited()

func toggle_phone() -> void:
	is_showing = !is_showing
	if last_tween != null && last_tween.is_running():
		last_tween.kill()
	
	last_tween = create_tween()
	last_tween.tween_property(self, "position", Vector2.ZERO if is_showing else hidden_pos, 1.0)

func toggle_day() -> void:
	DayCycle.toggle_day_night()


func _on_text_button_mouse_entered() -> void:
	if hand_tween != null && hand_tween.is_running():
		hand_tween.kill()
	hand_tween = create_tween()
	hand_tween.tween_property($PhoneHandFront, "position", $TextPos.position, hand_tween_speed)
	hand_tween.parallel().tween_property($PhoneHandFront, "rotation_degrees", 0.0, hand_tween_speed)


func _on_todo_button_mouse_entered() -> void:
	#TODO tween this
	if hand_tween != null && hand_tween.is_running():
		hand_tween.kill()
	hand_tween = create_tween()
	hand_tween.tween_property($PhoneHandFront, "position", $TodoPos.position, hand_tween_speed)
	hand_tween.parallel().tween_property($PhoneHandFront, "rotation_degrees", todo_rotation, hand_tween_speed)


func _on_image_button_mouse_entered() -> void:
	#TODO tween this
	if hand_tween != null && hand_tween.is_running():
		hand_tween.kill()
	hand_tween = create_tween()
	hand_tween.tween_property($PhoneHandFront, "position", $ImagePos.position, hand_tween_speed)
	hand_tween.parallel().tween_property($PhoneHandFront, "rotation_degrees", image_rotation, hand_tween_speed)


func _on_settings_button_mouse_entered() -> void:
	#TODO tween this
	if hand_tween != null && hand_tween.is_running():
		hand_tween.kill()
	hand_tween = create_tween()
	hand_tween.tween_property($PhoneHandFront, "position", $SettingsPos.position, hand_tween_speed)
	hand_tween.parallel().tween_property($PhoneHandFront, "rotation_degrees", settings_rotation, hand_tween_speed)


func _on_button_mouse_exited() -> void:
	if hand_tween != null && hand_tween.is_running():
		hand_tween.kill()
	hand_tween = create_tween()
	hand_tween.tween_property($PhoneHandFront, "position", $RestPos.position, 0.5 + hand_tween_speed)
	hand_tween.parallel().tween_property($PhoneHandFront, "rotation_degrees", rest_rotation, 0.5 + hand_tween_speed)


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
