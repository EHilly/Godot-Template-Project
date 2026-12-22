# This is an autoload named ConfigSettings
extends Node

signal sfx_volume_proportion_changed(new_value: float)
signal music_volume_proportion_changed(new_value: float)

var sfx_volume_proportion: float = 0.6:
	set = _set_sfx_volume_proportion
var music_volume_proportion: float = 0.6:
	set = _set_music_volume_proportion

func _set_sfx_volume_proportion(new_value: float):
	var actual_new_value = clampf(new_value, 0, 1)
	if (sfx_volume_proportion != actual_new_value):
		sfx_volume_proportion = actual_new_value
		sfx_volume_proportion_changed.emit(actual_new_value)

func _set_music_volume_proportion(new_value: float):
	var actual_new_value = clampf(new_value, 0, 1)
	if (music_volume_proportion != actual_new_value):
		music_volume_proportion = actual_new_value
		music_volume_proportion_changed.emit(actual_new_value)
