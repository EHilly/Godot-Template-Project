class_name MusicPlayerManager
extends Node

const INAUDIBLE_VOLUME_DB:float = -80

@export var active_music_player:AudioStreamPlayer
@export var inactive_music_player:AudioStreamPlayer

var current_track_fade_out_tween:Tween
var new_track_fade_in_tween:Tween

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
