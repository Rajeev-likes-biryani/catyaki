extends Control




func _on_endless_pressed() -> void:
	Global.Mode = "endless"
	get_tree().change_scene_to_file("res://secnes/menu.tscn")
	
	


func _on_timer_pressed() -> void:
	Global.Mode = "Timer"
	get_tree().change_scene_to_file("res://secnes/menu.tscn")
