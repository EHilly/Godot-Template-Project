class_name TestScene
extends Node2D

@export var error_sound_effect:AudioStream
@export var short_beep_sound_effect:AudioStream
@export var click_sound_effect:AudioStream

@export var music_stream: AudioStream
@export var music_volume_db: float = -15

@export var sprite: Sprite2D

@export var radial_progress_meter: RadialProgressMeter

func _ready() -> void:
	AudioAdmin.music_player_manager.play_music(music_stream, music_volume_db)
	
	var sprite_rotation_tween = create_tween()
	sprite_rotation_tween.set_loops()
	sprite_rotation_tween.tween_property(sprite, "global_rotation", 2*PI, 2).as_relative()

func _input(event: InputEvent) -> void:
	if (event.is_action_pressed("up")):
		radial_progress_meter.progress_proportion.value = 0
		create_tween().tween_property(radial_progress_meter.progress_proportion, "value", 1, 4)
		AudioAdmin.sfx_player_manager.play_sound_effect(error_sound_effect)
	if (event.is_action_pressed("left")):
		Transitions.animate_diamond_wipe(Color.BLACK, Color.TRANSPARENT, 1)
	if (event.is_action_pressed("right")):
		Transitions.animate_diamond_wipe(Color.TRANSPARENT, Color.BLACK, 1)
	elif (event.is_action_pressed("primary_action")):
		AudioAdmin.sfx_player_manager.play_sound_effect(short_beep_sound_effect)
	elif (event.is_action_pressed("secondary_action")):
		AudioAdmin.sfx_player_manager.play_sound_effect(click_sound_effect)
