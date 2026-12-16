extends Character
@onready var sprite = $reimusprite

@export var degats: int = 50

func _physics_process(delta: float) -> void:
	bouger()
	if velocity.length() > 0:
		sprite.play("run")
	else:
		sprite.play("idle")
	if Input.is_action_pressed("bouger_droite"):
		sprite.flip_h = true
	if Input.is_action_pressed("bouger_gauche"):
		sprite.flip_h = false
