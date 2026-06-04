extends CharacterBody2D

var speed: float = 100  # Speed of the player in pixels per second

func _physics_process(delta):
	# Reset velocity at the start of every frame
	velocity.x = 0
	velocity.y = 0  

	# Handle arrow key input
	if Input.is_key_pressed(KEY_D):
		velocity.x += speed
	if Input.is_key_pressed(KEY_A):
		velocity.x -= speed
	if Input.is_key_pressed(KEY_W):
		velocity.y -= speed
	if Input.is_key_pressed(KEY_S):
		velocity.y += speed

	# Apply velocity to move the player and handle collisions
	move_and_slide()
