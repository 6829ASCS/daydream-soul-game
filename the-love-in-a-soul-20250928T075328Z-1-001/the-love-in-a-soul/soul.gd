extends Area2D

const FLOAT_TARGET = Vector2(4000, -5000)
@onready var health_bar: HealthBar = $"../UI/Health Bar"

func _on_body_entered(body):
	print("+1 coin")
	#Global.score = Global.score + 1
	health_bar.change_current_value(health_bar.current_value + 5)
	var tween = get_tree().create_tween()
	tween.tween_property(self, "global_position", FLOAT_TARGET, 15)
	tween.connect("finished", Callable(self, "queue_free"))
