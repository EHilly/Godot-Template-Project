class_name RadialProgressMeter
extends Sprite2D

var progress_proportion := Proportion.new(0)

func _ready() -> void:
	material = material.duplicate_deep()
	progress_proportion.value_changed.connect(_on_progress_proportion_value_changed)
	_update_shader_material_based_on_proportion()

func _on_progress_proportion_value_changed(_progress_proportion_reference: Proportion):
	_update_shader_material_based_on_proportion()
	
func _update_shader_material_based_on_proportion():
	var material_as_shader_material = material as ShaderMaterial
	material_as_shader_material.set_shader_parameter("progress", progress_proportion.value)
