extends Node

@onready var player: CharacterBody3D = $Player

var clonelist := {'clonecount':0,
}
var action


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Stopwatch.stopwatch_resetted.connect(start_new_clonelist)

# called to create a new clone in the dictionary
func start_new_clonelist():
	clonelist['clonecount']+=1
	clonelist['clone'+str(clonelist['clonecount'])]=[]

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
