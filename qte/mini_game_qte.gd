extends Node2D

signal mini_game_over

@onready var timer: Timer = $Timer
@onready var passwordLabel: Label = $PasswordLabel
@onready var passwordInput: Label = $PasswordInputs/typedCharacter
@onready var passwordInput2: Label = $PasswordInputs2/typedCharacter
@onready var passwordInput3: Label = $PasswordInputs3/typedCharacter
@onready var passwordInput4: Label = $PasswordInputs4/typedCharacter
@onready var passwordInput5: Label = $PasswordInputs5/typedCharacter
@onready var errorLabelStrikes: Label = $errorLabelStrikes
@onready var successLabel: Label = $SuccessLabel
@onready var startPanel: Panel = %StartPanel

const qte = preload("res://qte/QTE_scene.tscn")

var keyList = [
	{"keyValue": "A", "keyCode": KEY_A},
	{"keyValue": "L", "keyCode": KEY_L},
	{"keyValue": "B", "keyCode": KEY_B},
	{"keyValue": "D", "keyCode": KEY_D},
	{"keyValue": "O", "keyCode": KEY_O},
	{"keyValue": "P", "keyCode": KEY_P},
	{"keyValue": "X", "keyCode": KEY_X},
	{"keyValue": "T", "keyCode": KEY_T},
	{"keyValue": "U", "keyCode": KEY_U},
	{"keyValue": "K", "keyCode": KEY_K},
]
var success = false

var howManyToWin = 5
var count = 0
var errors = 0


func _on_timer_timeout() -> void:
	_check_end_game_condition()
	var keyNode: QTE = qte.instantiate()
	var currentIndex = randi() % keyList.size()
	keyNode.keyCode = keyList[currentIndex].keyCode
	keyNode.keyValue = keyList[currentIndex].keyValue
	keyNode.end_qte.connect(_on_event)
	
	var rng := RandomNumberGenerator.new()
	rng.randomize()
	keyNode.position = Vector2(
		rng.randf_range(-450, 545),
		rng.randf_range(-400, 150)
	)
	
	add_child(keyNode)
	
func _on_event(is_success) -> void:
	if is_success:
		count = count + 1
		_update_password()
	else:
		errors = errors + 1
		errorLabelStrikes.text = errorLabelStrikes.text + " X"
	_check_end_game_condition()
	return

func _update_password() -> void:
	match (count):
		1:
			passwordInput.set_visible(true)
		2:
			passwordInput2.set_visible(true)
		3:
			passwordInput3.set_visible(true)
		4:
			passwordInput4.set_visible(true)
		5:
			passwordInput5.set_visible(true)
	return

func _check_end_game_condition():
	if count >= howManyToWin || errors >= howManyToWin:
		timer.stop()
		if (count >= howManyToWin):
			successLabel.set_visible(true)
			GameManager.network_win()
			mini_game_over.emit()
		

func _on_hack_button_pressed() -> void:
	timer.start()
	startPanel.hide()
