extends CharacterBody2D

@onready var sprite = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("bouger_gauche", "bouger_droite", "bouger_devant", "bouger_bas")
	velocity = direction * 300
	move_and_slide()
	if direction.length() > 0:
		sprite.play("run")
	else:
		sprite.play("idle")
	if Input.is_action_pressed("bouger_droite"):
		sprite.flip_h = true
	if Input.is_action_pressed("bouger_gauche"):
		sprite.flip_h = false
