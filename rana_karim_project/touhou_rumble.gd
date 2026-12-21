extends Node2D

@onready var gameover = $gameover
@onready var gamewon = $gamewon
@export var enemy_scene: Array[PackedScene]
@onready var timerlabel = $UI/tempsrestant
var score
var mob_amount = 1
var compteur = 0

func _ready():
	new_game()
	$reimu.position = Vector2(576, 324)

func _process(delta):
	timerlabel.text = str(int($gametimer.time_left))

func gameoverfunc():
	gameover.visible = true
	get_tree().paused = true
	$scoretimer.stop()
	$mobtimer.stop()

func new_game():
	score = 0
	$starttimer.start()
	$gametimer.start()

func gamewonfunc():
	gamewon.visible = true
	get_tree().paused = true
	$scoretimer.stop()
	$mobtimer.stop()


func _on_mobtimer_timeout() -> void:
	for i in range(mob_amount):
		var mob = enemy_scene.pick_random().instantiate()
		var mob_spawn_location = $reimu/mobpath/mobspawn
		mob_spawn_location.progress_ratio = randf()
		mob.position = mob_spawn_location.global_position
		add_child(mob)
	compteur += 1
	if compteur % 50 == 0:
		mob_amount += 1


func _on_scoretimer_timeout() -> void:
	score += 1


func _on_starttimer_timeout() -> void:
	$mobtimer.start()
	$scoretimer.start()


func _on_gametimer_timeout() -> void:
	gamewonfunc()
