class_name ButtonPrompt
extends Sprite2D

@export var texture_when_using_controller: Texture2D
@export var texture_when_using_mouse_and_keyboard: Texture2D

var _movement_tween: Tween

@export var animation_target_offset: Vector2 = Vector2(0, -2)
@export var animation_one_way_duration: float = 0.5


func show_and_animate():
	offset = Vector2(0, 0)
	visible = true
	_movement_tween = TweenUtilities.kill_and_recreate_tween(_movement_tween, self)
	_movement_tween.set_loops()
	_movement_tween.tween_property(self, "offset", animation_target_offset, animation_one_way_duration)
	_movement_tween.tween_property(self, "offset", Vector2.ZERO, animation_one_way_duration)

func hide_and_stop_animating():
	visible = false
	if (_movement_tween != null):
		_movement_tween.kill()


func _ready() -> void:
	_set_texture_based_on_input_device_type(InputDeviceDetector.current_input_device_type)
	InputDeviceDetector.input_device_type_changed.connect(_set_texture_based_on_input_device_type)

func _set_texture_based_on_input_device_type(input_device_type: InputDeviceDetector.InputDeviceType):
	
	if (input_device_type == InputDeviceDetector.InputDeviceType.KEYBOARD_AND_MOUSE):
		texture = texture_when_using_mouse_and_keyboard
	else:
		#If we somehow got here with the input device type as UNKNOWN, default to suggesting controller input
		texture = texture_when_using_controller
