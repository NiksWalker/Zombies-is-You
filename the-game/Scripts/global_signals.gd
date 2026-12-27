extends Node3D
var clonecount := 1
var clonedata = []

signal player_loaded
signal new_clone_request

func _ready() -> void:
	if false:
		player_loaded.emit()
		new_clone_request.emit()
