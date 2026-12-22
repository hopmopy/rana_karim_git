extends Area2D

var speed = 500.0
var direction: Vector2
var degats = 50

func _physics_process(delta: float) -> void:
	position += speed * direction * delta

func _on_area_entered(area: Area2D) -> void:
	if area is hitboxenemy:
		area.get_parent().healthenemy -= degats
		if area.get_parent().healthenemy < 0: 
			area.get_parent().healthenemy = 0
			area.get_parent().queue_free()
		else:
			area.get_parent().aie()
