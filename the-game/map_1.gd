extends Node3D

var respawn_point
@onready var respawn: Area3D = $Respawn

# Called when the node enters the scene tree for the first time.
func get_res_point():
	respawn_point=[respawn.global_position,respawn.global_rotation_degrees]
	return respawn_point
