extends CharacterBody2D

@export var health:int

var player
var player_is_attached:bool = false
var cooldown = 0.5
var cooldown_timer:float = 0.0

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var animplayer: AnimationPlayer = $AnimationPlayer

func _physics_process(delta):

	if cooldown_timer > 0:
		cooldown_timer -= delta

	#when the player jump into this enemy it you attach onto the enemy and jumping damaga the enemy
	if player_is_attached == true:
		
		#move the player character into itself
		player.velocity = Vector2(0,0)
		player.global_position = global_position
		
		#take damage when hitting space and attached with player
		if Input.is_action_just_pressed("jump") and cooldown_timer <= 0:
			health -= 1
			cooldown_timer = cooldown
			anim.stop()
			anim.play("hit")
			animplayer.stop()
			animplayer.play("hit")
			if health <= 0:
				player_is_attached = false
				await anim.animation_finished
				queue_free()

	#delete enemy when health is 0
	if health == 0 :
		anim.hide()
	move_and_slide()

func _on_area_2d_body_entered(body):
	player = body
	player_is_attached = true
