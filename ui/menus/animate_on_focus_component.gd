class_name AnimateOnFocusComponent
extends Node

@export var target_control: Control

@export var animation_duration: float = 0.1
@export var animation_max_scale: Vector2 = Vector2(1.1, 1.1)
var _animation_tween: Tween


func _ready() -> void:
	if (target_control == null):
		target_control = get_parent()
		
	target_control.offset_transform_enabled = true
	target_control.focus_entered.connect(_on_focus_entered)
	target_control.focus_exited.connect(_on_focus_exited)
	if (target_control.has_focus()):
		_on_focus_entered()

func _on_focus_entered():
	_animation_tween = TweenUtilities.kill_and_recreate_tween(_animation_tween, self)	
	_animation_tween.tween_property(target_control, "offset_transform_scale", animation_max_scale, animation_duration)
	
func _on_focus_exited():
	_animation_tween = TweenUtilities.kill_and_recreate_tween(_animation_tween, self)	
	_animation_tween.tween_property(target_control, "offset_transform_scale", Vector2.ONE, animation_duration)
