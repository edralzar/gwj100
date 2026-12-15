extends CharacterBody2D

@export var route: Node2D
@export var patrol_speed: float = 200.0

var points: Array[Vector2] = []
var torch_points: Array[Vector2] = []
var point_index = 0
var max_close := 8
var pause := false

func _ready() -> void:
	if route != null:
		for child in route.get_children():
			if child is Marker2D:
				points.append(child.global_position)
				var torch := Vector2.ZERO
				if child.get_child_count() == 1:
					var tchild = child.get_child(0)
					if tchild is Marker2D:
						torch = tchild.global_position
				torch_points.append(torch)
	else:
		pause = true
	max_close = 8

func _unpause() -> void:
	print("unpause at index ", point_index)
	pause = false

func _schedule_pause(dur: float = 1.0) -> void:
	pause = true
	get_tree().create_timer(dur).connect("timeout", _unpause)

func _physics_process(delta: float) -> void:
	var foot_pos : Vector2 = $GuardCollisionShape.global_position
	if pause == false:
		var goal: Vector2 = points[point_index]
		var closeness = abs(foot_pos.x - goal.x)
		if closeness <= max_close :
			velocity = Vector2(0, 0)
			print("Arrived at marker ", point_index)
			var torch_pos = torch_points[point_index]
			if torch_pos != null:
				$TorchlightAread2D.global_position = torch_pos
			_schedule_pause(1)
			point_index = (point_index + 1) % points.size()
			goal = points[point_index]
		else:
			var direction = foot_pos.direction_to(goal)
			direction.y = 0.0
			if direction.x > 0:
				$Sprite2D.flip_h = true
				$TorchlightAread2D.global_position = $LightRightMarker.global_position
			else:
				$Sprite2D.flip_h = false
				$TorchlightAread2D.global_position = $LightLeftMarker.global_position
			velocity = direction * patrol_speed
	move_and_slide()
