extends Node2D

@onready var gameover = $gameover

func gameoverfunc():
	gameover.visible = true
	get_tree().paused = true
