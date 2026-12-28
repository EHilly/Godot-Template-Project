class_name MainMenu
extends Menu

@export var play_button:Button
@export var settings_button:Button
@export var credits_button:Button
@export var quit_button:Button

@export var settings_submenu: SettingsSubmenu
@export var credits_submenu: Submenu

@export var music_stream: AudioStream
@export var music_volume_db: float = -15

var scene_to_load_when_play_button_is_pressed:PackedScene = preload("uid://du6nmhclrgepo")

func _ready() -> void:
	super()
	
	play_button.pressed.connect(_on_play_button_was_pressed)
	settings_button.pressed.connect(_on_settings_button_was_pressed)
	credits_button.pressed.connect(_on_credits_button_was_pressed)
	quit_button.pressed.connect(_on_quit_button_was_pressed)
	settings_submenu.visibility_changed.connect(_on_settings_submenu_visibility_changed)
	credits_submenu.visibility_changed.connect(_on_credits_submenu_visibility_changed)
	
	AudioAdmin.music_player_manager.play_music(music_stream, music_volume_db)

func _on_play_button_was_pressed():
	Transitions.animate_diamond_wipe(Color.TRANSPARENT, Color.BLACK, 0.5)
	await Transitions.animation_finished
	Transitions.animate_diamond_wipe(Color.BLACK, Color.TRANSPARENT, 0.5)
	GameSceneAdmin.change_game_scene(GameSceneAdmin.GameSceneID.TEST_SCENE)

func _on_settings_button_was_pressed():
	visible = false
	settings_submenu.visible = true
	
func _on_credits_button_was_pressed():
	visible = false	
	credits_submenu.visible = true
	
func _on_quit_button_was_pressed():
	get_tree().quit()

func _on_settings_submenu_visibility_changed():
	if (!settings_submenu.visible):
		initial_control_to_focus_for_keyboard_or_controller_navigation = settings_button
		visible = true

func _on_credits_submenu_visibility_changed():
	if (!credits_submenu.visible):
		initial_control_to_focus_for_keyboard_or_controller_navigation = credits_button
		visible = true
