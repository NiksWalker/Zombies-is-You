extends Node

@onready var player: CharacterBody3D = $".."


var clonelist := {'clone1':[],
}
var action
var clonecount = 1
var is_player_loaded := false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Stopwatch.stopwatch_resetted.connect(start_new_clonelist)
	GlobalSignals.player_loaded.connect(playerloaded)

func playerloaded():
	is_player_loaded = true
# called to create a new clone in the dictionary
func start_new_clonelist():
	clonecount+=1
	clonelist['clone'+str(clonecount)] = []
	print(clonelist.keys())

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if is_player_loaded:
		clonelist['clone'+str(clonecount)].append([player.position,player.rotation_degrees,delta])
		if Input.is_action_just_pressed('Respawn') and clonecount>1:
			GlobalSignals.clonedata['clone'+str(clonecount-1)] = clonelist['clone'+str(clonecount-1)]
			GlobalSignals.clonecount = clonecount
			is_player_loaded = false
			print(GlobalSignals.clonedata)
