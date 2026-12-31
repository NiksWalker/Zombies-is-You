extends Button

@onready var pause_menu: Control = $"../../../.."


func _on_button_up() -> void:
	pause_menu.queue_free()
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	GlobalSignals.is_game_paused = false


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Menu"):
		pause_menu.queue_free()
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		GlobalSignals.is_game_paused = false
