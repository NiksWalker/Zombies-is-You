extends Node3D

var CLONE = preload("uid://5cbw0x1476f")
var CLONE_DUP

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalSignals.new_clone_request.connect(create_new_clone)
	
func create_new_clone():
	CLONE_DUP = CLONE.duplicate()
	
