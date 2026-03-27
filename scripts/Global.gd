extends Node

var lives = 3
var pending_scene_path: String = ""

func transition_to_scene(scene_path: String) -> void:
	if lives <= 0 and scene_path == "res://scenes/LoseScreen.tscn":
		pending_scene_path = ""
		get_tree().change_scene_to_file(scene_path)
		return

	pending_scene_path = scene_path
	get_tree().change_scene_to_file("res://scenes/LoadingScreen.tscn")
