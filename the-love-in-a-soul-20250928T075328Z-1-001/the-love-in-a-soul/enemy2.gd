extends CharacterBody2D

@onready var target: Node2D = $"../Player"
@export var speed: float = 100
@export var gravity: float = 800
@export var stop_distance: float = 10.0

func _physics_process(delta: float) -> void:
	if not target:
		return

	# Calculate horizontal direction toward player
	var direction_x = target.position.x - position.x
	var velocity_x = 0.0
	if abs(direction_x) > stop_distance:
		velocity_x = speed * sign(direction_x)

	velocity.x = velocity_x

	# Gravity
	if not is_on_floor():
		velocity.y += gravity * delta
	else:
		velocity.y = 0

	if direction_x != 0:
		$Sprite2D.flip_h = direction_x > 0  # true if moving left

	move_and_slide()

	if $Sprite:
		$Sprite.flip_h = direction_x < 0  # true if player is left
