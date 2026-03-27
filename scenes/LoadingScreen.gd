extends Control

@onready var loading_label: Label = $CenterContainer/VBoxContainer/LoadingLabel
@onready var progress_bar: ProgressBar = $CenterContainer/VBoxContainer/ProgressBar

var target_scene_path: String = ""
var elapsed: float = 0.0
const LOADING_DURATION: float = 3.0
var has_changed_scene: bool = false

func _ready() -> void:
	target_scene_path = Global.pending_scene_path
	if target_scene_path.is_empty():
		Global.pending_scene_path = ""
		get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")
		has_changed_scene = true

func _process(delta: float) -> void:
	if has_changed_scene:
		return

	elapsed += delta
	var progress_ratio: float = clampf(elapsed / LOADING_DURATION, 0.0, 1.0)
	progress_bar.value = progress_ratio * 100.0
	loading_label.text = "Loading... %d%%" % int(progress_bar.value)

	if elapsed >= LOADING_DURATION:
		has_changed_scene = true
		Global.pending_scene_path = ""
		get_tree().change_scene_to_file(target_scene_path)
