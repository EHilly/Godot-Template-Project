class_name SettingsMenu
extends CanvasLayer

@export var resume_button: Button
@export var music_volume_incrementable_value_ui: IncrementableValueUI
@export var sfx_volume_incrementable_value_ui: IncrementableValueUI

@export var test_stream: AudioStream

func _ready() -> void:
	AudioAdmin.music_player_manager.play_music(test_stream)
	
	resume_button.grab_focus()
	
	sfx_volume_incrementable_value_ui.value = int(ConfigSettings.sfx_volume_proportion.value * 100)
	music_volume_incrementable_value_ui.value = int(ConfigSettings.music_volume_proportion.value * 100)
	
	sfx_volume_incrementable_value_ui.value_changed.connect(_on_sfx_volume_changed_in_ui)
	music_volume_incrementable_value_ui.value_changed.connect(_on_music_volume_changed_in_ui)
	

func _on_sfx_volume_changed_in_ui(new_value: int):
	var new_proportion_value = float(new_value) / 100.0
	ConfigSettings.sfx_volume_proportion.value = new_proportion_value

func _on_music_volume_changed_in_ui(new_value: int):
	var new_proportion_value = float(new_value) / 100.0
	ConfigSettings.music_volume_proportion.value = new_proportion_value
