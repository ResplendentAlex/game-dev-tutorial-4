extends LinkButton

@export var scene_to_load: String

func _on_New_Game_pressed():
	Global.transition_to_scene(str("res://scenes/" + scene_to_load + ".tscn"))
	Global.lives = 3

func _on_Stage_Select_pressed():
	get_tree().change_scene_to_file("res://scenes/StageSelect.tscn")
