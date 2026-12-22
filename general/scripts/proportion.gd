class_name Proportion
extends RefCounted
## A float ranging from 0 to 1 (inclusive).

signal value_changed(self_reference: Proportion)

@export var value: float:
	set = _set_value

func _init(initial_value: float = 0.0) -> void:
	value = initial_value

func _set_value(new_value: float):
	assert(0 <= new_value and new_value <= 1)
	if (value != new_value):
		value = new_value
		value_changed.emit(self)
