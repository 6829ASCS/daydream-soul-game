class_name HealthBar extends Control

@export var top_layer_bar : ProgressBar
@export var bottom_layer_bar : ProgressBar

@export var min_value : float
@export var max_value : float
@export var current_value : float
 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_value = max_value
	set_progress_bar_default_values(top_layer_bar)
	set_progress_bar_default_values(bottom_layer_bar)

func set_progress_bar_default_values(bar: ProgressBar):
	bar.min_value = min_value
	bar.max_value = max_value
	bar.value = current_value

func change_current_value(value: float):
	current_value = clamp(value, min_value, max_value)
	run_juicy_tween(top_layer_bar, current_value, 0.2, 0)
	run_juicy_tween(bottom_layer_bar, current_value, 0.4, 0.1)

func run_juicy_tween(bar: ProgressBar, value: float, length: float, delay: float):
	var tween = get_tree().create_tween()
	tween.tween_property(bar,"value",value,length).set_delay(delay)

func _process(delta: float) -> void:
	if current_value == 0:
		get_tree().change_scene_to_file("res://game-over.tscn")
