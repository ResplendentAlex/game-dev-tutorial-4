extends RigidBody2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player") or body.name == "Player":
		Global.lives -= 1
		if Global.lives <= 0:
			Global.call_deferred("transition_to_scene", "res://scenes/LoseScreen.tscn")
		queue_free()
	elif not ("Falling" in body.name): # Only destroy if hitting ground/walls, not other falling obstacles
		queue_free()
