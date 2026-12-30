class_name MusicPlayerManager
extends Node

const INAUDIBLE_VOLUME_DB:float = -80

const _LOW_PASS_FILTER_EFFECT_INDEX = 0
const _LOW_PASS_FILTER_ENABLED_CUTOFF_HZ: float = 1000
const _LOW_PASS_FILTER_DISABLED_CUTOFF_HZ: float = 20500

@export var active_music_player:AudioStreamPlayer
@export var inactive_music_player:AudioStreamPlayer

var current_track_fade_out_tween:Tween
var new_track_fade_in_tween:Tween

func _ready() -> void:
	enable_or_disable_low_pass_filter(false)

func play_music(music_stream:AudioStream, target_volume_db: float = AudioAdmin.DEFAULT_VOLUME_DB, crossfade_duration:float = 0):
	#Fade out the current track
	current_track_fade_out_tween = TweenUtilities.kill_and_recreate_tween(current_track_fade_out_tween, self)
	current_track_fade_out_tween.tween_property(active_music_player, "volume_db", INAUDIBLE_VOLUME_DB, crossfade_duration)
	current_track_fade_out_tween.tween_callback(active_music_player.stop)
	
	#Fade in the new one (in parallel with the fade out)
	inactive_music_player.volume_db = INAUDIBLE_VOLUME_DB
	new_track_fade_in_tween = TweenUtilities.kill_and_recreate_tween(new_track_fade_in_tween, self)
	new_track_fade_in_tween.tween_property(inactive_music_player, "volume_db", target_volume_db, crossfade_duration)
	inactive_music_player.stream = music_stream
	inactive_music_player.play()
	
	#Swap the "active" and "inactive" references
	var old_active_player = active_music_player
	active_music_player = inactive_music_player
	inactive_music_player = old_active_player

func enable_or_disable_low_pass_filter(should_enable: bool):
	var music_bus_index = AudioServer.get_bus_index(AudioAdmin.MUSIC_BUS_NAME)
	var low_pass_filter :AudioEffectLowPassFilter = AudioServer.get_bus_effect(music_bus_index, _LOW_PASS_FILTER_EFFECT_INDEX)
	
	if (should_enable):
		print("enabling low pass filter")
		low_pass_filter.cutoff_hz = _LOW_PASS_FILTER_ENABLED_CUTOFF_HZ
	else:
		low_pass_filter.cutoff_hz = _LOW_PASS_FILTER_DISABLED_CUTOFF_HZ
