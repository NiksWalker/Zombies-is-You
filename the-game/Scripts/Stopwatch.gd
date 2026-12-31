extends Node

signal stopwatch_resetted
signal stopwatch_started
signal stopwatch_stopped
signal stopwatch_started_at_0


var t := 0.0 #time
var stopwatch_working := false


func stopwatch_reset() -> void:
	stopwatch_working = false
	t = 0
	print('reset successfully')
	stopwatch_resetted.emit()
	
func stopwatch_start() -> void:
	stopwatch_working = true
	
func stopwatch_stop() -> void:
	stopwatch_working = false

func stopwatch_read():
	return t

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if not GlobalSignals.is_game_paused:
		if stopwatch_working:
			t+=delta
		
		if Input.is_action_just_pressed("Interact"):
			if stopwatch_working:
				stopwatch_working = false
				print('st stopped')
				stopwatch_stopped.emit()
			else:
				stopwatch_working = true
				print('st started')
				if t==0:
					stopwatch_started_at_0.emit()
				else:
					stopwatch_started.emit()
		
		elif Input.is_action_just_pressed("Respawn"):
			print(t)
			stopwatch_reset()
