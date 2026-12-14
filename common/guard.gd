extends CharacterBody2D

@export var route: Node2D
@export var patrol_speed: float = 200.0

var points: Array[Vector2] = []
var point_index = 0
var closeness := 8
var pause := false

func _ready() -> void:
	for child in route.get_children():
		if child is Marker2D:
			points.append(child.global_position)
	var shape = $GuardCollisionShape.shape as CapsuleShape2D
	closeness = abs($GuardCollisionShape.global_position.x - $LightLeftMarker.global_position.x)
	_schedule_pause(10)

func _unpause() -> void:
	pause = false

func _schedule_pause(dur: float = 1.0) -> void:
	pause = true
	get_tree().create_timer(dur).connect("timeout", _unpause)

func _physics_process(delta: float) -> void:
	if not pause:
		var goal: Vector2 = points[point_index]
		if global_position.distance_to(goal) < closeness :
			point_index = (point_index + 1) % points.size()
			_schedule_pause()
			velocity = Vector2(0, 0)
		else:
			var direction = global_position.direction_to(goal)
			if direction.x > 0:
				$Sprite2D.flip_h = true
				$TorchlightAread2D.global_position = $LightRightMarker.global_position
			else:
				$Sprite2D.flip_h = false
				$TorchlightAread2D.global_position = $LightLeftMarker.global_position
			velocity = global_position.direction_to(goal) * patrol_speed
	move_and_slide()
