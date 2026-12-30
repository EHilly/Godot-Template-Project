# This is an autoload named GameSceneAdmin
extends Node

enum GameSceneID {
	MAIN_MENU,
	TEST_SCENE,
	VICTORY_SCREEN,
	GAME_OVER_SCREEN,
}

const PACKED_GAME_SCENE_UIDS_BY_GAME_SCENE_ID: Dictionary[GameSceneID, String] = {
	GameSceneID.MAIN_MENU : "uid://dvobonlj2bvbe",
	GameSceneID.TEST_SCENE : "uid://du6nmhclrgepo",
	GameSceneID.VICTORY_SCREEN : "uid://dc13fl0kuwqm5",
	GameSceneID.GAME_OVER_SCREEN : "uid://b2kwgm422lcsn",
}

const _NON_PAUSEABLE_GAME_SCENE_IDS: Array[GameSceneID] = [
	GameSceneID.MAIN_MENU,
	GameSceneID.VICTORY_SCREEN,
	GameSceneID.GAME_OVER_SCREEN,
]

var _current_game_scene_id: GameSceneID = GameSceneID.MAIN_MENU

func change_game_scene(new_game_scene_id: GameSceneID):
	var uid = PACKED_GAME_SCENE_UIDS_BY_GAME_SCENE_ID[new_game_scene_id]
	_current_game_scene_id = new_game_scene_id
	get_tree().change_scene_to_file(uid)

func can_pause_current_game_scene() -> bool:
	return (_current_game_scene_id not in _NON_PAUSEABLE_GAME_SCENE_IDS)
