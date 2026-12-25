extends Node2D

var direction = 1
const slime_speed = 12

@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

# to move the slimy boii
func _process(delta: float) -> void:
	if ray_cast_left.is_colliding():
		direction = 1
		animated_sprite.flip_h = false

	elif ray_cast_right.is_colliding():
		direction = -1
		animated_sprite.flip_h = true
	position.x += slime_speed*delta*direction
