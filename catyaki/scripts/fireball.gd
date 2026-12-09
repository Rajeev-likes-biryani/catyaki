extends Area2D

var speed = 200

@onready var main_scene= get_parent()

func _process(delta: float) -> void:
	position.y += speed * delta

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.die()
