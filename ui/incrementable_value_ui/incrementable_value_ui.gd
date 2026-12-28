class_name IncrementableValueUI
extends MarginContainer

signal value_changed(new_value: int)

@export var left_button: TextureButton
@export var right_button: TextureButton
@export var value_label: Label

var value: int:
	set = _set_value		
			
var value_max: int = 100
var value_min: int = 0
var initial_value: int = 60
var value_increment: int = 10


var most_recent_horizontal_input_sign: int = 0
var should_act_on_repeated_horizontal_input: bool = false
var repeated_horizontal_input_timer_tween: Tween
var repeated_horizontal_input_delay_between_first_and_second_action: float = 0.4
var repeated_horizontal_input_delay_between_subsequent_actions: float = 0.15


func _ready() -> void:
	value = initial_value
	left_button.pressed.connect(_on_left_button_pressed)
	right_button.pressed.connect(_on_right_button_pressed)
	
	focus_entered.connect(_on_focus_entered)

func _on_focus_entered():
	var focus_sound_stream := get_theme_sound("focus_sound", get_script().get_global_name())
	if (focus_sound_stream != null):
		AudioAdmin.sfx_player_manager.play_sound_effect(focus_sound_stream)

func _set_value(new_value: int):
	var actual_new_value = clampi(new_value, value_min, value_max)
	if (value != actual_new_value):
		value = actual_new_value
		value_label.text = (str(actual_new_value) + "%")
		
		left_button.disabled = (actual_new_value == value_min)
		right_button.disabled = (actual_new_value == value_max)
		
		_play_value_change_sound()
		value_changed.emit(actual_new_value)

func _on_left_button_pressed():
	value -= value_increment
	
func _on_right_button_pressed():
	value += value_increment

func _play_value_change_sound():	
	var value_change_sound_stream := get_theme_sound("value_change_sound", get_script().get_global_name())
	if (value_change_sound_stream != null):
		AudioAdmin.sfx_player_manager.play_sound_effect(value_change_sound_stream)
	
func _physics_process(_delta: float) -> void:
	if (has_focus()):
		var horizontal_input_sign := int(sign(Input.get_axis("ui_left", "ui_right")))
		if (horizontal_input_sign != 0):
			if (horizontal_input_sign != most_recent_horizontal_input_sign):
				#Player just started pushing in a new direction
				value += horizontal_input_sign * value_increment
				_disable_repeated_horizontal_input_and_reenable_after_delay(repeated_horizontal_input_delay_between_first_and_second_action)
			else:
				#Player is pushing in the same direction as last frame
				if (should_act_on_repeated_horizontal_input):
					value += horizontal_input_sign * value_increment
					_disable_repeated_horizontal_input_and_reenable_after_delay(repeated_horizontal_input_delay_between_subsequent_actions)
			
		most_recent_horizontal_input_sign = horizontal_input_sign

func _disable_repeated_horizontal_input_and_reenable_after_delay(delay: float):
	should_act_on_repeated_horizontal_input = false
	repeated_horizontal_input_timer_tween = TweenUtilities.kill_and_recreate_tween(repeated_horizontal_input_timer_tween, self)
	repeated_horizontal_input_timer_tween.tween_interval(delay)
	repeated_horizontal_input_timer_tween.tween_callback(func(): should_act_on_repeated_horizontal_input = true)
