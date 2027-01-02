extends Node3D

var CLONE = preload("res://clone.tscn")
var CLONE_DUP

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalSignals.new_clone_request.connect(create_new_clone)
	
func create_new_clone(clone_number):
	for i in range(1,clone_number):
		CLONE_DUP = CLONE.instantiate()
		CLONE_DUP.setup(Vector3(0,0,0),GlobalSignals.clonedata['clone'+str(i)])
		add_child(CLONE_DUP)

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed('New Clone') and not GlobalSignals.is_game_paused:
		GlobalSignals.new_clone_request.emit(GlobalSignals.clonecount)
