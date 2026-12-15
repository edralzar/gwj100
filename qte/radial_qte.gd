extends Node2D

var rotation_speed := 2.5 # radians per second
var target_angle := 4.7
var hit_tolerance := 0.3

var angle := 0.0
var finished := false

@onready var baseCircleWithCursor : Node2D = $baseCircleWithCursor
@onready var successLabel : Label = $successLabel
@onready var greenSegment : Node2D = $greenSegment


func _process(delta: float) -> void:
	if finished:
		return

	angle = wrapf(angle + rotation_speed * delta, 0.0, TAU)
	baseCircleWithCursor.rotation = angle

func _input(_event: InputEvent) -> void:
	if finished:
		return
	if Input.is_key_pressed(KEY_SPACE): 
		var difference : Variant = abs(wrapf(angle - target_angle + PI, 0.0, TAU) - PI)
		finished = true
		if difference <= hit_tolerance :
			successLabel.set_visible(true)
			return
		successLabel.text= "FAILED"
		successLabel.set_visible(true)
		return
