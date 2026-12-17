extends ColorRect 
class_name QTE

signal end_qte(success)

@export var keyValue : String = "Q"
@export var keyCode : Key = KEY_Q
@export var duration := 1

@onready var color_rect : ColorRect = $"."
@onready var keypress_label : Label = $KeyPressLabel
@onready var success_label : Label = $SuccessLabel

var tween = create_tween()
var success = false

func _ready() -> void:
	add_to_group("QTE")
	keypress_label.text = keyValue
	
	await _animation()
	
	if not success:
		hide()
		end_qte.emit(success)
		reset()
	
func _animation() -> void:
	tween.tween_property(color_rect, "material:shader_parameter/value",0,duration)
	
	await tween.finished

func _input(_event: InputEvent) -> void:
	if Input.is_key_pressed(keyCode) and not success_label.visible :
		success_label.show()
		tween.kill()
		success = true
		end_qte.emit(success)
		reset()
		await get_tree().create_timer(0.2).timeout
		hide()
		
func reset() -> void:
	var shader_mat : ShaderMaterial = color_rect.material
	shader_mat.set_shader_parameter("value",1.0)
	success = false
