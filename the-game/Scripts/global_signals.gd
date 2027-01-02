extends Node3D
var clonecount := 1
var clonedata = {}
var is_game_paused := true
var current_lvl : int
var is_player_loaded := false

signal player_loaded
signal new_clone_request(clonenumber:int)

signal plate_pressed(color:String)
signal plate_not_pressed(color:String)
signal bridge_lowered(color:String)
signal bridge_drawn(color:String)

func _ready() -> void:
	if false:
		player_loaded.emit()
		new_clone_request.emit()
		plate_pressed.emit()
		plate_not_pressed.emit()
		bridge_lowered.emit()
		bridge_drawn.emit()
