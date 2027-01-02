extends Button

var level_select = preload("res://Main menu/level_select.tscn")

func _on_button_up() -> void:
	get_parent().get_parent().add_child(level_select.instantiate())
	get_parent().queue_free()
