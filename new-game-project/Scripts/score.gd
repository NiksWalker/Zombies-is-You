extends Node2D

@onready var label: Label = $Label
var score=0

func add_score():
	score+=1
	label.text = "You have collected " + str(score) + " coins"
