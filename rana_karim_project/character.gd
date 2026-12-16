extends CharacterBody2D
class_name Character

var speed = 300
var hp = 100

func bouger():
	var direction = Input.get_vector("bouger_gauche", "bouger_droite", "bouger_devant", "bouger_bas")
	velocity = direction * speed
	move_and_slide()
