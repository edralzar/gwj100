extends Node2D

signal qte_won(success)

@onready var timer : Timer = $Timer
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

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	if count == howManyToWin:
		timer.stop()
		return
	var keyNode : QTE = qte.instantiate()
	var currentIndex = randi() % keyList.size()
	keyNode.keyCode = keyList[currentIndex].keyCode
	keyNode.keyValue = keyList[currentIndex].keyValue
	keyNode.end_qte.connect(_on_event)
	
	var rng := RandomNumberGenerator.new()
	rng.randomize()
	var size := get_viewport().get_visible_rect().size
	keyNode.position = Vector2(
		rng.randf_range(0, size.x - 150),
		rng.randf_range(0, size.y - 150)
	)
	
	add_child(keyNode)
	
func _on_event(success) -> void:
	if success:
		count = count + 1
	else: 
		errors = errors + 1
	return
