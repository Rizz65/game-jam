extends Node

var player_health : float = 100.0
# Called when the node enters the scene tree for the first time.
func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if player_health > 100.0:
		player_health = 100.0
	print(player_health)
