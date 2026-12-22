extends Character
@onready var sprite = $reimusprite
@onready var sceneprincipal = get_node("..")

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

func _ready():
	$hitboxplayer.area_entered.connect(_on_hitbox_player_area_entered)
	hpchange()

func start(pos):
	position = pos

func hpchange():
	sceneprincipal.get_node("UI/hp").max_value = maxhp
	sceneprincipal.get_node("UI/hp").value = hp

func _on_hitbox_player_area_entered(area : Area2D) -> void:
	if area is hitboxenemy:
		hp -= area.get_parent().degats
		if hp < 0: 
			hp = 0
			sceneprincipal.gameoverfunc()
		print(hp)
		hpchange()
