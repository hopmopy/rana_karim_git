extends CharacterBody2D
class_name Enemy

@onready var player = get_node("/root/jeux/reimu")

@export var degats: int = 5
@export var healthenemy: int = 100
@export var speed: int = 100

func _ready() -> void:
	z_index = 2;

func _physics_process(delta: float) -> void:
	var direction = global_position.direction_to(player.global_position)
	velocity = direction * speed
	move_and_slide()

func aie():
	$AnimatedSprite2D.play("hit")
