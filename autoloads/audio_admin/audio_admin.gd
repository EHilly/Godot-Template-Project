# This is an autoload named AudioAdmin
extends Node

const SFX_BUS_NAME = "Sfx"
const MUSIC_BUS_NAME = "Music"

const MAX_VOLUME_DB: float = 10
const DEFAULT_VOLUME_DB: float = 0
const INAUDIBLE_VOLUME_DB = -80

@export var sfx_player_manager:SfxPlayerManager
@export var music_player_manager:MusicPlayerManager

func _ready() -> void:
	assert(AudioServer.get_bus_index(SFX_BUS_NAME) != -1)
	assert(AudioServer.get_bus_index(MUSIC_BUS_NAME) != -1)
	
	ConfigSettings.sfx_volume_proportion.value_changed.connect(_on_config_settings_sfx_volume_proportion_changed)
	ConfigSettings.music_volume_proportion.value_changed.connect(_on_config_settings_music_volume_proportion_changed)
	_set_bus_volume_to_proportion(SFX_BUS_NAME, ConfigSettings.sfx_volume_proportion)
	_set_bus_volume_to_proportion(MUSIC_BUS_NAME, ConfigSettings.music_volume_proportion)

func _on_config_settings_sfx_volume_proportion_changed(sfx_volume_proportion: Proportion):
	_set_bus_volume_to_proportion(SFX_BUS_NAME, sfx_volume_proportion)

func _on_config_settings_music_volume_proportion_changed(music_volume_proportion: Proportion):
	_set_bus_volume_to_proportion(MUSIC_BUS_NAME, music_volume_proportion)

func _set_bus_volume_to_proportion(bus_name: StringName, volume_proportion: Proportion):
	var desired_linear_volume = lerpf(db_to_linear(INAUDIBLE_VOLUME_DB), db_to_linear(MAX_VOLUME_DB), volume_proportion.value)
	AudioServer.set_bus_volume_linear(AudioServer.get_bus_index(bus_name), desired_linear_volume)
