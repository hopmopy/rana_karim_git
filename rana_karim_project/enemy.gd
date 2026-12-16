extends CharacterBody2D
class_name Enemy

@onready var player = get_node("/root/jeux/reimu")

func _physics_process(delta: float) -> void:
	var direction = global_position.direction_to(player.global_position)
	velocity = direction * 100
	move_and_slide()
