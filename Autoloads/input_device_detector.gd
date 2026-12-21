#This is an autoload named InputDeviceDetector
extends Node

signal input_device_type_changed(new_input_device_type: InputDeviceType)

enum InputDeviceType {
	UNKNOWN,
	KEYBOARD_AND_MOUSE,
	CONTROLLER,
}

const JOYSTICK_DEADZONE: float = 0.1 #Ideally I would get the actual deadzone from the input map, but this is good enough

var current_input_device_type: InputDeviceType:
	set(new_input_device_type):
		if (current_input_device_type != new_input_device_type):
			current_input_device_type = new_input_device_type
			input_device_type_changed.emit(new_input_device_type)

func _input(event: InputEvent) -> void:
	if (event is InputEventWithModifiers):
		#This is a mouse, keyboard, or touchscreen event
		current_input_device_type = InputDeviceType.KEYBOARD_AND_MOUSE
	elif (event is InputEventJoypadButton):
		current_input_device_type = InputDeviceType.CONTROLLER
	elif (event is InputEventJoypadMotion):
		if (abs(event.axis_value) >= JOYSTICK_DEADZONE):
			current_input_device_type = InputDeviceType.CONTROLLER
