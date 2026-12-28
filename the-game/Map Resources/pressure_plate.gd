extends Area3D

@onready var collision_shape_3d: CollisionShape3D = $CollisionShape3D

@export var color := 'color'
@export var one_time := false
var pos

func _ready() -> void:
	pos = position.y


#pressing plate
func _on_body_entered(body: Node3D) -> void:
	position.y = pos - 0.1
	collision_shape_3d.disabled = false
	GlobalSignals.plate_pressed.emit(color)

#unpressing plate
func _on_body_exited(body: Node3D) -> void:
	if not one_time:
		position.y = pos
		collision_shape_3d.disabled = true
		GlobalSignals.plate_not_pressed.emit(color)
