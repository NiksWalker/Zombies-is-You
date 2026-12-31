extends Button

func _on_button_up() -> void:
	get_tree().change_scene_to_file("res://Main menu/level_select.tscn")

func process_input():
	if Input.is_action_just_pressed('Menu'):
		get_tree().change_scene_to_file("res://Main menu/level_select.tscn")
