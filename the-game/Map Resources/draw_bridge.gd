extends AnimatableBody3D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

@export var color := 'color'

func _ready() -> void:
	GlobalSignals.bridge_drawn.connect(draw_bridge)
	GlobalSignals.bridge_lowered.connect(lower_bridge)
	
func draw_bridge(clr):
	if clr == color:
		animation_player.play("Draw Bridge up")

func lower_bridge(clr):
	if clr == color:
		animation_player.play("Draw Bridge down")
