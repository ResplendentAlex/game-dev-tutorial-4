extends Control

func _on_play_again_button_pressed() -> void:
	Global.transition_to_scene("res://scenes/Level1.tscn")

func _on_quit_to_main_menu_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")
