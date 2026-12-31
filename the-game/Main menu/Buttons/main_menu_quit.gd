extends Button

func _on_button_up() -> void:
	GlobalSignals.is_game_paused = true
	get_tree().change_scene_to_file("res://Main menu/main_menu.tscn")
