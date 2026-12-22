# This is an autoload named AudioAdmin
extends Node

const SFX_BUS_NAME = "Sfx"
const MUSIC_BUS_NAME = "Music"

const MAX_VOLUME_DB = 10
const INAUDIBLE_VOLUME_DB = -80

@export var sfx_player_manager:SfxPlayerManager
@export var music_player_manager:MusicPlayerManager

func _ready() -> void:
	assert(AudioServer.get_bus_index(SFX_BUS_NAME) != -1)
	assert(AudioServer.get_bus_index(MUSIC_BUS_NAME) != -1)
	
	ConfigSettings.sfx_volume_proportion_changed.connect(_on_config_settings_sfx_volume_proportion_changed)
	ConfigSettings.music_volume_proportion_changed.connect(_on_config_settings_music_volume_proportion_changed)
	_set_bus_volume_to_proportion(SFX_BUS_NAME, ConfigSettings.sfx_volume_proportion)
	_set_bus_volume_to_proportion(MUSIC_BUS_NAME, ConfigSettings.music_volume_proportion)

func _on_config_settings_sfx_volume_proportion_changed(new_sfx_proportion: float):
	_set_bus_volume_to_proportion(SFX_BUS_NAME, new_sfx_proportion)

func _on_config_settings_music_volume_proportion_changed(new_volume_proportion: float):
	_set_bus_volume_to_proportion(MUSIC_BUS_NAME, new_volume_proportion)

func _set_bus_volume_to_proportion(bus_name: StringName, volume_proportion: float):
	var desired_linear_volume = lerpf(db_to_linear(INAUDIBLE_VOLUME_DB), db_to_linear(MAX_VOLUME_DB), volume_proportion)
	AudioServer.set_bus_volume_linear(AudioServer.get_bus_index(bus_name), desired_linear_volume)
