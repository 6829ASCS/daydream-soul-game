extends CharacterBody2D


const SPEED = 400.0
const JUMP_VELOCITY = -700.0

@onready var health_bar: HealthBar = $"../UI/Health Bar"

#var is_knockback = false
#var knockback_timer = 0.0
#const KNOCKBACK_FORCE = 400
#const KNOCKBACK_DURATION = 0.2

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	if direction != 0:
		$Sprite2D.flip_h = direction < 0  # true if moving left

	move_and_slide()

#func apply_knockback(from_position: Vector2):
	#var direction = (global_position - from_position).normalized()
#
	#var knockback = direction * KNOCKBACK_FORCE
	#knockback.y = -abs(KNOCKBACK_FORCE * 0.1)  # Force upward component
#
	#velocity = knockback
	#is_knockback = true
	#knockback_timer = KNOCKBACK_DURATION


func _on_attack_area_body_entered(body: Node2D) -> void:
	health_bar.change_current_value(health_bar.current_value -26)
#	apply_knockback(position)
