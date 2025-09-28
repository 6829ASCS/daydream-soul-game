extends PointLight2D

@onready var health_bar: HealthBar = $"../../UI/Health Bar"

# Light settings
@export var min_radius: float = 0
@export var start_radius: float = 8.0
@export var max_radius: float = 13.0
@export var shrink_rate: float = 0.7
@export var boost_per_health_sacrificed: float = 0.2

var light_radius: float = 2.0

func _ready():
	light_radius = start_radius
	texture_scale = light_radius

func _process(delta: float) -> void:
	light_radius = max(min_radius, light_radius - shrink_rate * delta)
	texture_scale = light_radius
	if light_radius == 0:
		get_tree().change_scene_to_file("res://game-over.tscn")

	if Input.is_action_pressed("drain_health") and health_bar:
		var old_value = health_bar.current_value
		health_bar.change_current_value(old_value - 1)

		var drained = old_value - health_bar.current_value
		if drained > 0:
			light_radius = min(max_radius, light_radius + drained * boost_per_health_sacrificed)
			texture_scale = light_radius
