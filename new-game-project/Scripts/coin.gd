extends Area2D

@onready var score: Node2D = $"../../Score"

func _on_body_entered(body):
	score.add_score()
	queue_free()
