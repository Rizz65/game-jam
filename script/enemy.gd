extends CharacterBody2D

@export var health:int
var player
var player_is_attached:bool = false

func _physics_process(delta):
	
	#when the player jump into this enemy it you attach onto the enemy and jumping damaga the enemy
	if player_is_attached == true:
		
		#move the player character into itself
		player.velocity = Vector2(0,0)
		player.global_position = global_position
		
		#take damage when hitting space and attached with player
		if Input.is_action_just_pressed("jump"):
			health -= 1
			#placeholdr hit animation
			$AnimatedSprite2D.play("hit")
	
	#delete enemy when health is 0
	if health == 0 :
		queue_free()


	move_and_slide()


func _on_area_2d_body_entered(body):
	player = body
	player_is_attached = true
