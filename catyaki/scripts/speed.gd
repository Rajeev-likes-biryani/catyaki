extends Area2D

var speed = 150
@export var type := "speed"

func _physics_process(delta: float) -> void:
	position.y += speed * delta
	if position.y> 800:
		queue_free()
		


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.apply_powerup(type)
		queue_free()
