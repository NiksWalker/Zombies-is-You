extends StaticBody3D

@export var color := 'color'

const open_angle = 0
const closed_angle = 80
const max_angular_speed = 40
const max_angular_acceleration = 1.3


# drawbridge closed at 0 and open at 1
var progress = 0.0
# -1 if opening, 1 if closing, 0 if stuck
var opening = 0
var angular_speed = 0

func _ready() -> void:
	GlobalSignals.plate_pressed.connect(draw_bridge)
	GlobalSignals.plate_not_pressed.connect(lower_bridge)
	
# to raise the bridge
func draw_bridge(clr):
	if clr == color:
		opening = 1

# to lower the bridge
func lower_bridge(clr):
	if clr == color:
		opening = -1

# handles opening and closing
func _physics_process(delta: float) -> void:
	if not GlobalSignals.is_game_paused:
		if rotation_degrees.x < 0 and rotation_degrees.x > -80:
			angular_speed = move_toward(angular_speed,max_angular_speed*opening,max_angular_acceleration)
		else:
			angular_speed = opening*5
		rotation_degrees.x = move_toward(rotation_degrees.x,(opening-1)*40,opening*angular_speed*delta)

		
		
