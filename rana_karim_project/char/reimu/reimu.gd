extends Character
@onready var sprite = $reimusprite
@onready var sceneprincipal = get_node("..")
@onready var bullet = preload("res://yingyang.tscn")
@onready var bullet2 = preload("res://amulet.tscn")
enum tir {yingyang, amulet}
var tir_type = tir.amulet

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
	if sceneprincipal.get_node("shoottimer").is_stopped():
		tirer()
		sceneprincipal.get_node("shoottimer").start()
	if Input.is_action_just_pressed("tir_change"):
		if tir_type == tir.yingyang:
			tir_type = tir.amulet
		else:
			tir_type = tir.yingyang

func tirer():
	var bullet_temp = bullet.instantiate()
	match tir_type:
		tir.yingyang:
			bullet_temp = bullet.instantiate()
			sceneprincipal.get_node("shoottimer").wait_time = 0.5
	match tir_type:
		tir.amulet:
			bullet_temp = bullet2.instantiate()
			sceneprincipal.get_node("shoottimer").wait_time = 0.2
	add_child(bullet_temp)
	bullet_temp.global_position = global_position
	bullet_temp.direction = global_position.direction_to(get_global_mouse_position())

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
