extends CharacterBody2D

@export var route: Node2D
@export var patrol_speed: float = 200.0

var points: Array[Vector2] = []
var point_index = 0
var max_close := 8
var pause := false

func _ready() -> void:
	for child in route.get_children():
		if child is Marker2D:
			points.append(child.global_position)
	var shape = $GuardCollisionShape.shape as CapsuleShape2D
	max_close = abs($GuardCollisionShape.global_position.x - $LightLeftMarker.global_position.x)

func _unpause() -> void:
	print("unpause at index ", point_index)
	pause = false

func _schedule_pause(dur: float = 1.0) -> void:
	pause = true
	get_tree().create_timer(dur).connect("timeout", _unpause)

func _physics_process(delta: float) -> void:
	if pause == false:
		var goal: Vector2 = points[point_index]
		var closeness = abs(global_position.x - goal.x)
		if closeness <= max_close :
			velocity = Vector2(0, 0)
			print("Arrived at marker ", point_index)
			$TorchlightAread2D.global_position = points[point_index]
			_schedule_pause(1)
			point_index = (point_index + 1) % points.size()
			goal = points[point_index]
		else:
			var direction = global_position.direction_to(goal)
			direction.y = 0.0
			if direction.x > 0:
				$Sprite2D.flip_h = true
				$TorchlightAread2D.global_position = $LightRightMarker.global_position
			else:
				$Sprite2D.flip_h = false
				$TorchlightAread2D.global_position = $LightLeftMarker.global_position
			velocity = direction * patrol_speed
	move_and_slide()
