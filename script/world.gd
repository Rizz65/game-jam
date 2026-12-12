extends Node2D

const player=preload("res://scene/character.tscn")

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Global.player_health < 1:
		if Global.use_boss_respawn == false:
			var new = player.instantiate()
			add_child(new)
			new.global_position = Global.default_respawn_pos
			#new.global_position = Vector2(-145, 505)
		else:
			$Character.queue_free()
			var new = player.instantiate()
			add_child(new)
			new.global_position = Global.boss_respawn_pos
		Global.player_health = 100
