extends Node2D

@export var enemy_respawn_cooldown :float = 1.9
@export var spawn_health :int =3
@onready var timer =$"respawn timer"
var enemy = preload("res://scene/enemy.tscn")
var enemy_spawned_is_alive : bool = true


# Called when the node enters the scene tree for the first time.
func _ready():
	timer.wait_time = enemy_respawn_cooldown
	spawn()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if get_child_count() == 2:
		enemy_spawned_is_alive = false
	elif get_child_count() > 2:
		enemy_spawned_is_alive = true
	
	


func spawn():
	if enemy_spawned_is_alive == false :
		var e = enemy.instantiate()
		add_child(e)
		e.health = spawn_health
		e.global_position = global_position

func _on_respawn_timer_timeout():
	#spawn enemy
	spawn()
	print("spawn")
