extends Node

var score = 0
var taiyaki_scene = preload("res://secnes/taiyaki.tscn")
var fireball_scene = preload("res://secnes/fireball.tscn")


func _on_timer_timeout() -> void:
	var taiyaki = taiyaki_scene.instantiate()
	taiyaki.position = Vector2(randf_range(50,1100), -50)
	add_child(taiyaki)



func _on_fireballtimer_timeout() -> void:
	var fireball = fireball_scene.instantiate()
	fireball.position = Vector2(randf_range(50,1100), -50)
	add_child(fireball)
