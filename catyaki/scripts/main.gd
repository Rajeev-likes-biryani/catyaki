extends Node

var score = 0
var taiyaki_scene = preload("res://secnes/taiyaki.tscn")
var fireball_scene = preload("res://secnes/fireball.tscn")
var bad_taiyaki_scene = preload("res://secnes/bad-taiyaki.tscn")
var star_scene = preload("res://secnes/star.tscn")
var fireball_speed = 200
var speed_scene = preload("res://secnes/speed.tscn")
var large_scene = preload("res://secnes/large.tscn")

func _ready():
	if Global.Mode == "Timer":
		$"timers/game-timer".start(30)
		$"Time-label".visible = true
	else:
		$"Time-label".visible = false
	
	if Global.difficulty == "easy":
		$"timers/Fireball-timer".wait_time = 2.5
		fireball_speed = 150
		$"timers/bad-taiyaki-timer".wait_time = 1.5
		
	if Global.difficulty == "Medium":
		$"timers/Fireball-timer".wait_time = 1
		fireball_speed = 235
		$"timers/bad-taiyaki-timer".wait_time = 1
		
	if Global.difficulty == "Hard":
		$"timers/Fireball-timer".wait_time = 0.5
		fireball_speed = 300
		$"timers/bad-taiyaki-timer".wait_time = 0.5

		$"timers/Star-timer".start(randf_range(5.0, 15.0))
		$"timers/speed-timer".start(randf_range(5.0, 15.0))
		$"timers/Large-timer".start(randf_range(5.0, 15.0))
		
func _process(_delta):
	if Global.Mode == "Timer":
		$"Time-label".text = "Time: " + str(ceil($"timers/game-timer".time_left))

func _on_timer_timeout() -> void:
	var taiyaki = taiyaki_scene.instantiate()
	taiyaki.position = Vector2(randf_range(50,1100), -50)
	add_child(taiyaki)

func _on_fireballtimer_timeout() -> void:
	var fireball = fireball_scene.instantiate()
	fireball.position = Vector2(randf_range(50,1100), -50)
	add_child(fireball)

func game_over():
	$"game-over".visible = true
	$"game-over/ColorRect/VBoxContainer/Label".text = "score: " + str($score.score)
   


func _on_button_pressed() -> void:
	get_tree().reload_current_scene()

func _on_badtaiyakitimer_timeout() -> void:
	var bad_taiyaki = bad_taiyaki_scene.instantiate()
	bad_taiyaki.position = Vector2(randf_range(50,1100), -50)
	add_child(bad_taiyaki)


func _on_menubutton_pressed() -> void:
	get_tree().change_scene_to_file("res://secnes/mode_menu.tscn")


func _on_startimer_timeout() -> void:
	var star = star_scene.instantiate()
	star.position = Vector2(randf_range(50,1100), -50)
	add_child(star)
	$"timers/Star-timer".wait_time = randf_range(5.0,20.0)
func _on_speedtimer_timeout() -> void:
	var speed = speed_scene.instantiate()
	speed.position = Vector2(randf_range(50,1100), -50)
	add_child(speed)
	$"timers/speed-timer".wait_time = randf_range(5.0,20.0)

func _on_largetimer_timeout() -> void:
	var Large = large_scene.instantiate()
	Large.position = Vector2(randf_range(50, 1100), -50)
	add_child(Large)
	$"timers/Large-timer".wait_time = randf_range(5.0,20.0)

func _on_difficultytimer_timeout() -> void:
	fireball_speed += 20
	$"timers/Fireball-timer".wait_time = max($"timers/Fireball-timer".wait_time*0.9,0.2)
	print("harder! speed: ", fireball_speed, " | spawn every: ", $"timers/Fireball-timer".wait_time)



func _on_gametimer_timeout() -> void:
	game_over()
