extends Control

func _on_retry_button_pressed() -> void:
	Global.lives = 3
	Global.transition_to_scene("res://scenes/Level1.tscn")

func _on_quit_to_main_menu_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")
