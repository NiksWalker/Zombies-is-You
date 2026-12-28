extends Button

var i = 1

func _on_button_up() -> void:
	get_tree().change_scene_to_file('res://main.tscn')
