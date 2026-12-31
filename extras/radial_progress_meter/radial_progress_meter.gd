class_name RadialProgressMeter
extends Sprite2D

var progress_proportion: Proportion

func _ready() -> void:
	material = material.duplicate_deep()
	progress_proportion.value_changed.connect(_on_progress_proportion_value_changed)

func _on_progress_proportion_value_changed(_progress_proportion_reference: Proportion):
	var material_as_shader_material = material as ShaderMaterial
	material_as_shader_material.set_shader_parameter("progress", progress_proportion.value)
