extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -500.0
const GRAVITY = 1200.0

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += GRAVITY * delta
		
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	var direction = 0.0
	if Input.is_action_pressed("ui_left"):
		direction = -1.0
	if Input.is_action_pressed("ui_right"):
		direction = 1.0
		
	velocity.x = direction * SPEED
	
	if direction != 0:
		$Sprite2D.flip_h = direction < 0
		
	move_and_slide()
