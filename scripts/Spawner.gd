extends Node2D

@export var obstacle : PackedScene
@export var spawn_rate : float = 1.0
@export var random_offset : float = 1000.0

func _ready():
	repeat()

func spawn():
	if not obstacle:
		return
	var spawned = obstacle.instantiate()
	
	# Use call_deferred to avoid "Parent node is busy" error during initialization
	get_parent().add_child.call_deferred(spawned)

	var spawn_pos = global_position
	spawn_pos.x = spawn_pos.x + randf_range(-random_offset, random_offset)

	# Defer setting global_position so it occurs after the node is added to the scene tree
	spawned.set_deferred("global_position", spawn_pos)

func repeat():
	while is_inside_tree():
		spawn()
		await get_tree().create_timer(spawn_rate).timeout
