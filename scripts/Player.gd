extends CharacterBody2D

const ACCELERATION: float = 400.0
const DECELERATION: float = 400.0

@export var speed: float = 400.0
@export var gravity: int = 1200
@export var jump_speed: int = -800

@onready var sprite: Sprite2D = $Sprite2D
@onready var particle: GPUParticles2D = $GPUParticles2D

func get_input():
	if is_on_floor() and Input.is_action_just_pressed("jump"):
		velocity.y = jump_speed
	if Input.is_action_pressed("right"):
		sprite.flip_h = false
		velocity.x = lerp(velocity.x, speed, ACCELERATION / speed)  ## naik perlahan (kanan)
	elif Input.is_action_pressed("left"):
		sprite.flip_h = true
		velocity.x = lerp(velocity.x, -speed, ACCELERATION / speed)  ## naik perlahan (kiri)
	else:
		velocity.x = lerp(velocity.x, 0.0, DECELERATION / speed)  ## turun perlahan

func _physics_process(delta):
	velocity.y += delta * gravity
	get_input()
	set_particles()
	move_and_slide()

func _process(_delta):
	if not is_on_floor():
		$Animator.play("Jump")
	elif velocity.x != 0:
		$Animator.play("Walk")
	else:
		$Animator.play("Idle")

	if velocity.x != 0:
		if velocity.x > 0:
			sprite.flip_h = false
		else:
			sprite.flip_h = true

func set_particles():
	if abs(velocity.x) == speed and is_on_floor():
		particle.set_emitting(true)
	else:
		particle.set_emitting(false)
