extends CharacterBody2D


const speed = 400
var is_dead = false

func _physics_process(delta: float) -> void:
	
	if is_dead:
		return
	
	var direction := Input.get_axis("ui_left","ui_right")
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
	get_tree().reload_current_scene()


	
