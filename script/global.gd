extends Node

var player_health : float = 100.0
var boss_health : float = 100


# Called when the node enters the scene tree for the first time.
func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	print(boss_health)
	if player_health > 100.0:
		player_health = 100.0
