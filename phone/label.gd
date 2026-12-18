extends Label

func _process(_delta: float) -> void:
	self.text = DayCycle.get_time_str()
