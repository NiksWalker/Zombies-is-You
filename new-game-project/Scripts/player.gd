extends CharacterBody2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D


const SPEED = 75.0
const JUMP_VELOCITY = -195.0
var DOUBLE_JUMP = 0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta


	# Handle double jump bug
	if is_on_floor() and DOUBLE_JUMP == 0:
		DOUBLE_JUMP = 1

	# Handle jump.
	if Input.is_action_just_pressed("Jump") and (is_on_floor() or DOUBLE_JUMP == 1):
		if is_on_floor():
			DOUBLE_JUMP = 1
		else:
			DOUBLE_JUMP = 0
		velocity.y = JUMP_VELOCITY


	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("Left", "Right")
	if direction:
		if direction == -1:
			animated_sprite.flip_h = true
		elif direction == 1:
			animated_sprite.flip_h = false
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)


	move_and_slide()
