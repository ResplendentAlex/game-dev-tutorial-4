extends CharacterBody2D

const UP = Vector2(0, -1)

@export var speed: int = -400
@export var gravity: int = 1200


func _process(_delta):
	if position.y >= 600:
		queue_free()


func _physics_process(delta):
	velocity.y += delta * gravity
	velocity.x = speed
	move_and_slide()
	
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var collider = collision.get_collider()
		if collider and (collider.is_in_group("Player") or collider.name == "Player"):
			damage_player()

func damage_player():
	Global.lives -= 1
	if Global.lives <= 0:
		Global.call_deferred("transition_to_scene", "res://scenes/LoseScreen.tscn")
	queue_free()
