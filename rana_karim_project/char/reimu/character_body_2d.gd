extends CharacterBody2D

func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("bouger_gauche", "bouger_droite", "bouger_devant", "bouger_bas")
	velocity = direction * 300
	move_and_slide()
