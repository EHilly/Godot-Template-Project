class_name TweenUtilities
extends Node

static func kill_and_recreate_tween(tween:Tween, new_parent_node_of_tween:Node) -> Tween:
	if (tween != null):
		tween.kill()
	return new_parent_node_of_tween.create_tween()
