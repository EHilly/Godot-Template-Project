#This is an autoload named InputDeviceDetector
extends Node

signal input_device_type_changed(new_input_device_type: InputDeviceType)
signal ui_navigation_type_changed(new_ui_navigation_type: UINavigationType)

enum InputDeviceType {
	UNKNOWN,
	KEYBOARD_AND_MOUSE,
	CONTROLLER,
}

enum UINavigationType {
	KEYBOARD_OR_CONTROLLER,
	MOUSE,
}

const _DEVICE_SWITCHING_JOYSTICK_DEADZONE: float = 0.5
const _MOUSE_MOVEMENT_MINIMUM_RELATIVE_SIZE_TO_BE_COUNTED: float = 2.0

var current_input_device_type: InputDeviceType:
	set(new_input_device_type):
		if (current_input_device_type != new_input_device_type):
			current_input_device_type = new_input_device_type
			input_device_type_changed.emit(new_input_device_type)

var current_ui_navigation_type: UINavigationType:
	set(new_ui_navigation_type):
		if (current_ui_navigation_type != new_ui_navigation_type):
			current_ui_navigation_type = new_ui_navigation_type
			ui_navigation_type_changed.emit(new_ui_navigation_type)
			
			if (new_ui_navigation_type == UINavigationType.MOUSE):
				Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			else:
				Input.mouse_mode = Input.MOUSE_MODE_HIDDEN


func _input(event: InputEvent) -> void:
	if (event is InputEventWithModifiers): #This is a mouse, keyboard, or touchscreen event
		if (event is InputEventMouseMotion):
			if (!_is_mouse_motion_event_significant(event)):
				return
			current_ui_navigation_type = UINavigationType.MOUSE
		elif (event is InputEventKey):
			current_ui_navigation_type = UINavigationType.KEYBOARD_OR_CONTROLLER
		current_input_device_type = InputDeviceType.KEYBOARD_AND_MOUSE
				
	elif (event is InputEventJoypadButton):
		current_input_device_type = InputDeviceType.CONTROLLER
		current_ui_navigation_type = UINavigationType.KEYBOARD_OR_CONTROLLER
		
	elif (event is InputEventJoypadMotion):
		if (abs(event.axis_value) >= _DEVICE_SWITCHING_JOYSTICK_DEADZONE):
			current_input_device_type = InputDeviceType.CONTROLLER
			current_ui_navigation_type = UINavigationType.KEYBOARD_OR_CONTROLLER

func _is_mouse_motion_event_significant(event: InputEventMouseMotion) -> bool:
	return (event.relative.length() >= _MOUSE_MOVEMENT_MINIMUM_RELATIVE_SIZE_TO_BE_COUNTED)	
