extends Label

@export var day_cycle: DayCycle

func _process(_delta: float) -> void:
	self.text = day_cycle.get_time_str()
