extends Node

var t := 0.0 #time
var stopwatch_working := false

# Called when the node enters the scene tree for the first time.
func stopwatch_reset() -> void:
	stopwatch_stop()
	t = 0
	print('executed successfully')

func stopwatch_start() -> void:
	stopwatch_working = true

func stopwatch_stop() -> void:
	stopwatch_working = false

func stopwatch_read():
	return t

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if stopwatch_working:
		t+=delta
	
	if Input.is_action_just_pressed("Interact"):
		print(t)
		if stopwatch_working:
			stopwatch_working = false
		else:
			stopwatch_working = true
			
	if Input.is_action_just_pressed("Respawn"):
		print(t)
		stopwatch_reset()
