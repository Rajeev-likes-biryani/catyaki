extends CharacterBody2D


var speed = 400
var is_dead = false

var points_multiplier = 1

func _physics_process(delta: float) -> void:
	
	if is_dead:
		return
	
	var direction := Input.get_axis("move-left","move-right")
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x= move_toward(velocity.x ,0, speed)
		
	move_and_slide()
		
	if direction == 0:
		$AnimatedSprite2D.play("idle")
	elif direction > 0 :
		$AnimatedSprite2D.play("moving right")
	else:
		$AnimatedSprite2D.play("moving left")
		
		
func die() :
	if is_dead:
		return
	is_dead =true
	$AnimatedSprite2D.play("die")
	Engine.time_scale= 0.5
	await get_tree().create_timer(1.5).timeout
	Engine.time_scale = 1
	get_parent().game_over()

func apply_powerup(type):
	if type == "double":
		points_multiplier = 2
		await get_tree().create_timer(5.0).timeout
		points_multiplier = 1
	elif type == "speed":
		speed = 600
		await get_tree().create_timer(5.0).timeout
		speed = 400
	elif type == "Large":
		scale = scale * 2
		await get_tree().create_timer(5.0).timeout
		scale = scale / 2

	
