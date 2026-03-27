extends Area2D

@export var sceneName: String = "Level1"

func _on_Area_Trigger_body_entered(body):
	var current_scene = get_tree().get_current_scene().get_name()
	if body.get_name() == "Player":
		if current_scene == sceneName:
			Global.lives -= 1

		var target_scene_path = str("res://scenes/" + sceneName + ".tscn")
		if (Global.lives == 0):
			Global.call_deferred("transition_to_scene", "res://scenes/LoseScreen.tscn")
		elif current_scene == sceneName:
			get_tree().call_deferred("change_scene_to_file", target_scene_path)
		elif current_scene == "Level2" and sceneName == "WinScreen":
			get_tree().call_deferred("change_scene_to_file", target_scene_path)
		else:
			Global.call_deferred("transition_to_scene", target_scene_path)
