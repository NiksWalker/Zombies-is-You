extends CharacterBody3D

var pos = Vector3(0,0,0)
var data = []
var move = 0

func setup(posit:Vector3,dat:Array):
	pos = posit
	data = dat
	
func _ready() -> void:
	position=pos

func _physics_process(delta: float) -> void:
	if data != []:
		move = move_toward(move,len(data),1)
		position = data[int(move)-1][0]
		rotation_degrees = data[int(move)-1][1]
		if move != len(data):
			move_and_slide()
	if Input.is_action_just_pressed('New Clone'):
		queue_free()
