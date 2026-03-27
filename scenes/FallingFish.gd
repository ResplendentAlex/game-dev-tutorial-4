extends RigidBody2D

func _on_body_entered(body: Node2D) -> void:
	if body.get_name() == "Player":
		Global.lives -= 1
		if (Global.lives == 0):
			Global.call_deferred("transition_to_scene", "res://scenes/LoseScreen.tscn")
		queue_free()
	else:
		queue_free()
