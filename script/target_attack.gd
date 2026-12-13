extends Node2D

var player
var is_attacking : bool = false
var player_in_range : bool = false
var follow_duration = 0.15
@export var damage = 25


# Called when the node enters the scene tree for the first time.
func _ready():
	$"Area2D/attack".visible = false
	$Timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	
	if not player == null and not is_attacking:
		global_position.x = player.global_position.x
		global_position.y = player.global_position.y - 110
	else:
		global_position = global_position

func damage_player():
	is_attacking = true
	await get_tree().create_timer(follow_duration).timeout
	$"Area2D/attack".visible = true
	if player_in_range == true:
		player.take_damage(damage)
	
	await get_tree().create_timer(0.5).timeout
	queue_free()


func get_player(plyr):
	player = plyr


func _on_timer_timeout():
	damage_player()


func _on_area_2d_body_entered(body):
	player_in_range = true


func _on_area_2d_body_exited(body):
	player_in_range = false
