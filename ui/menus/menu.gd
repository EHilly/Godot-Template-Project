class_name Menu
extends CanvasLayer

@export var initial_control_to_focus_for_keyboard_or_controller_navigation: Control

func _ready():
	_set_focus_based_on_ui_navigation_type(InputDeviceDetector.current_ui_navigation_type)
	InputDeviceDetector.ui_navigation_type_changed.connect(_set_focus_based_on_ui_navigation_type)
	visibility_changed.connect(_on_visibility_changed)

func _on_visibility_changed():
	_set_focus_based_on_ui_navigation_type(InputDeviceDetector.current_ui_navigation_type)

func _set_focus_based_on_ui_navigation_type(ui_navigation_type: InputDeviceDetector.UINavigationType):
	if (visible):
		var currently_focused_control := get_viewport().gui_get_focus_owner()
		
		if (ui_navigation_type == InputDeviceDetector.UINavigationType.MOUSE):
			if (currently_focused_control != null):
				print("My name is %s and the current focus owner is named %s" % [name, currently_focused_control.name])
				currently_focused_control.release_focus()
		elif (ui_navigation_type == InputDeviceDetector.UINavigationType.KEYBOARD_OR_CONTROLLER):
			if (initial_control_to_focus_for_keyboard_or_controller_navigation != null):
				initial_control_to_focus_for_keyboard_or_controller_navigation.grab_focus.call_deferred()
