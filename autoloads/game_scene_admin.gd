# This is an autoload named GameSceneAdmin
extends Node

enum GameSceneID {
	MAIN_MENU,
	TEST_SCENE,
}

const PACKED_GAME_SCENE_UIDS_BY_GAME_SCENE_ID: Dictionary[GameSceneID, String] = {
	GameSceneID.MAIN_MENU : "uid://dvobonlj2bvbe",
	GameSceneID.TEST_SCENE : "uid://du6nmhclrgepo",
}

func change_game_scene(new_game_scene_id: GameSceneID):
	var uid = PACKED_GAME_SCENE_UIDS_BY_GAME_SCENE_ID[new_game_scene_id]
	get_tree().change_scene_to_file(uid)
