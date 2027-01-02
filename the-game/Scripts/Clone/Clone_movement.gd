extends CharacterBody3D

var pos = Vector3(0,0.8,0)
var data = []
var move = 0

func setup(posit:Vector3,dat:Array):
	pos = posit
	data = dat
	
func _ready() -> void:
	position=pos

func _physics_process(delta: float) -> void:
	if not GlobalSignals.is_game_paused:
		if move != len(data):
			move = move_toward(move,len(data),1)
			position = data[int(move)-1][0]
			rotation_degrees = data[int(move)-1][1]
			move_and_slide()
		elif not is_on_floor():
			velocity += get_gravity()*delta
			move_and_slide()
		if Input.is_action_just_pressed('New Clone'):
			queue_free()
