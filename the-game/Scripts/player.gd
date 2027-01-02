extends CharacterBody3D

@export var camera_3d: Camera3D
@export var sensitivity := 0.1
#@export var respawn_point

# set basic speed attributes
const SPEED = 3
const JUMP_VELOCITY = 3.5
const sprint_multiplier = 1.5

# initialising variables
var rotation_x := 0.0
var rotation_y := 0.0
var sprint := 1.0
var friction := 0.0
var friction_multiplier := 1.0
@export var friction_coeff := 0.2
@export var air_resistance := 0.035


# To capture the mouse at the centre of screen and hide it
func _ready() -> void:
	position = Vector3(0,0.8,0)
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:
	if not GlobalSignals.is_game_paused:
		# Add the gravity.
		if not is_on_floor():
			velocity += get_gravity() * delta

		# Handle jump.
		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y = JUMP_VELOCITY

		
		# Handle the sprint modifier
		if Input.is_action_just_pressed("Sprint(Hold)") and Input.is_action_pressed('Forward') and not Input.is_action_pressed('Backward'):
			sprint = sprint_multiplier
		elif Input.is_action_just_released("Sprint(Hold)"):
			sprint = 1.0
		
		if is_on_floor():
			friction = friction_coeff * friction_multiplier
		else:
			friction = friction_coeff * air_resistance
		
		# Get the input direction and handle the movement/deceleration.
		var input_dir := Input.get_vector("Strafe Left", "Strafe Right", "Forward", "Backward")
		var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
		if direction:
			velocity.x = move_toward(velocity.x, direction.x * SPEED * sprint,abs(SPEED*friction*sprint))
			velocity.z = move_toward(velocity.z, direction.z * SPEED * sprint,abs(SPEED*friction*sprint))
		else:
			velocity.x = move_toward(velocity.x, 0,abs(velocity.x*friction))
			velocity.z = move_toward(velocity.z, 0,abs(velocity.z*friction))

		move_and_slide()
		
		if Stopwatch.stopwatch_read()>0:
			GlobalSignals.player_loaded.emit()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and not GlobalSignals.is_game_paused:
		rotation_y -= event.relative.x * sensitivity
		rotation_x -= event.relative.y * sensitivity
		rotation_x = clamp(rotation_x,-90,90)
		
		rotation_degrees.y = rotation_y
		camera_3d.rotation_degrees.x = rotation_x
