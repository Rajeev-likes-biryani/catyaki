extends Area2D

var speed = 200

func _physics_process(delta: float) -> void:
	position.y += speed * delta
	

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		get_parent().get_node("score").Negative_score()
		queue_free()
