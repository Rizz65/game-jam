extends CharacterBody2D

@onready var anim: AnimationPlayer = $AnimationPlayer
@export var heal_amount:float

var player_in_range = false
var player = null


# Called when the node enters the scene tree for the first time.
func _ready():
	player_in_range = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	#follow the player when is in range
	if player_in_range == true and not player == null:
		global_position = global_position.move_toward(player.global_position,100 * delta)
	
	
	
	move_and_slide()



#check if the player is in or out of its range
func _on_following_area_body_entered(body):
	player_in_range = true
	player=body

func _on_following_area_body_exited(body):
	player_in_range = false

#check if the orb itself already touching player and then it will give heal
func _on_heal_area_body_entered(body):
	heal_amount=randf_range(10.0,20.0)
	Global.player_health += heal_amount
	player_in_range = false
	anim.play("collect")
	await get_tree().create_timer(1.15).timeout
	queue_free()
