class_name HoverListener
extends Node

@export var tracked_controls: Array[Control]
var _current_hovered_over_control: Control:
	set(new_hovered_over_control):
		if (_current_hovered_over_control != new_hovered_over_control):
			_current_hovered_over_control = new_hovered_over_control
			if (new_hovered_over_control == null):
				print("New hovered over control: null")
			else:
				print("New hovered over control: %s" % new_hovered_over_control.name)

func _ready() -> void:
	for control in tracked_controls:
		control.mouse_entered.connect(func(): _on_mouse_entered_specific_control(control))
		control.mouse_exited.connect(func(): _on_mouse_exited_specific_control(control))
	
	InputDeviceDetector.ui_navigation_type_changed.connect(_on_ui_navigation_type_changed)

func _on_ui_navigation_type_changed(new_ui_navigation_type: InputDeviceDetector.UINavigationType):
	if (new_ui_navigation_type == InputDeviceDetector.UINavigationType.MOUSE):
		if (_current_hovered_over_control != null):
			_current_hovered_over_control.grab_focus.call_deferred()


func _on_mouse_entered_specific_control(control: Control):
	_current_hovered_over_control = control
	if (InputDeviceDetector.current_ui_navigation_type == InputDeviceDetector.UINavigationType.MOUSE):
		_current_hovered_over_control.grab_focus()

func _on_mouse_exited_specific_control(control: Control):
	if (control == _current_hovered_over_control):
		_current_hovered_over_control.release_focus()
		_current_hovered_over_control = null
		
