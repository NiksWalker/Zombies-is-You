extends Area3D

@onready var collision_shape_3d: CollisionShape3D = $CollisionShape3D

@export var color := 'color'
@export var one_time := false
var pos
var entity_count := 0

func _ready() -> void:
	pos = position.y
	
#pressing plate
func _on_body_entered(_body: Node3D) -> void:
	entity_count+=1

#unpressing plate
func _on_body_exited(_body: Node3D) -> void:
	entity_count-=1

#checking if no bodies are on plate
func _physics_process(_delta: float) -> void:
	if not GlobalSignals.is_game_paused:
		if entity_count:
			position.y = pos - 0.1
			collision_shape_3d.disabled = false
			GlobalSignals.plate_pressed.emit(color)
		else:
			if not one_time:
				position.y = pos
				collision_shape_3d.disabled = true
				GlobalSignals.plate_not_pressed.emit(color)
