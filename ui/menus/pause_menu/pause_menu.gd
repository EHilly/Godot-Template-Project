class_name PauseMenu
extends Menu

@export var resume_button: Button
@export var settings_button: Button
@export var quit_button: Button

@export var settings_submenu: SettingsSubmenu

func _ready() -> void:
	super()

	settings_button.pressed.connect(_on_settings_button_was_pressed)
	quit_button.pressed.connect(_on_quit_button_was_pressed)
	
	settings_submenu.visibility_changed.connect(_on_settings_submenu_visibility_changed)

func _on_resume_button_was_pressed():
	pass

func _on_quit_button_was_pressed():
	visible = false
	GameSceneAdmin.change_game_scene(GameSceneAdmin.GameSceneID.MAIN_MENU)

func _on_settings_button_was_pressed():
	visible = false
	settings_submenu.visible = true

func _on_settings_submenu_visibility_changed():
	if (!settings_submenu.visible):
		initial_control_to_focus_for_keyboard_or_controller_navigation = settings_button
		visible = true
		initial_control_to_focus_for_keyboard_or_controller_navigation = resume_button
