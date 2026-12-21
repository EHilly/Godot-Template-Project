class_name GameOverScreen
extends CanvasLayer

@export var restart_button: Button

func _ready() -> void:
	restart_button.pressed.connect(_on_restart_button_pressed)

func _on_restart_button_pressed():
	GameSceneAdmin.change_game_scene(GameSceneAdmin.GameSceneID.MAIN_MENU)
