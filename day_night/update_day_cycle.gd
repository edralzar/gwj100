extends Sprite2D

@export var updateAlpha := false
@export var isNight := false

func _process(_delta: float) -> void:
	if updateAlpha:
		self.modulate.a = DayCycle.get_time_percentage()
