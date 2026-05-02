extends MarginContainer

func _on_level_1_button_pressed() -> void:
	Global.lives = 3
	Global.transition_to_scene("res://scenes/Level1.tscn")

func _on_level_2_button_pressed() -> void:
	Global.lives = 3
	Global.transition_to_scene("res://scenes/Level2.tscn")
