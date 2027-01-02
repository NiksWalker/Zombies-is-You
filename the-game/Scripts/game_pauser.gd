extends Node

var pause_menu = preload("res://Main menu/pause_menu.tscn")

func _process(_delta: float) -> void:
	if (not GlobalSignals.is_game_paused) and Input.is_action_just_pressed("Menu"):
		var DUP = pause_menu.instantiate()
		add_child(DUP)
		GlobalSignals.is_game_paused = true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
