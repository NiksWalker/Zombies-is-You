extends CharacterBody3D

const Map1 = preload("uid://i48sroxlwkal")

@export var camera_3d: Camera3D
@export var sensitivity := 1.0
#@export var respawn_point

# set basic speed attributes
const SPEED = 5.0
const JUMP_VELOCITY = 5
const sprint_multiplier = 1.5

# initialising variables
var rotation_x := 0.0
var rotation_y := 0.0
var sprint := 1.0
@export var friction := 0.2

# To capture the mouse at the centre of screen and hide it
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		print('you jumped')
		print(Stopwatch.stopwatch_read())
	
	# Handle the sprint modifier
	if Input.is_action_just_pressed("Sprint(Hold)") and Input.is_action_pressed('Forward') and not Input.is_action_pressed('Backward'):
		sprint = sprint_multiplier
	elif Input.is_action_just_released("Sprint(Hold)"):
		sprint = 1.0
	
	# Get the input direction and handle the movement/deceleration.
	var input_dir := Input.get_vector("Strafe Left", "Strafe Right", "Forward", "Backward")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction and is_on_floor():
		velocity.x = move_toward(velocity.x, direction.x * SPEED * sprint,abs(SPEED*friction*sprint))
		velocity.z = move_toward(velocity.z, direction.z * SPEED * sprint,abs(SPEED*friction*sprint))
	elif is_on_floor():
		velocity.x = move_toward(velocity.x, 0,abs(velocity.x*friction))
		velocity.z = move_toward(velocity.z, 0,abs(velocity.z*friction))

	move_and_slide()
	if Stopwatch.stopwatch_read()>0:
		GlobalSignals.player_loaded.emit()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotation_y -= event.relative.x * 0.1 * sensitivity
		rotation_x -= event.relative.y * 0.1 * sensitivity
		rotation_x = clamp(rotation_x,-90,90)
		
		rotation_degrees.y = rotation_y
		camera_3d.rotation_degrees.x = rotation_x
