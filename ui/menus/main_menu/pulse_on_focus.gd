class_name PulseOnFocus
extends Control

@export var animation_one_way_duration: float = 0.1
@export var animation_max_scale: Vector2 = Vector2(1.05, 1.05)
var _animation_tween: Tween


func _ready() -> void:
	offset_transform_enabled = true
	focus_entered.connect(_on_focus_entered)
	focus_exited.connect(_on_focus_exited)
	if (has_focus()):
		_on_focus_entered()

func _on_focus_entered():
	_animation_tween = TweenUtilities.kill_and_recreate_tween(_animation_tween, self)	
	_animation_tween.tween_property(self, "offset_transform_scale", animation_max_scale, animation_one_way_duration)
	
func _on_focus_exited():
	_animation_tween = TweenUtilities.kill_and_recreate_tween(_animation_tween, self)	
	_animation_tween.tween_property(self, "offset_transform_scale", Vector2.ONE, animation_one_way_duration)
