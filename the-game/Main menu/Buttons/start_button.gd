extends Button

func _on_button_up() -> void:
	GlobalSignals.is_game_paused = false
	get_tree().change_scene_to_file('res://main.tscn')
