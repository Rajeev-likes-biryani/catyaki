extends Control



func _on_easybutton_pressed() -> void:
	Global.difficulty = "easy"
	get_tree().change_scene_to_file("res://secnes/main.tscn")
	



func _on_mediumbutton_pressed() -> void:
	Global.difficulty = "Medium"
	get_tree().change_scene_to_file("res://secnes/main.tscn")
	



func _on_hardbutton_pressed() -> void:
	Global.difficulty = "Hard"
	get_tree().change_scene_to_file("res://secnes/main.tscn")
