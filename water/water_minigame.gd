extends Node2D

var shader : ShaderMaterial = null;
var dc_water1 := true
var dc_water2 := true
var house1_water := true
var house2_water := true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var m = $Pipes.material
	if m is ShaderMaterial:
		shader = m
	update_sink_colors()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_sink_colors() -> void:
	print("dc1 : ", dc_water1, ", dc2 : ", dc_water2, ", house1 : ", house1_water, ", house2 : ", house2_water)
	$Label_DC.label_settings.font_color = Color.BLUE if dc_water1 or dc_water2 else Color.GRAY
	$Label_House1.label_settings.font_color = Color.BLUE if house1_water else Color.GRAY
	$Label_House2.label_settings.font_color = Color.BLUE if house2_water else Color.GRAY

func _on_valve_1_pressed() -> void:
	var had_water: bool = shader.get_shader_parameter("first")
	house1_water = !had_water
	$ValveHandle1.rotation_degrees = 45 if !house1_water else 0
	shader.set_shader_parameter("first", house1_water)
	update_sink_colors()


func _on_valve_2_pressed() -> void:
	var had_water: bool = shader.get_shader_parameter("second")
	dc_water1 = !had_water
	$ValveHandle2.rotation_degrees = 45 if !dc_water1 else 0
	shader.set_shader_parameter("second", dc_water1)
	update_sink_colors()


func _on_valve_3_pressed() -> void:
	var had_water: bool = shader.get_shader_parameter("third")
	house2_water = !had_water
	$ValveHandle3.rotation_degrees = 45 if !house2_water else 0
	shader.set_shader_parameter("third", house2_water)
	update_sink_colors()


func _on_valve_4_pressed() -> void:
	var had_water: bool = shader.get_shader_parameter("fourth")
	dc_water2 = !had_water
	$ValveHandle4.rotation_degrees = 45 if !dc_water2 else 0
	shader.set_shader_parameter("fourth", dc_water2)
	update_sink_colors()
