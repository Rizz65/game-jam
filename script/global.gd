extends Node

var player_health : float = 100.0
var boss_health : float = 100

var default_respawn_pos = Vector2(-227, 503)
var boss_respawn_pos 

var use_boss_respawn : bool = false


# Called when the node enters the scene tree for the first time.
func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	print(use_boss_respawn)
	if player_health > 100.0:
		player_health = 100.0
