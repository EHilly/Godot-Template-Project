# This is an autoload named PauseAdmin
extends Node

var _is_paused: bool = false:
	set = _set_is_paused
	
@export var _pause_menu: PauseMenu


func _set_is_paused(new_value):
	_is_paused = new_value
	_pause_menu.visible = _is_paused
	if (_is_paused):
		get_tree().current_scene.process_mode = Node.PROCESS_MODE_DISABLED
	else:
		get_tree().current_scene.process_mode = Node.PROCESS_MODE_INHERIT
	
	AudioAdmin.music_player_manager.enable_or_disable_low_pass_filter(_is_paused)


func _ready() -> void:
	_pause_menu.resume_button.pressed.connect(_on_resume_button_pressed)

func _on_resume_button_pressed():
	_attempt_to_toggle_pause()

func _unhandled_input(event: InputEvent) -> void:
	if (event.is_action_pressed("pause")):
		_attempt_to_toggle_pause()
		
func _attempt_to_toggle_pause():
	if (_is_paused): #If we're paused, always allow the player to unpause, even if this somehow happened in an "unpauseable" game scene
		_is_paused = false
	elif (GameSceneAdmin.can_pause_current_game_scene()):
		_is_paused = true
