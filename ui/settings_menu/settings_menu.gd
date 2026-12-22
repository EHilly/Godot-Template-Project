class_name SettingsMenu
extends CanvasLayer

@export var resume_button: Button
@export var music_volume_incrementable_value_ui: IncrementableValueUI
@export var sfx_volume_incrementable_value_ui: IncrementableValueUI

func _ready() -> void:
	resume_button.grab_focus()
	
	sfx_volume_incrementable_value_ui.value = int(ConfigSettings.sfx_volume_proportion * 100)
	music_volume_incrementable_value_ui.value = int(ConfigSettings.music_volume_proportion * 100)
	
	sfx_volume_incrementable_value_ui.value_changed.connect(_on_sfx_volume_changed_in_ui)
	music_volume_incrementable_value_ui.value_changed.connect(_on_music_volume_changed_in_ui)
	

func _on_sfx_volume_changed_in_ui(new_value: int):
	var value_as_proportion = float(new_value) / 100.0
	ConfigSettings.sfx_volume_proportion = value_as_proportion

func _on_music_volume_changed_in_ui(new_value: int):
	var value_as_proportion = float(new_value) / 100.0
	ConfigSettings.music_volume_proportion = value_as_proportion
